<CsoundSynthesizer>
; Resonances all at the same distance. After an idea of Max Mathews and Joseph Kohut, 1973
; Study Room Dr.B & Dr.C, Dr.B's Csound Instrument Library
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
opcode Wood, a, aiiip                ; one resonance of the body, and then the next
ain, ifn, inum, isharp, ix xin
ihz    tab_i (ix-1)*3, ifn
idec   tab_i (ix-1)*3+1, ifn
iamp   tab_i (ix-1)*3+2, ifn
iq     = idec*2^isharp
a1     mvmfilter ain, ihz, iq
a1     = a1*iamp/(iq*sr*.5)*(ix%2 == 0 ? -1 : 1)*2^(isharp*.6)
if ix < inum then
 a2    Wood ain, ifn, inum, isharp, ix+1
 a1    = a1+a2
endif
       xout a1
endop
instr 4                              ; the electronic violin. p8 whole length, p9 the melody, p10 how many tones, p11 the body, p12 its resonances, p13 how sharp they are, p14 the singer in it, p15 vibrato, p16 how much wood
kt     line p4, p3, p4+p3
kn     init 0
kn     = 0
while kn < p10-1 && kt >= tab:k(kn*2+2, p9) do
 kn    = kn+1
od
kbeg   = tab:k(kn*2, p9)
knote  = tab:k(kn*2+1, p9)
kst    = kt-kbeg
kmi    = portk(knote, .022, tab_i(1, p9))
kvib   = p15*limit((kst-.12)*2.6, 0, 1)*sin(phasor:k(5.6+jitter:k(.35, 1, 3))*6.2832)*.32
khz    = p7*semitone(kmi+kvib+jitter:k(.05, 2, 6))
kbow   = limit(kst/.07, .25, 1)*(.82+.18*sin(limit(kst, 0, 3)*1.05))*limit((p8-kt)/.16, 0, 1)
kbow   = portk(kbow, .012)
abow   vco2 .5, khz                  ; what the bow does to the string: a sawtooth
abow   = abow*interp(kbow)+rand:a(.012+.05*exp(-kst*22))*interp(kbow)
abow   butterhp abow, 150
aold   Wood abow, p11, p12, p13
asing  butterbp abow, 2900, 900      ; the singing formant
asig   = abow*(1-p16)*.25+aold*p16+asing*p14*1.5
asig   = butterlp(asig, 9500)*4.2*p5*linsegr:a(1, .05, 0)
adel   delay asig, .011
aL, aR pan2 asig, p6
gaL    = gaL+aL*.8+adel*.2
gaR    = gaR+aR*.8-adel*.12
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.86, 7000
       outs tanh((gaL+awL*0.18)*0.62), tanh((gaR+awR*0.18)*0.62)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
f 11 0 -26 -2 0.000 0 1.700 2 2.550 3 3.400 7 5.950 5 6.800 3 7.650 2 9.350 0 10.200 -2 11.050 3 12.750 2 13.600 0 99 0
f 12 0 -60 -2 294 0.009 0.8 588 0.009 0.8 882 0.009 0.8 1176 0.009 0.8 1470 0.009 0.8 1764 0.009 0.8 2058 0.009 0.8 2352 0.009 0.8 2646 0.009 0.8 2940 0.009 0.8 3234 0.009 0.8 3528 0.009 0.8 3822 0.009 0.8 4116 0.009 0.8 4410 0.009 0.8 4704 0.009 0.8 4998 0.009 0.8 5292 0.009 0.8 5586 0.009 0.8 5880 0.009 0.8
i 4 0 17 0 0.62 .5 440 17 11 12 12 20 0 0 1.1 0.95
i 90 0 18
e
</CsScore>
</CsoundSynthesizer>
