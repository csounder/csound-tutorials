<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-pluck-drum-keys.csd: Three Plucks and Noise
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         .0415*p5/127                ; CONVERT VELOCITY TO AMP, REMAP TO TABLE
irand     =         .5*p5/127                   ; FLUCTUATION
ifrnd     =         cpsmidinn(p4)               ; CONVERT MIDI NOTE NUMBER TO Hz
ifrnd1    =         ifrnd + irand
ifrnd2    =         ifrnd1 * 2
ifrnd3    =         ifrnd1 * 3

icps      =         261.6                       ; CONSTANT PITCH
iband     =         ifrnd1/10
kamp      linenr    iamp, .001, .5, .001        ; GATE

asig      pluck     kamp, icps, icps, 2, 3, .5  ; METHOD 3, DRUM

aflt1     reson     asig, ifrnd2, iband
aflt2     reson     aflt1, ifrnd2, iband * 1.2
aflt3     reson     aflt2, ifrnd3, iband * 2.1
abal      balance   aflt3, asig
          outall    abal

          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 4096 8 0.00 273 0.620 702 0.860 1508 0.870 676 0.620 351 -0.010 286 -0.760 300 0.00
f 3 0 128 5 1 128 8  ; for veloc to non-linear amp

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
