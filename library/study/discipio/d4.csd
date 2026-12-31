<CsoundSynthesizer>
; fire: ten times, very narrow and very slow
; Study Room Di Scipio, Dr.B's Csound Instrument Library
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
giSine ftgen 0, 0, 16384, 10, 1
opcode Safe, aa, aak
 a1, a2, kmx xin
 k1    rms a1+a2, 8
 k1    portk k1, .05
 kg    = (k1 > kmx ? kmx/k1 : 1)
 kg    portk kg, .03
 a1    butterlp a1, 6500
 a2    butterlp a2, 6500
       xout tanh(a1*kg*1.4)*.7, tanh(a2*kg*1.4)*.7
endop
opcode NoIn, aaa, kkkkkkkkk
       setksmps 1
 kg1, kg2, kg3, kf1, kf2, kf3, kx, ks, kn xin
 kl1   init 0
 kb1   init 0
 ky1   init 0
 ke1   init 0
 ko1   init 1
 kl2   init 0
 kb2   init 0
 ky2   init 0
 ke2   init 0
 ko2   init 1
 kl3   init 0
 kb3   init 0
 ky3   init 0
 ke3   init 0
 ko3   init 1
 kr0   rand .0004+kn, 2
 ku1   = ky1*(1-kx*.6)+ky3*kx*1.4+kr0       ; what comes out goes in again
 ku2   = ky2*(1-kx*.6)+ky1*kx*1.4-kr0
 ku3   = ky3*(1-kx*.6)+ky2*kx*1.4+kr0
 kl1   = kl1+kf1*kb1                     ; the tone control of the channel
 kb1   = kb1+kf1*(ku1-kl1-kb1)
 kl2   = kl2+kf2*kb2
 kb2   = kb2+kf2*(ku2-kl2-kb2)
 kl3   = kl3+kf3*kb3
 kb3   = kb3+kf3*(ku3-kl3-kb3)
 ke1   = ke1+(abs(ky1)-ke1)*.00016       ; it gets tired when it is loud, and then it has to sleep
 ke2   = ke2+(abs(ky2)-ke2)*.00009
 ke3   = ke3+(abs(ky3)-ke3)*.00023
 ko1   = (ke1 > .36 ? 0 : (ke1 < .07 ? 1 : ko1))
 kh1   = kg1*(ko1 == 1 ? 1 : 1-ks)*kb1
 ko2   = (ke2 > .36 ? 0 : (ke2 < .07 ? 1 : ko2))
 kh2   = kg2*(ko2 == 1 ? 1 : 1-ks)*kb2
 ko3   = (ke3 > .36 ? 0 : (ke3 < .07 ? 1 : ko3))
 kh3   = kg3*(ko3 == 1 ? 1 : 1-ks)*kb3
 ky1   = tanh(kh1+.25*kh1*kh1/(1+kh1*kh1))
 ky2   = tanh(kh2+.25*kh2*kh2/(1+kh2*kh2))
 ky3   = tanh(kh3+.25*kh3*kh3/(1+kh3*kh3))
       xout upsamp(ky1), upsamp(ky2), upsamp(ky3)
endop
opcode Larsen, a, kkkk
       setksmps 1
 kd, kx, kq, ksp xin
 kgl   init .5
 ke    init 0
 klo1  init 0
 kba1  init 0
 kt1   init 0
 kw1   init 1
 klo2  init 0
 kba2  init 0
 kt2   init 0
 kw2   init 1
 klo3  init 0
 kba3  init 0
 kt3   init 0
 kw3   init 1
 klo4  init 0
 kba4  init 0
 kt4   init 0
 kw4   init 1
 abuf  delayr .06
 atap  deltapi limit:k(kd/343, .0004, .05)
 kin   downsamp atap
 kz    rand .0006, 2
 kin   = kin+kz
 klo1  = klo1+.0147*kba1
 kba1  = kba1+.0147*(kin-klo1-.06*kba1)
 klo2  = klo2+.0263*kba2
 kba2  = kba2+.0263*(kin-klo2-.06*kba2)
 klo3  = klo3+.0431*kba3
 kba3  = kba3+.0431*(kin-klo3-.06*kba3)
 klo4  = klo4+.0769*kba4
 kba4  = kba4+.0769*(kin-klo4-.06*kba4)
 kfa   = .00001*ksp                      ; a tone of the room that was loud for long gets tired, and another one may come
 kt1   = kt1+kfa*(min(1, abs(kba1)*.35)-kt1)
 kw1   = (kt1 > .42 ? .05 : (kt1 < .12 ? 1 : kw1))
 kt2   = kt2+kfa*(min(1, abs(kba2)*.35)-kt2)
 kw2   = (kt2 > .42 ? .05 : (kt2 < .12 ? 1 : kw2))
 kt3   = kt3+kfa*(min(1, abs(kba3)*.35)-kt3)
 kw3   = (kt3 > .42 ? .05 : (kt3 < .12 ? 1 : kw3))
 kt4   = kt4+kfa*(min(1, abs(kba4)*.35)-kt4)
 kw4   = (kt4 > .42 ? .05 : (kt4 < .12 ? 1 : kw4))
 km    = kin*.16+.09*(kba1*kw1*cos(3.1416*kx*2)+kba2*kw2*cos(3.1416*kq*3)+kba3*kw3*cos(3.1416*kx*5)+kba4*kw4*cos(3.1416*(kq*4+kx)))
 ky    = tanh(kgl*km)
 ke    = ke+(abs(ky)-ke)*.0006
 kgl   = limit(kgl*(1+ksp*.0004*(.2-ke)), .05, 30)
 aout  upsamp ky
       delayw aout
       xout aout
endop

instr 1                              ; the board. p7 and p9, p10 and p11, p12 and p13: Hz of the three channels, from and to. p14 to p16: three times gain. p17 and p18: mixing. p19: tiredness
kt     line p4, p3, p4+p3
ke     = min(1, kt*6)*min(1, max(0, (p8-kt)*5))
ku     = min(1, kt/p8)
kn     = (kt < .03 ? .05 : 0)
k1     = p7*(p9/p7)^ku
k2     = p10*(p11/p10)^ku
k3     = p12*(p13/p12)^ku
a1, a2, a3 NoIn p14, p15, p16, 2*sin(3.14159*k1/44100), 2*sin(3.14159*k2/44100), 2*sin(3.14159*k3/44100), p17+(p18-p17)*ku, p19, kn
a1     = a1*min(1, (500/k1)^.5)
a2     = a2*min(1, (500/k2)^.5)
a3     = a3*min(1, (500/k3)^.5)
aL, aR Safe a1*.8+a2*.45+a3*.15, a1*.15+a2*.45+a3*.8, .2
gaL    = gaL+aL*p5*interp(ke)
gaR    = gaR+aR*p5*interp(ke)
endin

instr 2                              ; the room. the microphone walks from p9, p10 to p11, p12. p13 is how quickly it reacts
kt     line p4, p3, p4+p3
ke     = min(1, kt*6)*min(1, max(0, (p8-kt)*5))
ku     = min(1, kt/p8)
kx     = p9+(p11-p9)*ku
kq     = p10+(p12-p10)*ku
kd     = .4+7*sqrt((kx-.12)*(kx-.12)+(kq-.5)*(kq-.5)*.5)
a1     Larsen kd, kx, kq, p13
a2     delay a1, .011
aL, aR Safe a1, a2, .13
gaL    = gaL+aL*p5*interp(ke)
gaR    = gaR+aR*p5*interp(ke)
endin

instr 3                              ; one grain. p9 is how narrow it is
kt     line p4, p3, p4+p3
ke     = min(1, kt*800)*exp(-kt*7/p8)*min(1, max(0, (p8-kt)*60))
an     rand 1, 2
a1     reson an, p7, p7/p9, 2
a2     oscili .35*min(1, p9/40), p7, giSine
a1     = (a1*.5+a2)*interp(ke)
gaL    = gaL+a1*p5*sqrt(1-p6)*1.41
gaR    = gaR+a1*p5*sqrt(p6)*1.41
endin

instr 4                              ; the same sum, again and again: x becomes sin(r*x). p9, p10: r from, to. p11, p12: how often. p13: how wide it begins
kt     line p4, p3, p4+p3
ke     = min(1, kt*6)*min(1, max(0, (p8-kt)*5))
ku     = min(1, kt/p8)
kr1    = p9+(p10-p9)*ku
kn     = p11+(p12-p11)*ku
aL     poscil p13, p7, giSine
aR     poscil p13, p7*1.013, giSine, .13
aL     = aL+.31
aR     = aR+.31
ki     = 0
while ki < int(kn) do
 aL    = sin(kr1*aL)
 aR    = sin(kr1*aR)
 ki    += 1
od
km     = frac(kn)
aL     = aL+(sin(kr1*aL)-aL)*km
aR     = aR+(sin(kr1*aR)-aR)*km
aL     dcblock2 aL
aR     dcblock2 aR
aL, aR Safe aL*.4, aR*.4, .17
gaL    = gaL+aL*p5*interp(ke)
gaR    = gaR+aR*p5*interp(ke)
endin

instr 5                              ; the silence of a room: the mains, and air
kt     line p4, p3, p4+p3
ke     = min(1, kt*6)*min(1, max(0, (p8-kt)*5))
an     pinkish .5
aL     butterbp an, 260, 300
aR     butterbp an, 410, 500
ah     oscili .25, 60, giSine
ah2    oscili .08, 180, giSine
aL     = aL+ah+ah2
aR     = aR+ah-ah2
gaL    = gaL+aL*p5*interp(ke)
gaR    = gaR+aR*p5*interp(ke)
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.7, 7000
       outs tanh((gaL+awL*0.12)*1), tanh((gaR+awR*0.12)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 4 0 2.7 0 0.72 0.5 1.300 2.7 3.75 3.75 10 10 0.05
i 4 2.5 2.7 0 0.72 0.5 1.300 2.7 3.75 3.75 10 10 0.05
i 4 5 2.7 0 0.72 0.5 1.300 2.7 3.75 3.75 10 10 0.05
i 4 7.5 2.7 0 0.72 0.5 1.300 2.7 3.75 3.75 10 10 0.05
i 90 0 11.5
e
</CsScore>
</CsoundSynthesizer>
