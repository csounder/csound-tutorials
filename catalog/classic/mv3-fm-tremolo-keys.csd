<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fm-tremolo-keys.csd: FM with a Fast Tremolo
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     119
icps      =         cpsmidinn(p4)
iamp      =         .473*p5/127
kindx     init      1.07087           ; controller 10, 1 to 10
kcar      init      0.574803          ; controller 11, .5 to 10
kmod      init      2.8937            ; controller 12, .5 to 10
klfofrq   init      15.6142           ; controller 13, 1 to 30
kenv      oscil     iamp, klfofrq, 8  ; LFO
a1        foscil    kenv, icps, kcar, kmod, kindx, 1
kenv      madsr     .1, .1, .6, .3
          outall    a1 * kenv
          endin
</CsInstruments>
<CsScore>
; Function 1 uses the GEN10 subroutine to compute a sine wave
; Function 8 uses the GEN05 subroutine to compute an exponential ADSR envelope function

f 1 0 4096 10 1
f 8 0 1024 5 .01 256 1 192 .5 256 .5 64 .01

;  ins  strt  dur p4amp   p5frq  p6fn p7envfn loopfrq     fc  fm     indx1    indx2
;  i119  0  3   10000  440     1   8  30  1 1 10  1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 119 0   0.66 48 100
i 119 0.6 0.66 55 80
i 119 1.2 0.66 60 90
i 119 1.8 0.66 63 85
i 119 2.4 0.66 67 95
i 119 3   0.66 72 110
i 119 3.6 0.66 70 90
i 119 4.2 1.32 67 80
i 119 5.4 3    48 85
i 119 5.4 3    60 85
i 119 5.4 3    63 85
i 119 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
