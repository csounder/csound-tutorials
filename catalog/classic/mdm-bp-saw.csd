<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-saw.csd: Bohlen-Pierce: FM Saw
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
          instr     1999               ; the end
          event_i   "e", 0, 21
          endin

          instr     1

kvol      =         0.944882           ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063           ; controller 6, 1 to 0
kpan      port      kpan, .1

ifc       cpstuni   p4, gipierce
imax      =         1*p5/127
kgate     linenr    imax, 0, 1, .01

iamp      =         .188
ifm1      =         ifc
ifm2      =         ifc*3
ifm3      =         ifc*4
indx1     =         7.5/log(ifc)       ; RANGE FROM CA 2 TO 1
indx2     =         15/sqrt(ifc)       ; RANGE FROM CA 2.6 TO .5
indx3     =         1.25/sqrt(ifc)     ; RANGE FROM CA .2 TO .038
kvib      init      0
          timout    0, .75, transient  ; DELAYS VIBRATO FOR P8 SECONDS
kvbctl    linenr    1, .5, 10, .1      ; VIBRATO CONTROL ENVELOPE
krn       randi     .0075, 15          ; RANDOM DEVIATION IN VIB WIDTH
kvib      oscili    kvbctl*.03+krn, 5.5*kvbctl, 1 ; VIBRATO GENERATOR

transient:
          timout    .2, 10, resume     ; EXECUTE FOR .2 SECS ONLY
ktrans    linsegr   1, .2, 0, 1, 0     ; TRANSIENT ENVELOPE
anoise    randi     ktrans, .2*ifc     ; NOISE...
attack    oscil     anoise, 2000, 1    ; ...CENTERED AROUND 2KHz

resume:
amod1     oscili    ifm1*(indx1+ktrans), ifm1, 1
amod2     oscili    ifm2*(indx2+ktrans), ifm2, 1
amod3     oscili    ifm3*(indx3+ktrans), ifm3, 1
asig      oscili    iamp, (ifc+amod1+amod2+amod3)*(1+kvib), 1
asig      linenr    asig+attack, .26, 10, .2

asig      =         asig * kgate * kvol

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
aL        clip      aL, 1, 28000
aR        clip      aR, 1, 28000
          outs      aL, aR
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 21  ; stops after 21 seconds
f 1 0 8192 10 1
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
</CsScore>
</CsoundSynthesizer>
