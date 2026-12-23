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

1. Select `original_hand_written_text.tif` from the current folder. The file picker passes only the filename to `imread`.
2. Enter `0.3 0.2 0.1` for the original grayscale example and run the conversion.
3. Try a threshold of `100`. Compare the binary result with the saved image above.

## Where the archived workflow stops

The [GUI](src/simplegui_neww.m) calls `i_segrecn`, while the supplied segmentation function is [i_segkar](src/i_segkar.m). Their compatibility needs checking. The recognition callback also loads `final_wght` and `final_desire` for the [perceptron](src/it_perceptron.m). Those files are absent from this checkout. Full recognition and the UTF-8 output file `new_file.txt` therefore require additional project files.

## Related research

[Implementation of FPGA Based Pre-Processing Algorithms for Devnagri Script Recognition System](https://orcid.org/0000-0003-0055-4997/163576194) · IEEE ISVLSI. The paper covers hardware preprocessing. This repository contains the MATLAB workflow and a [Verilog adder](src/adder.v).

## Contributors

Charudatta Korde, Amey Naik, Karan Rane and Vibhav Khedekar

[Contribution guidelines](Contribute) · [Contact](mailto:152109007c@gmail.com) · [MIT License](License)

Copyright © 2024 charudatta10
