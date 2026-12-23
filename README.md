# Handwritten Devanagari recognition

This 2015 undergraduate project explores how a handwritten page becomes a sequence of characters. The MATLAB GUI walks through image preprocessing, segmentation and perceptron classification. The original training files were unavailable. This edition ships a replacement classifier trained on 46 classes of handwritten Devanagari characters and digits.

## Recognize a handwritten line

In MATLAB or GNU Octave, start at the repository root.

```matlab
cd src
read_page('digits.png','new_file.txt')
test_pipeline
```

![Handwritten digits from the held-out split](src/digits.png)

Expected UTF-8 output is **०१२३४५६७८९**. For your own scan, use dark glyphs on a light background and leave blank space between characters. An optional third argument sets the threshold from 0 to 255. The recognizer concatenates labels in reading order.

## Follow a page through preprocessing

| Original | Grayscale | Filtered | Binary |
| --- | --- | --- | --- |
| [Input scan](src/original_hand_written_text.tif) | [Intensity image](src/gray_scale_hand_written_text.tif) | [Filtered image](src/Filtered_hand_written_text.tif) | [Thresholded image](src/binary_hand_written_text.tif) |

Download the TIFF files to compare how filtering and thresholding affect faint strokes and gaps between characters.

## Start the MATLAB GUI

From the project root, run the following in MATLAB.

```matlab
cd src
simplegui_neww
```

1. Select `original_hand_written_text.tif`. The picker accepts files outside the project folder.
2. Enter the three grayscale coefficients as space-separated numbers, for example 0.3 0.2 0.1, and click rgb2gray.
3. Enter 100 and click threshold, then segment.

4. Click recognition to classify the segments and write UTF-8 text to new_file.txt.

## Replacement model and evaluation

The model uses a 20 × 20 binary mask per glyph and two hidden layers (384 and 192 units). The saved matrices run in MATLAB or GNU Octave without Python. [Class order](src/labels.txt) includes three conjuncts as complete strings. The original perceptron remains available separately.

| Official UCI split | Result |
| --- | --- |
| Training | 78,200 samples |
| Held-out characters including digits | 12,942 / 13,800 correct (93.78%) |
| Digits within the test split | 2,949 / 3,000 correct (98.30%) |

The scores are for the bundled parameters on isolated glyphs. Segmentation splits on blank rows and columns. Joined headlines, detached marks, arbitrary words and out-of-vocabulary characters can produce incorrect labels. The original project scan has no ground-truth transcription here.

## Regenerate the files

Download the [UCI archive](https://archive.ics.uci.edu/static/public/389/devanagari+handwritten+character+dataset.zip) as dhcd.zip. From the repository root with Python 3.11 and uv installed, run

```sh
uv venv --python 3.11
uv pip install numpy==2.4.6 scipy==1.17.1 pillow==13.0.0
uv pip install torch==2.16.0 --index-url https://download.pytorch.org/whl/cpu
uv run --no-project python train.py dhcd.zip
```

The script checks the archive digest, trains on Train only and evaluates the reloaded weights on Test. Numerical results may vary across machines. It overwrites src/final_wght.mat (training features plus network parameters), src/final_desire.mat (one-hot labels), labels.txt and digits.png. The digit strip uses the first sorted test image in each digit class.

**Data attribution.** S. Acharya and P. Gyawali, [Devanagari Handwritten Character Dataset](https://doi.org/10.24432/C5XS53), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Adaptations include binarization, cropping, resampling, label encoding and compositing the digit strip. The dataset license applies to the derived training data and example images separately from the code license.

## Related research

[Implementation of FPGA Based Pre-Processing Algorithms for Devnagri Script Recognition System](https://orcid.org/0000-0003-0055-4997/163576194) Â· IEEE ISVLSI. The paper covers hardware preprocessing. This repository contains the MATLAB workflow and a [Verilog adder](src/adder.v).

## Contributors

Charudatta Korde, Amey Naik, Karan Rane and Vibhav Khedekar

[Contribution guidelines](Contribute) Â· [Contact](mailto:152109007c@gmail.com) Â· [MIT License](License)

Copyright Â© 2024 charudatta10
