"""Regenerate MATLAB training data and weights from the unmodified UCI 389 ZIP."""
import hashlib
import io
import sys
import zipfile
from pathlib import Path

import numpy as np
import torch
from PIL import Image
from scipy.io import savemat, loadmat
from torch import nn

SRC = Path(__file__).resolve().parent / "src"
LABELS = "क ख ग घ ङ च छ ज झ ञ ट ठ ड ढ ण त थ द ध न प फ ब भ म य र ल व श ष स ह क्ष त्र ज्ञ ० १ २ ३ ४ ५ ६ ७ ८ ९".split()
DIGEST = "752e6a2e6b0d1b475375e6a9db937918bbbf7c6b7d137dbe234264029fd3b88d"


def features(mask):
    # MATLAB's round(linspace(...)) rounds nonnegative ties up.
    mask = mask[mask.any(axis=1)][:, mask.any(axis=0)]
    if not mask.size:
        raise ValueError("Empty input glyph")
    rows, cols = [np.floor(np.linspace(0, n-1, 20)+.5).astype(int) for n in mask.shape]
    return mask[np.ix_(rows, cols)].flatten(order="F")


def read_split(z, split):
    inputs, labels, examples = [], [], {}
    for name in sorted(z.namelist()):
        if "/" + split + "/" not in name or not name.endswith(".png"):
            continue
        kind, number, *_ = name.split("/")[-2].split("_")
        label = int(number) + (36 if kind == "digit" else -1)
        with Image.open(io.BytesIO(z.read(name))) as image:
            mask = np.asarray(image.convert("L")) >= 128
        examples.setdefault(label, mask)
        inputs.append(features(mask))
        labels.append(label)
    assert np.all(np.bincount(labels, minlength=46) == (1700 if split == "Train" else 300))
    return np.stack(inputs), np.array(labels), examples


def main(path):
    if hashlib.sha256(path.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Expected the original UCI 389 archive")
    torch.manual_seed(42)
    torch.set_num_threads(4)
    with zipfile.ZipFile(path) as archive:
        x, y, _ = read_split(archive, "Train")
        test, target, examples = read_split(archive, "Test")
    print("Train and test:", x.shape, test.shape, flush=True)
    model = nn.Sequential(nn.Linear(400, 384), nn.ReLU(), nn.Dropout(.25),
                          nn.Linear(384, 192), nn.ReLU(), nn.Dropout(.15), nn.Linear(192, 46))
    opt = torch.optim.AdamW(model.parameters(), lr=.002)
    inputs = torch.from_numpy(x).float()
    labels = torch.from_numpy(y).long()
    for epoch in range(20):
        for ids in torch.randperm(len(y)).split(512):
            opt.zero_grad()
            loss = nn.functional.cross_entropy(model(inputs[ids]), labels[ids])
            loss.backward()
            opt.step()
        print(epoch+1, float(loss.detach()), flush=True)
    weights = {"input": x}
    for i, layer in enumerate((model[0], model[3], model[6]), 1):
        weights[f"W{i}"] = layer.weight.detach().numpy().T
        weights[f"b{i}"] = layer.bias.detach().numpy()
    savemat(SRC / "final_wght.mat", weights, do_compression=True)
    savemat(SRC / "final_desire.mat", {"desired_out": np.eye(46, dtype=bool)[y]}, do_compression=True)
    (SRC / "labels.txt").write_text("\n".join(LABELS)+"\n", encoding="utf8")
    # Test the reloaded matrix representation without the training framework.
    params = loadmat(SRC / "final_wght.mat")
    scores = test.astype("float32")
    for i in range(1, 4):
        scores = scores @ params[f"W{i}"] + params[f"b{i}"]
        if i < 3:
            scores = np.maximum(scores, 0)
    pred = scores.argmax(axis=1)
    print("Correct", (pred == target).sum(), "of", len(target))
    print("Digits", (pred[target >= 36] == target[target >= 36]).sum(), "of 3000")
    sample = np.hstack([examples[i] for i in range(36, 46)])
    Image.fromarray(np.where(sample, 0, 255).astype("uint8")).save(SRC / "digits.png")
    print("First digit examples", [int(pred[np.where(target == i)[0][0]]) for i in range(36,46)])


if __name__ == "__main__":
    main(Path(sys.argv[1]))
