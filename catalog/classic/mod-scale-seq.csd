<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scale-seq.csd: Sines That Follow the Chord
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaOutL    init      0
gaOutR    init      0

; alwayson "metronome"
          alwayson  "sequence"
          alwayson  "Verb"
          seed      0

gitranspose init      0

; instr  metronome

; ktrig  metro 10
; schedkwhennamed ktrig, 0, 0, "sequence", 0, 48

; endin

          event_i   "i", "letsStart", 0, 500
          instr     1999  ; the end
          event_i   "e", 0, 45
          endin

          instr     letsStart
kchordChange metro     0.2
          schedkwhen kchordChange, 0, 0, "thisThing", 0, 1
          endin

          instr     thisThing
ifn       =         20
ichrdndx  random    0, 3
; kchrdndx phasor 2
ichrd     table     ichrdndx, ifn
gitranspose =         ichrd
; print gitranspose
          endin

          instr     sequence

inote     random    40, 100
icps      =         cpsmidinn(int(inote))
iamp      random    0, 127

; ktrig_out seqtime 2, 2, 2, 0, giseq
ktrig_out metro     10
kdur      random    0.001, 0.15

          schedkwhennamed ktrig_out, 0, 0, "sine", 0, kdur, icps, 0.5

          endin

          instr     sine

ipan      random    0, 1

; SCALE
ifn       =         2
ipchndx   random    0, 5
ipch      table     ipchndx, ifn

ichance   random    0, 100

          if ichance<33 then

inote0    table     0, ifn
inote1    table     1, ifn
inote2    table     2, ifn
inote3    table     3, ifn

iamp1     random    0, 100
iamp1     =         iamp1/100

iamp2     random    0, 100
iamp2     =         iamp2/100

iamp3     random    0, 100
iamp3     =         iamp3/100

iamp0     random    0, 100
iamp0     =         iamp0/100

          elseif ichance>66 then

inote0    table     1, ifn
inote1    table     2, ifn
inote2    table     3, ifn
inote3    table     4, ifn

iamp1     random    0, 100
iamp1     =         iamp1/100

iamp2     random    0, 100
iamp2     =         iamp2/100

iamp3     random    0, 100
iamp3     =         iamp3/100

iamp0     random    0, 100
iamp0     =         iamp0/100

          else
inote0    table     0, ifn
inote1    table     1, ifn
inote2    table     2, ifn
inote3    table     3, ifn

inote0    =         inote0-12
          endif

; CHORD ROMAN NUMERAL

ifn       =         20
ichrdndx  random    0, 2
; kchrdndx phasor 2
ichrd     table     ichrdndx, ifn

iamp      =         p5/127

aRV       rspline   0.001, 2, 0.2, 1

aEnv      linsegr   0, 0.01, 0.7, 0.2, 0.01, 0.1, 0
aSine     oscili    aEnv/8, cpsmidinn(ipch+gitranspose), 1

aSine0    oscili    iamp0*aEnv/8, cpsmidinn(inote0+gitranspose), 1

aSine1    oscili    iamp1*aEnv/8, cpsmidinn(inote1+gitranspose), 1

aSine2    oscili    iamp2*aEnv/8, cpsmidinn(inote2+gitranspose), 1

aSine3    oscili    iamp3*aEnv/8, cpsmidinn(inote3+gitranspose), 1

          outs      (aSine*ipan)*6.4, (aSine*(1-ipan))*6.4

aChord    =         aSine0+aSine1+aSine2+aSine3

          outs      (0.1*(aChord))*6.4, (0.1*(aChord))*6.4

irvbgain  =         0.1

gaOutL    =         gaOutL + (aSine*irvbgain)
gaOutR    =         gaOutR + (aSine*irvbgain)

          endin

          instr     Verb

; REVERB

irvbtime  =         0.7

aL, aR    reverbsc  gaOutL, gaOutR, irvbtime, 5000

; aCL compress2 aL,

          outs      aL*6.4, aR*6.4

gaOutL    =         0
gaOutR    =         0

          endin
</CsInstruments>
<CsScore>
; WAVEFORMS
f 1 0 1024 10 1 .2  ; .2

; SCALES
f 2 0 64 -2 52 60 62 67 71
f 3 0 64 -2 51 60 62 67 71

; CHORD PROGRESSIONS
f 20 0 64 -2 0 4 8

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "letsStart" 0   0.66 48 100
i "letsStart" 0.6 0.66 55 80
i "letsStart" 1.2 0.66 60 90
i "letsStart" 1.8 0.66 63 85
i "letsStart" 2.4 0.66 67 95
i "letsStart" 3   0.66 72 110
i "letsStart" 3.6 0.66 70 90
i "letsStart" 4.2 1.32 67 80
i "letsStart" 5.4 3    48 85
i "letsStart" 5.4 3    60 85
i "letsStart" 5.4 3    63 85
i "letsStart" 5.4 3    67 85

i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
