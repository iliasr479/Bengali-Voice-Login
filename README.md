# Bengali voice login

A MATLAB system that checks who is speaking from recorded Bengali speech. It was built as a model of a security step for a bank: a person says their name and their ID, and is let in only if both match the same stored voice.

## How it works

1. **Clean up.** Silence is cut from the recording, frame by frame, using the background noise at the start as the reference.
2. **Describe the voice.** Each recording becomes a set of mel-frequency cepstral coefficients (MFCCs), with their first and second differences. These follow how the ear hears pitch.
3. **Compare.** Dynamic time warping (DTW) measures the distance to every stored sample, and the person with the lowest average distance is picked.
4. **Decide.** Access is given only when the name and the ID point to the same person.

![A recording before and after silence removal](images/preprocessing.jpg)

![Mel filterbank](images/mel-filterbank.jpg)

## Results

Tested with three people. Each said their own name 30 times and the other people's names 30 times.

| Speaker | Own name accepted | Other names rejected |
| --- | --- | --- |
| 1 | 26 of 30 | 24 of 30 |
| 2 | 23 of 30 | 25 of 30 |
| 3 | 28 of 30 | 25 of 30 |

Results were weaker in noise, and when someone came back days after recording their samples. This is a course project, not a security product.

## Run it

You need MATLAB with the Signal Processing Toolbox and a microphone.

1. Put the files in `matlab/` in one folder.
2. Add the MFCC helper functions. They were written by others, so they are not copied here:
   - `vec2frames.m`, `trifbank.m` and `mfcc.m` from [HTK MFCC MATLAB by Kamil Wojcicki](https://www.mathworks.com/matlabcentral/fileexchange/32849-htk-mfcc-matlab)
   - `mfcc2delta.m`, a common function for the difference features

   The project calls a small wrapper, `mfcc_c.m`. It is `mfcc.m` changed to return the average of each coefficient over all frames, followed by its first and second differences.
3. Record your own prompt sounds: `Name1.wav`, `ID.wav`, `Welcome1.wav`, `Sorry.wav` and `Thank You.wav`.
4. Run `main_code.m`, choose **Sign up** to store samples, then **Log in**.

The voice recordings from the project are left out on purpose, to protect the people who made them.

## Team

Sheikh Tariful Islam, Nasimul Islam Nayeem, Ilias Ahmad and Abdullah Al Mamun. Course project at BUET.
