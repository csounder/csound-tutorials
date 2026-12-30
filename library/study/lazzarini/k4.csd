<CsoundSynthesizer>
; Modified FM: two peaks cross
; Study Room Victor Lazzarini, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giexpT ftgen 0, 0, 65537, "exp", 0, -14, 1
giCos  ftgen 0, 0, 65536, 11, 1
opcode HelmPeak, a, akkk                 ; modified FM: one peak. Phase, frequency of the tone, center, width
aph, kfo, kfc, kbw xin
kg    = exp(-kfo/(.29*kbw*4*exp(-1)))
kndx  = min(2*kg/((1-kg)*(1-kg)), 60)
kn    = int(kfc/kfo)
ka    = kfc/kfo-kn
aenv  tablei kndx*(1-tablei:a(aph, giCos, 1, 0, 1))/14, giexpT, 1
      xout ((1-ka)*tablei:a(aph*kn, giCos, 1, 0, 1)+ka*tablei:a(aph*(kn+1), giCos, 1, 0, 1))*aenv
endop

instr 1
khz  = 110*(1+.004*oscili:k(1, 4.8))
aph  phasor khz
asig = .6*HelmPeak(aph, khz, expon:k(300, p3, 2600), 140)+.6*HelmPeak(aph, khz, expon:k(2600, p3, 300), 140)
asig = asig*linseg:a(0, .05, 1, p3-.35, 1, .3, 0)*.4
gaL  = gaL+asig
gaR  = gaR+asig
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.12)*0.48), tanh((gaR+awR*0.12)*0.48)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .1 9
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
