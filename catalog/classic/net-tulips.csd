<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-tulips.csd: Tulips
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; TULIPS

          instr     1
itablesize =         12
kindex    phasor    p5*p6  ; VARIES PHASE OF LFO VS BEAT
; THUS CREATING MELODIC PATTERNS

plantatulip:
kenv      linen     1, .001, 1/p5, 1/p5*.9
ipitch    table     i(kindex)*itablesize, 2
          timout    0, 1/p5, pluckatulip
          reinit    plantatulip

pluckatulip:
a1        pluck     ampdbfs(p4)*kenv, cpspch(ipitch+p7), p8, 0, 1
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
; TULIP SCORE

f 1 0 8192 10 1
f 2 0 16 -2 6.0 6.06 6.03 6.07 7.01 5.05 6.04 7.02 6.02 7.08 6.05 6.10
; p4=amplitude
; p5=cycle speed
; p6=transposition
; p8=pluck buffer size

i 1 0  20 -20 4   1.1  0    400
i 1 2  18 -20 2   1.15 -1   800
i 1 4  16 -20 8   1.7  1    200
i 1 8  16 -20 12  1.3  2    400
i 1 19 1  -10 8   2.45 3.05 128
i 1 20 4  -20 2   2.65 1.05 128
i 1 20 5  -10 .25 1.45 3.05 128
i 1 25 5  -10 .25 1.25 3.05 128
i 1 25 4  -20 4   1.1  0    480
i 1 25 1  -10 8   2.45 3.05 128
i 1 25 4  -20 10  1.65 2.07 1000
i 1 25 4  -20 11  1.55 2.08 1000
i 1 25 4  -20 12  1.45 2.09 1000
i 1 29 1  -20 8   1.3  4    4000
i 1 30 4  -20 .25 51.3 3    200
e
</CsScore>
</CsoundSynthesizer>
