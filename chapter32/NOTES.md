# Chapter 32, CSD edition: changes and questions

Marc Resibois, "Adding New Unit Generators to Csound." The book has only C code for this chapter. The text is taken from the printed book, and every sentence was compared with the print after the page was built.

## New in this edition
- **3201** is the opcode `impulse`, written in Csound itself. The impulse is heard alone and then strikes three resonant filters.
- **impulse.c** is the code of the chapter as a plugin for today's Csound. I compiled it and ran it with Csound 7.1 on Linux. Its output is identical to 3201, sample for sample.
- **3202** plays `dam` in the four ways of figure 32.8: compressor, expander, limiter and noise gate. `dam` is still part of Csound.
- **3203** is the whole algorithm of `dam` in Csound itself, with the names of the C code. Its output is identical to the built-in `dam`, sample for sample.
- These examples are my work, not Marc Resibois's, and the page says that they are new.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Impulse | `typedef {` | `typedef struct {` |
| Impulse | `impulseinit(void)` and `impulse(void*)`, which then use `p` | `(IMPULSE *p)` |
| Impulse | `p->aout[I]=*(p->iamplitude)` | `p->aout[0]=*(p->iamp)`, the name in the structure |
| Executable | "This variable is know globally" | "known" |
| Dam | "will depend of", "take a look to", "should raise" | "depend on", "look at", "should rise" |
| Dam | "deduct a target gain" | "deduce" |
| Figure 32.6 | (InputPower/Threshold)(1/CompressionRatio) | the second part is an exponent |
| Figure 32.7 | both boxes "gain-downSpeed", and both "cratio2" | "gain + upSpeed" for the rising gain, and "cratio1" above the threshold, as in the code |
| Initialization | several words printed without spaces | separated |
| Main routine | `* /` | `*/` |

In today's Csound the rise and fall times of `dam` are in seconds. The book has milliseconds. A note on the page says so.

## Figures
- All seven figures were drawn again. The curves of 32.5 and 32.6 are computed from the formulas.

## Checks
- The 3 CSDs render in both styles without clipping, and Classic and Modern are identical.
- They played from the page in Chrome with no errors, and the page fits a phone.
