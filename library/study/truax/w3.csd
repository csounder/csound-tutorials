<CsoundSynthesizer>
; Grains: four times slower, at the same pitch
; Study Room Barry Truax, Dr.B's Csound Instrument Library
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
giBird ftgen 1, 0, 0, 1, "bird.wav", 0, 0, 1
giWin  ftgen 2, 0, 4097, 20, 2
instr 1                              ; one of twelve streams. p4 how fast it walks through the recording, p5 loudness, p6 which stream
idur   = .11
aph    phasor 1/idur, frac(p6*.381)
kph    downsamp aph
kold   init 2
kst    init 0
kpan   init .5
kwalk  line 0, p3, p3*p4                ; the slow walk through the recording
if kph < kold then                   ; a new grain: take it from here, and a little scattered
 kst   = limit(kwalk+random:k(-.02, .02), 0, 3.4)
 kpan  = random:k(0, 1)
endif
kold   = kph
awin   tablei aph, 2, 1
a1     tablei upsamp(kst)*sr+aph*idur*sr, 1
a1     = a1*awin*p5*linseg:k(0, .05, 1, p3-.35, 1, .3, 0)
gaL    = gaL+a1*sqrt(1-kpan)
gaR    = gaR+a1*sqrt(kpan)
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.7, 7000
       outs tanh((gaL+awL*0.08)*1), tanh((gaR+awR*0.08)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0 14 .25 .125 0
i 1 0 14 .25 .125 1
i 1 0 14 .25 .125 2
i 1 0 14 .25 .125 3
i 1 0 14 .25 .125 4
i 1 0 14 .25 .125 5
i 1 0 14 .25 .125 6
i 1 0 14 .25 .125 7
i 1 0 14 .25 .125 8
i 1 0 14 .25 .125 9
i 1 0 14 .25 .125 10
i 1 0 14 .25 .125 11
i 90 0 15.5
e
</CsScore>
</CsoundSynthesizer>
