<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-pluck-snare.csd: Snares from pluck
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gasig1    init      0
gasig2    init      0

          instr     1
; pluck

ienv      =         2
iamp      =         ampdb(p4)

k2        poscil    iamp, 1/p3, ienv

imeth     =         4
iparm1    =         p6
iparm2    =         p7

asig      pluck     k2, p5, 440, 0, imeth, iparm1, iparm2

; pan
ipan      random    0, 1
aL, aR    pan2      asig, ipan

aout1     clip      aL, 0, ampdb(80)  ; limiter
aout2     clip      aR, 0, ampdb(80)

          outs      aout1/8856, aout2/8856

          vincr     gasig1, aout1
          vincr     gasig2, aout2

          endin

          instr     2                 ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

a1        dcblock2  aL
a2        dcblock2  aR

          outs      a1/8856, a2/8856

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 5 .001 40 1 4056 .001
i 1 0   0.4  80 180 0.95 3
i 1 0.6 0.25 74 300 0.5  1.2
i 1 0.9 0.8  74 180 0.95 3
i 1 1.2 0.25 74 440 0.7  1
i 1 1.6 0.4  80 100 0.9  1
i 1 2.2 0.25 74 300 0.5  1.2
i 1 2.5 0.8  74 180 0.95 3
i 1 2.8 0.25 74 180 0.95 3
i 1 3.2 0.4  80 100 0.9  1
i 1 3.8 0.25 74 300 0.5  1.2
i 1 4.1 0.8  74 180 0.95 3
i 1 4.4 0.25 74 440 0.7  1
i 1 4.8 0.4  80 100 0.9  1
i 1 5.4 0.25 74 300 0.5  1.2
i 1 5.7 0.8  74 180 0.95 3
i 1 6   0.25 74 440 0.7  1
i 1 6.4 0.4  80 100 0.9  1
i 1 7   0.25 74 300 0.5  1.2
i 1 7.3 0.8  74 180 0.95 3
i 1 7.6 0.25 74 440 0.7  1
i 1 8   0.4  80 100 0.9  1
i 1 8.6 0.25 74 180 0.95 3
i 1 8.9 0.8  74 180 0.95 3
i 1 9.2 0.25 74 440 0.7  1
i 2 0   14
e
</CsScore>
</CsoundSynthesizer>
