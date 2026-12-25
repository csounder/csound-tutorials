<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fm-clarinet-keys.csd: FM Clarinet for the Keyboard
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; FM SQUARE SYNTH
icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127
iscale    =         iamp / 2000
iattk     =         .1
keg       expseg    .001, iattk, 1, .1, .6, .2, .9, .3, .6, 1, .001, 999, .001
keg       linenr    iamp * keg, iattk, .5, .25
kmeg      expseg    .001, iattk, iscale, .3, .9, .1, .6, 1, .001, 999, .001
asig      foscil    keg, icps, 1, 2.002, kmeg, 1
          outall    asig/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 100 0 128 7 0 128 1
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
