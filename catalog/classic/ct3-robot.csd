<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-robot.csd: Robot Talk
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ilen      =         p3
iseed     =         p4
krndfrq   =         p5

krndval   randh     1000, krndfrq, iseed
kenv      linseg    0, ilen/4, .427, ilen/2, .427, ilen/4, 0
a2        oscil     kenv, krndval, 1  ; SINE OSC CONTROLLED BY S&H;;;amp=600
kpan      oscil     1, 0.4, 1

asig1     =         a2*kpan
asig2     =         a2*(1-kpan)

          outs      asig1, asig2
          endin
</CsInstruments>
<CsScore>
; F1 0 512   7 0 50 1 50 .5 300 .5 112 0                ;adsr
f 1 0 2048 10 1  ; SINE WAVE hi-res
; f3 0 512   7 1 17  1 0   0 495                        ;pulse for S&H clk osc
; f4 0 1024  7 .5 256 1 256 .5 256 0 256 .5             ;triangle with offset

i 1 0  3  0.1 5.0
i 1 4  2  0.2 5.5
i 1 7  5  0.3 6.0
i 1 13 2  0.4 6.5
i 1 16 5  0.5 7.0
i 1 22 6  0.6 7.5
i 1 29 10 0.7 8.0
</CsScore>
</CsoundSynthesizer>
