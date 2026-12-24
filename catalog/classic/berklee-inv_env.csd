<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-inv_env.csd: Envelope Turned Around
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; inv_env.orc

          instr     3                             ; p3=duration of note
k1        linen     p4, p6, p3, p7                ; p4=amp
a1        oscil     k1, p5, 1                     ; p5=freq

iinvatac  =         1/p6                          ; GIVES INVERSE OF ATTACK TIME
iinverelea =         1/p7                         ; GIVES INVERSE OF RELEASE TIME

k2        linen     p4, iinvatac, p3, iinverelea  ; GIVES - ENVELOPE
a2        oscil     k1, p5, 1                     ; OPPOSITE SINE

amix      =         a1+a2
          outall    amix
          endin
</CsInstruments>
<CsScore>
; toot3.sco

f 1 0 4096 10 1  ; SINE WAVE

;  ins     strt dur  amp(p4)   freq(p5)  attack(p6)     release(p7)
i 3 0   1 .214 440 05  .7  .5
i 3 1.5 1 .214 440 .9  .1  .8
i 3 3   1 .107 880 .02 .99 .2
i 3 4.5 1 .107 880 .7  .01 .3
i 3 6   2 .427 220 .5  .5  .4
e
</CsScore>
</CsoundSynthesizer>
