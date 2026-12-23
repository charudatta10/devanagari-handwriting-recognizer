# Handwritten Devanagari recognition

This 2015 undergraduate project explores how a handwritten page becomes a sequence of characters. The MATLAB GUI walks through image preprocessing, segmentation and perceptron classification. The repository includes intermediate images you can inspect without MATLAB.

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

## Recognition and test data

[Segmentation](src/segment_glyphs.m) splits binary pages at blank rows and columns and samples each glyph on a 20 × 20 grid. Connected headlines can merge characters. This is a baseline, with no measured recognition accuracy.

For recognition, supply two MATLAB files in src. The original training set is unavailable.

- `final_wght.mat` contains `input`, one row of 400 column-major features per example.
- `final_desire.mat` contains `desired_out`, one row per example with up to 16 binary digits per character, most significant bit first.

Click recognition to write UTF-8 text to `new_file.txt`. Without training files the GUI stops after segmentation and explains which files are needed.

From src run `test_pipeline` in MATLAB or GNU Octave. The test processes the included TIFF through grayscale, filtering, thresholding and segmentation. Synthetic masks test segmentation and two synthetic vectors test bit decoding. These fixtures do not measure handwriting accuracy.

## Related research

[Implementation of FPGA Based Pre-Processing Algorithms for Devnagri Script Recognition System](https://orcid.org/0000-0003-0055-4997/163576194) Â· IEEE ISVLSI. The paper covers hardware preprocessing. This repository contains the MATLAB workflow and a [Verilog adder](src/adder.v).

## Contributors

Charudatta Korde, Amey Naik, Karan Rane and Vibhav Khedekar

[Contribution guidelines](Contribute) Â· [Contact](mailto:152109007c@gmail.com) Â· [MIT License](License)

Copyright Â© 2024 charudatta10
