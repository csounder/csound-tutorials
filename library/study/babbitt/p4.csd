<CsoundSynthesizer>
; A nightingale
; Study Room Milton Babbitt, Dr.B's Csound Instrument Library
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
giSine ftgen 0, 0, 8192, 10, 1
giSig  ftgen 0, 0, 1024, 19, .5, .5, 270, .5
; the vowels of a soprano: a e i o u, and for each one three formants (Hz, dB, width)
giVow  ftgen 0, 0, -45, -2, 800,0,80, 1150,-6,90, 2900,-32,120,  350,0,60, 2000,-20,100, 2800,-15,120,  270,0,60, 2140,-12,90, 2950,-26,100,  450,0,40, 800,-11,80, 2830,-22,100,  325,0,50, 700,-16,60, 2700,-35,170
opcode Vow, k, ki                                 ; reads one number of the vowels, and walks from one vowel to the next
 kv, icol xin
 k0    = limit(floor(kv), 0, 4)
 ka    tablekt k0*9+icol, giVow
 kb    tablekt min(k0+1, 4)*9+icol, giVow
       xout ka+(kb-ka)*(kv-k0)
endop
opcode Sing, a, kk                                ; a soprano: Hz, vowel
 kf, kv xin
 kf1   = max(kf, Vow(kv, 0))
 a1    fof ampdb(Vow(kv, 1)), kf, kf1, 0, Vow(kv, 2), .003, .02, .007, 40, giSine, giSig, 3600
 a2    fof ampdb(Vow(kv, 4)), kf, max(kf, Vow(kv, 3)), 0, Vow(kv, 5), .003, .02, .007, 40, giSine, giSig, 3600
 a3    fof ampdb(Vow(kv, 7)), kf, Vow(kv, 6), 0, Vow(kv, 8), .003, .02, .007, 40, giSine, giSig, 3600
       xout a1+a2+a3
endop

instr 2                              ; the soprano, or one of her recordings. p9 from this vowel, p10 to this vowel, p11 slides in from (half-tones), p12 0 live, 1 from the tape
kt     line p4, p3, p4+p3
kv     = p9+(p10-p9)*min(1, kt/p8)
kvib   oscili limit(kt-.18, 0, .5)*.022, 5.4, giSine
kf     = p7*2^(p11*exp(-kt*22)/12)*(1+kvib)
asig   Sing kf, kv
if p12 == 1 then                                 ; the tape: a little narrower, and with a shadow of itself
 asig  butterbp asig, 1900, 2600
 ad    vdelay3 asig, a(12+3*oscili:k(1, .7, giSine)), 60
 asig  = asig+ad*.7
endif
asig   = asig*.075*min(1, kt*28)*min(1, max(0, (p8-kt)*14))
aL     = asig
aR     = asig
gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin

instr 3                              ; the nightingale. p9 which figure: 0 a call, 1 a trill, 2 a slide up
kt     line p4, p3, p4+p3
ku     = kt/p8
if p9 == 0 then
 kf    = p7*(1+.35*exp(-kt*40)-.05*ku)
elseif p9 == 1 then
 kf    = p7*(1+.09*oscili:k(1, 17+9*ku, giSine))
else
 kf    = p7*(.8+.4*ku*ku)
endif
asig   foscili 1, limit(kf, 200, 9000), 1, 2, .25+.3*ku, giSine
aeol   = 1-(p9 == 1 ? .55 : .1)*(.5+.5*oscili:a(1, 17+9*ku, giSine))
asig   = asig*aeol*.2*min(1, kt*90)*min(1, max(0, (p8-kt)*30))
aL     = asig
aR     = asig
gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.12)*1), tanh((gaR+awR*0.12)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 2 0.00 0.60 0 0.46 0.5 440.0 0.60 0 1 0 0
i 2 0.64 0.35 0 0.46 0.5 523.25 0.35 2 3 1 0
i 2 1.03 0.35 0 0.46 0.5 466.16 0.35 1 2 1 0
i 2 1.42 0.90 0 0.46 0.5 698.46 0.90 0 1 1 0
i 2 2.36 1.30 0 0.46 0.5 622.25 1.30 3 0 1 0
i 3 4.40 .16 0 .7 .75 1760.0 .16 0
i 3 4.49 .16 0 .7 .75 1975.53 .16 1
i 3 4.58 .16 0 .7 .75 2217.46 .16 2
i 3 4.72 .16 0 .7 .75 2093.0 .16 1
i 3 4.81 .16 0 .7 .75 2349.32 .16 2
i 3 4.90 .16 0 .7 .75 2637.02 .16 0
i 3 5.04 .16 0 .7 .75 1864.66 .16 2
i 3 5.13 .16 0 .7 .75 2093.0 .16 0
i 3 5.22 .16 0 .7 .75 2349.32 .16 1
i 3 5.36 .16 0 .7 .75 2793.83 .16 0
i 3 5.45 .16 0 .7 .75 3135.96 .16 1
i 3 5.54 .16 0 .7 .75 3520.0 .16 2
i 3 5.68 .16 0 .7 .75 2489.02 .16 1
i 3 5.77 .16 0 .7 .75 2793.83 .16 2
i 3 5.86 .16 0 .7 .75 3135.96 .16 0
i 90 0 9.5
e
</CsScore>
</CsoundSynthesizer>
