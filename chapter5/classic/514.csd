<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 514.csd: An Orchestra from a Library
; John ffitch. From The Csound Book, chapter 5. Classic style.


#include "my_orc_header"
#include "my_orc_macros"
#include "my_fx"
#include "my_clarinet"
#include "my_bassoon"
#include "my_guitar"

$CLARINET(517)
$BASSOON(518)
$GUITAR(519)
</CsInstruments>
<CsScore>
; ins  strt  dur  amp   frq  pluk  pick  refl
r3 NN
t 0 120
i 519  0     1    0.9   50   0.1   0.9   0.5
i 519  +     1    0.33  100  0.2   0.5   0.1
i 519  +     1    0.36  200  0.5   0.1   0.9
i 599  0     3
s
; ins  strt  dur  amp   frq  fun
r3 NN
t 0 220
i 518  0     0.5  0.3   400  1
i 518  +     .    0.33  500  2
i 518  +     .    0.39  600  3
i 518  +     .    0.54  700  4
i 599  0     2
s
; ins  strt  dur  amp   frq  pan
r2 NN
t 0 120
i 517  0     2    0.3   800  1
i 517  2     2    0.36  400  0
i 517  4     2    0.42  200  0.5
i 599  0     6
s
t 0 60
i 519  0     8    0.9   100  0.1   0.9   0.5
i 518  1     7    0.12  400  4
i 517  2     6    0.24  200  0.2
i 599  0     11
</CsScore>
</CsoundSynthesizer>
