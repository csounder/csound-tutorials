<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-spline-plunks.csd: Spline Plunks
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
          alwayson  "chordchange"
          alwayson  "trigger"
          seed      0

gitranspose init      0
          instr     1999                                     ; the end
          event_i   "e", 0, 23
          endin

          instr     trigger

kchordChange metro     0.4
          schedkwhen kchordChange, 0, 0, "chordchange", 0, 1

          endin

          instr     chordchange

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

kspline   rspline   0, 4, 0.3, 15
ktrig_out trigger   kspline, 2, 2

gkdur     rspline   0.001, 4, 0.3, 10

          schedkwhennamed ktrig_out, 0, 0, "sine", 0, gkdur  ; , icps, 0.5

          endin

          instr     sine

ipan      random    0, 1

; SCALE
ifn       =         3
ipchndx   random    0, 5
ipch      table     ipchndx, ifn

idur      =         i(gkdur)

aEnv      expsegr   0.01, 0.01, 0.7, idur, 0.01, 0.1, 0.01
aSine     oscili    aEnv/8, cpsmidinn(ipch+gitranspose), 1

          outs      (aSine*ipan)*4.4, (aSine*(1-ipan))*4.4

irvbgain  =         0.1

gaOutL    =         gaOutL + (aSine*irvbgain)
gaOutR    =         gaOutR + (aSine*irvbgain)

          endin

          instr     Verb

; REVERB

irvbtime  =         0.7

aL, aR    reverbsc  gaOutL, gaOutR, irvbtime, 5000

; aCL compress2 aL,

          outs      aL*4.4, aR*4.4

gaOutL    =         0
gaOutR    =         0

          endin
</CsInstruments>
<CsScore>
i 1999 0 23  ; stops after 23 seconds
; WAVEFORMS
f 1 0 1024 10 1 .2  ; .2

; SCALES
f 2 0 64 -2 52 60 62 67 71
f 3 0 64 -2 51 60 62 67 71

; CHORD PROGRESSIONS
f 20 0 64 -2 0 4 8

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "trigger" 0   0.66 48 100
i "trigger" 0.6 0.66 55 80
i "trigger" 1.2 0.66 60 90
i "trigger" 1.8 0.66 63 85
i "trigger" 2.4 0.66 67 95
i "trigger" 3   0.66 72 110
i "trigger" 3.6 0.66 70 90
i "trigger" 4.2 1.32 67 80
i "trigger" 5.4 3    48 85
i "trigger" 5.4 3    60 85
i "trigger" 5.4 3    63 85
i "trigger" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
