<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-clarinet.csd: Bohlen-Pierce: Clarinet
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

gisin     ftgen     1, 0, 16384, 10, 1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 12
          endin

          instr     1

kvol      =         0.944882  ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 6, 1 to 0
kpan      port      kpan, .1

iveloc    =         .7*p5/127
inote     cpstuni   p4, gipierce

kgate     linenr    iveloc, 0, 1, 1
kenv      linsegr   0, 0.1, 1, 2-0.3, 1, 0.2, 0
kramp     linsegr   0, 2/2, 4, 2/2, 0
k1        =         kramp * (.8 - 1/.8)/2
k2a       =         kramp * (.8 + 1/.8)/2
k2b       =         200 * k2a
k3a       table     k1*2, 111, 0, 0, 0
k3b       =         k3a * (-1/2)
a1        oscil     k2b, inote*2, 333
a2        oscil     k1, inote*2, 333
a3        =         kenv * .122 * exp(a2+k3b)
asig      oscil     a3, inote+a1, 1

asig      =         asig*kgate*kvol

asig      clip      asig, 1, 28000
aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
          outs      aL, aR
          vincr     ga1, aL*.44
          vincr     ga2, aR*.44
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.80, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL, aR
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
f 1 0 8192 10 1
f 111 0 8192 -12 8  ; BESSEL FUNCTION TABLE
f 333 0 8192 9 1 1 90  ; COSINE WAVE TABLE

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
</CsScore>
</CsoundSynthesizer>
