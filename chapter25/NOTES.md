# Chapter 25, CSD edition: changes and questions

Elijah Breder and David McIntyre, "Csound-based Auditory Localization." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Please listen to and check, with headphones
- **`HRTFcompact`:** the copy in your class folder is damaged. Six bytes are missing, the first of them near the beginning, so most of the measurements were read out of step. Csound 7 refuses to load it. I used the complete file from the Csound source code. If you have other copies of the class folder, please replace theirs too.
- **2501** plays for 5 seconds, not 7.57, because the recording is 5 seconds long.
- Header: `sr = 44100` (the measurements need it), `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `outs` is `outch`.
- `hrtfer` still works in Csound 7, which calls it deprecated.

## New in this edition
- **2501a:** clicks of noise from twelve places around the listener, with the newer opcode `hrtfstat`.
- **2501b:** a sound that flies past, with Doppler shift, distance and reverb, as the conclusion of the chapter suggests. It uses `hrtfmove2`.
- The measurements are by Bill Gardner and Keith Martin, MIT Media Lab. They are free to use when the authors are named, and the page names them.

## Corrections to the text
| Printed | Now |
|---|---|
| "(DTF).Modern", "1990).Although" | a space added |
| "techniques such a cross-talk" | "such as" |
| "360-q" | "360 − θ" |
| `hrtfer "someSound", -90, 40, ...` | `hrtfer asig, -90, 40, ...` since the opcode takes a signal and not a name |
| "Journal of he Acoustical Society" | "of the" |

## Checks
- All 3 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match.
- The levels at the two ears were measured for all twelve places in 2501a: left and right mirror each other, and front, back and overhead are equal.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
