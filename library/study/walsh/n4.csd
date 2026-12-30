<CsoundSynthesizer>
; The tones hang longer and longer, and become short again
; Study Room Rory Walsh, Dr.B's Csound Instrument Library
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
giKey[] fillarray 48, 60, 55, 63, 67, 60, 55, 70
instr 1                              ; the hand on the knobs, and the eighth notes
kcut  = 1100
      chnset kcut, "cut"
kspr  = 5
      chnset kspr, "leaves"
katt  = .006
      chnset katt, "attack"
krel  = linseg:k(.04, 4.5, 2.2, 4.5, .04)
      chnset krel, "release"
kn    init 0
if metro(5) == 1 then
      event "i", 2, 0, .17, giKey[kn%8]
 kn   = kn+1
endif
endin
instr 2                              ; two saws and a filter. It reads the knobs by their names
kenv  linsegr 0, chnget:i("attack"), 1, chnget:i("release"), 0
a1    vco2 .3, cpsmidinn(p4)*cent(chnget:k("leaves"))
a2    vco2 .3, cpsmidinn(p4)*cent(-chnget:k("leaves"))
asig  moogladder a1+a2, port(chnget:k("cut"), .02, chnget:i("cut")), .3
asig  = asig*kenv*.42
gaL   = gaL+asig
gaR   = gaR+asig
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.12)*1.0), tanh((gaR+awR*0.12)*1.0)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .1 9
i 90 0 12
e
</CsScore>
</CsoundSynthesizer>
