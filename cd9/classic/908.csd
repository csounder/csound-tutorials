<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 908.csd: A Noise Synth
; Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     908               ; THE SLIDERS OF THE ORIGINAL ARE ENVELOPES HERE
kpit      linseg    .2, 4, .85, 4, .4, 4, .95, p3-12, .1 ; PITCH SLIDER
kfac      linseg    .3, p3*.5, .9, p3*.5, .5 ; PITCH FACTOR SLIDER
klfor     linseg    .1, 6, 1, 6, .3, p3-12, 1 ; LFO PITCH SLIDER
klfoa     linseg    0, 3, .5, 5, 4, p3-8, .5 ; LFO AMPLITUDE SLIDER
kpan      randh     .5, 5, .5
kpan      port      kpan+.5, .05, .5
kwave     line      2, p3, 8.99       ; WAVE MENU: TABLES 2 TO 8
; A "WRONG" WAY TO USE cpspch, TO GET INTERESTING RESULTS
kpitch    port      cpspch(kpit*15*kfac), .005
klfo      oscili    klfoa*kpitch/10, klfor*20, 1
aphs      phasor    kpitch+klfo
asig      tablekt   aphs, int(kwave), 1
asig      =         asig*.25
arevl     reverb    asig, 1.5
arevr     reverb    asig, 2.5
kenv      linseg    0, .05, 1, p3-1.05, 1, 1, 0
          outch     1, (arevl*.1+asig*(1-kpan))*kenv, 2, (arevr*.1+asig*kpan)*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                    ; sine wave
f2   0  512   5 .01 256 1 256 .01                                                     ; triangle
f3   0  512   10 1 0 .9 0 .8 0 .7 0 .6 0 .5 0 .4 0 .3 0 .2 0 .1                       ; square
f4   0  512   21 1 1                                                                  ; noise
f5   0  512   7 -1 500 1 12 -1                                                        ; sawtooth 1
f6   0  512   10 1 .95 .9 .85 .8 .75 .7 .65 .6 .55 .5 .45 .4 .35 .3 .25 .2 .15 .1 .05 ; sawtooth 2
f7   0  512   10 1 1 1 1 1                                                            ; buzz 1
f8   0  512   10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1                                      ; buzz 2

; ins  strt  dur
i 908  0     20
</CsScore>
</CsoundSynthesizer>
