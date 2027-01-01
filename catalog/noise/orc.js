/* Csound Noise: a piece made of nothing but filtered and colored noise. Dr.B & Dr.C, January 1, 2027 */
export const ORC=`; one instrument plays the whole piece. There is no oscillator in it, only noise and filters
; p4 loudness, p5 and p6 from where to where, p7 color, p8 width, p9 shape, p10 how many times per second it trembles
; p11 to p18: eight points of the line, in Hz
opcode Noise, a, ik                    ; thirteen kinds of noise. kf: where the line is. Dust, gravel, glitch, static and crunch look at it
icol, kf xin
if icol == 1 then                      ; pink: every octave is equally strong
 a1    pinker
 a1    = a1*.9
elseif icol == 2 then                  ; brown: each step begins where the last one has ended
 a1    rand .5, .001+rnd(.998), 1
 a1    tone a1, 30
 a1    = a1*16
elseif icol == 3 then                  ; blue: the difference between one step and the next
 a1    pinker
 a1    diff a1
 a1    = a1*1.6
elseif icol == 4 then                  ; dust: single clicks, at irregular times
 a1    dust2 .9, 9+kf*.006
elseif icol == 5 then                  ; gravel: noise that stands still for a moment, and then jumps
 a1    randh .6, 250+kf*2, .001+rnd(.998), 1
elseif icol == 6 then                  ; glitch: a broken machine. Again and again it falls into another mistake, or into a hole
 kwhat init 0
 khold init 1000
 kpit  init 1000
 krate init 9
 ktr   metro krate, .999
 if ktr == 1 then
  kwhat = int(random:k(0, 6.99))
  krate = 3*2^random:k(0, 3.2)
  khold = kf*2^random:k(-1, 3)
  kpit  = kf*2^random:k(-2, 1)
 endif
 ahold randh .6, limit(khold, 60, 30000), .001+rnd(.998), 1
 abuz  oscili 9, limit(kpit*.25, 20, 4000)
 abuz  = limit(abuz, -.42, .42)
 atick mpulse .95, 1/limit(kpit*.03, 4, 90)
 asin1 oscili .5, limit(kpit*3, 100, 14000)
 a1    = (kwhat == 0 ? ahold : (kwhat == 1 ? abuz : (kwhat == 2 ? atick : (kwhat == 3 ? asin1 : (kwhat == 4 ? ahold*abuz*2 : a(0))))))
elseif icol == 7 then                  ; static: a radio between two stations. Hiss that fades, crackles of every size, and a hum
 a2    rand .5, .001+rnd(.998), 1
 kfade randi .5, 2.3, .001+rnd(.998), 1, .5
 kflut randh .5, 31, .001+rnd(.998), 1, .5
 acr   dust2 1, 14+70*kfade*kfade
 acr2  dust2 1, 3
 acr   reson acr*(.15+kflut), limit(kf*1.4, 200, 9000), limit(kf*1.1, 200, 8000), 0
 acr2  reson acr2, limit(kf*.5, 120, 4000), 500, 0
 ahum  oscili .05, 100
 a1    = a2*(.12+.5*kfade*(.6+.4*kflut))+acr*.5+acr2*.9+ahum
elseif icol == 8 then                  ; rustle: paper, leaves, a coat. Very fast and very irregular
 a1    rand .5, .001+rnd(.998), 1
 a1    butterhp a1, 1400
 kr1   randh .5, 70, .001+rnd(.998), 1, .5
 kr2   randi .5, 5, .001+rnd(.998), 1, .5
 kr3   port kr1*kr1*kr1*(.15+1.4*kr2*kr2), .004
 a1    = a1*interp(kr3)*7
elseif icol == 9 then                  ; crunch: many small things break at once. Snow, gravel, an apple
 kr1   randh .5, 13, .001+rnd(.998), 1, .5
 kr2   randh .5, 190, .001+rnd(.998), 1, .5
 adu   dust2 1, 25+420*kr1*kr1*kr1
 a1    reson adu, limit(kf*2^(kr2*3-1.5), 80, 14000), limit(kf*.5, 60, 6000), 0
 a2    rand .5, .001+rnd(.998), 1
 kcr   downsamp follow(a1, .004)
 a1    = a1*.9+a2*interp(port(kcr, .003))*1.1
elseif icol == 10 then                 ; violet: still sharper than blue
 a1    rand .5, .001+rnd(.998), 1
 a1    diff a1
 a1    = a1*.8
elseif icol == 11 then                 ; gray: for the ear, and not for the meter, equally strong everywhere
 a2    rand .5, .001+rnd(.998), 1
 a1    tone a2, 90
 a3    butterhp a2, 9000
 a1    = a2*.3+a1*3.4+a3*.5
elseif icol == 12 then                 ; green: the middle of white, as in a forest
 a2    rand .5, .001+rnd(.998), 1
 a1    butterbp a2, 500, 420
 a1    = a1*5+a2*.05
else                                   ; white: all frequencies, equally strong
 a1    rand .5, .001+rnd(.998), 1
endif
       xout a1
endop

opcode Filter, a, aikk                 ; ten filters for the streams. kf: where, kq: from gentle (0) to singing (1)
ain, ityp, kf, kq xin
kf     = limit(kf, 30, 16000)
aout   = ain
if ityp == 1 then                      ; low-pass: what is above, goes away
 aout  moogladder ain*(1+kq*1.5), kf, kq*.9
 aout  = aout*1.35
elseif ityp == 2 then                  ; high-pass: what is below, goes away
 aout  zdf_2pole ain, kf, .6+kq*kq*14, 1
 aout  = aout/(1+kq*1.3)*1.2
elseif ityp == 3 then                  ; band-pass: only a slit stays open
 aout  zdf_2pole ain, kf, .7+kq*kq*45, 3
 aout  = aout*sqrt(1+kq*kq*45)*limit(sqrt(3000/kf), .7, 3.2)
elseif ityp == 4 then                  ; notch: a hole
 kbw   = kf*(1.9-1.5*kq)
 aout  butterbr ain, kf, kbw
 aout  butterbr aout, kf, kbw
elseif ityp == 5 then                  ; comb: an echo so short that it becomes a tone
 kfc   limit kf, 41, 3000
 aout  vcomb ain*(.5-.36*sqrt(kq)), .03+2.6*kq*kq*kq, a(1/kfc), .03
 aout  = aout/(1+2.5*kq)
elseif ityp == 6 then                  ; bells: five resonances that do not belong to one tone
 kfb   limit kf, 40, 1500
 kqb   = 12+240*kq*kq
 kgb   = 1/(kqb*.9+20)
 ab1   mode ain, kfb, kqb
 ab2   mode ain, kfb*2.76, kqb
 ab3   mode ain, kfb*4.07, kqb
 ab4   mode ain, kfb*5.4, kqb
 ab5   mode ain, kfb*8.93, kqb
 aout  = ab1*kfb+ab2*kfb*1.6+ab3*kfb*1.8+ab4*kfb*2+ab5*kfb*2.4
 aout  = aout*kgb*.0013*sqrt(kqb)
elseif ityp == 7 then                  ; a mouth: from u over o, a and e to i
 kv    = limit(log(kf/60)/log(150), 0, .9999)*4
 kn    = int(kv)
 ku    = kv-kn
 i1[]  fillarray 320, 480, 760, 500, 290
 i2[]  fillarray 780, 860, 1250, 1900, 2350
 i3[]  fillarray 2300, 2500, 2650, 2600, 3100
 k1    = i1[kn]+(i1[min(kn+1, 4)]-i1[kn])*ku
 k2    = i2[kn]+(i2[min(kn+1, 4)]-i2[kn])*ku
 k3    = i3[kn]+(i3[min(kn+1, 4)]-i3[kn])*ku
 kb    = 260-215*kq
 av1   butterbp ain, k1, kb
 av2   butterbp ain, k2, kb*1.25
 av3   butterbp ain, k3, kb*1.7
 av1   butterbp av1, k1, kb
 av2   butterbp av2, k2, kb*1.25
 av3   butterbp av3, k3, kb*1.7
 aout  = (av1+av2*.8+av3*.45)*sqrt(9000/kb)*1.1
elseif ityp == 8 then                  ; phaser: holes that wander
 aph   phaser1 ain, kf, 12, .2+kq*.68
 aout  = (ain+aph*(1-kq*.35))*.62
elseif ityp == 9 then                  ; acid: a ladder of diodes, as in the small silver boxes
 aout  diode_ladder ain*(1.5+kq*2), kf, kq*15.5, 1, 1.6
 aout  = aout*(1.1+kq*1.9)
elseif ityp == 10 then                 ; a chord: four strings that answer the noise
 kfk   limit kf, 40, 1800
 ac1   vcomb ain*.2, .1+2.4*kq*kq, a(1/kfk), .03
 ac2   vcomb ain*.2, .1+2.4*kq*kq, a(.8/kfk), .03
 ac3   vcomb ain*.2, .1+2.4*kq*kq, a(.66667/kfk), .03
 ac4   vcomb ain*.2, .1+2.4*kq*kq, a(.44444/kfk), .03
 aout  = (ac1+ac2+ac3+ac4)*(1.05-.75*kq)
 aout  butterhp aout, 50
endif
       xout aout
endop

gaHL   init 0                          ; what goes to the small hall, and to the cathedral
gaHR   init 0
gaCL   init 0
gaCR   init 0
opcode Send, 0, aakk                   ; kg: how much, ksize: from the hall (0) to the cathedral (1)
aL, aR, kg, ksize xin
ag     interp kg*sqrt(1-ksize)
ac     interp kg*sqrt(ksize)
gaHL   = gaHL+aL*ag
gaHR   = gaHR+aR*ag
gaCL   = gaCL+aL*ac
gaCR   = gaCR+aR*ac
endop

opcode Treat, aa, aaikkk               ; gate, stutter, grains, envelope, distortion, clipping. kh: the height of the line, 0 to 1. ka: the knob
aL, aR, ityp, kh, ka, kf xin
if ityp <= 10 then
 aL    Filter aL, ityp, kf, ka
 aR    Filter aR, ityp, kf, ka
elseif ityp == 11 then                 ; gate: open, shut, open, shut. Higher is faster
 kph   phasor 1.5*2^(kh*4.6)
 kon   = (kph < .8-.74*ka ? 1 : 0)
 kon   port kon, .0012
 aL    = aL*interp(kon)
 aR    = aR*interp(kon)
elseif ityp == 12 then                 ; stutter: take a small piece, and say it again and again. Higher is shorter
 kc    init 0
 klen  init .1
 kn    init 3
 if kc == 0 then
  klen = int(.34*2^(-5*kh)*kr)/kr
  klen = (klen < 6/kr ? 6/kr : klen)
  kn   = 2+int(ka*7.9)
 endif
 kt    = kc/kr
 krep  = int(kt/klen+.0001)
 kin   = kt-krep*klen
 kwin  limit min(kin, klen-kin-1/kr)*700, 0, 1
 ax    delayr 3.2
 aL1   deltapi limit(krep*klen, 1/kr, 3.1)
       delayw aL
 ax    delayr 3.2
 aR1   deltapi limit(krep*klen, 1/kr, 3.1)
       delayw aR
 aL    = (krep == 0 ? aL : aL1)*interp(kwin)
 aR    = (krep == 0 ? aR : aR1)*interp(kwin)
 kc    = (kc+1 >= kn*klen*kr-.5 ? 0 : kc+1)
elseif ityp == 13 then                 ; granulate: four hands throw small pieces to the left and to the right. Higher is finer
 ax    delayr .6
 krt1  = 1.00*3*2^(kh*5)
 aph1  phasor krt1
 kph1  downsamp aph1
 kold1 init 1
 kdl1  init .1
 kg1   init 1
 if kph1 < kold1 then
  kdl1 = random:k(.004, .5)
  kg1  = (random:k(0, 1) < ka*.75 ? 0 : random:k(.5, 1.3))
 endif
 kold1 = kph1
 aw1   = sin(limit(aph1*(1+ka*3), 0, 1)*3.14159265)
 ag1   deltapi kdl1
 ag1   = ag1*aw1*aw1*kg1
 krt2  = 1.13*3*2^(kh*5)
 aph2  phasor krt2
 kph2  downsamp aph2
 kold2 init 1
 kdl2  init .1
 kg2   init 1
 if kph2 < kold2 then
  kdl2 = random:k(.004, .5)
  kg2  = (random:k(0, 1) < ka*.75 ? 0 : random:k(.5, 1.3))
 endif
 kold2 = kph2
 aw2   = sin(limit(aph2*(1+ka*3), 0, 1)*3.14159265)
 ag2   deltapi kdl2
 ag2   = ag2*aw2*aw2*kg2
 krt3  = .89*3*2^(kh*5)
 aph3  phasor krt3
 kph3  downsamp aph3
 kold3 init 1
 kdl3  init .1
 kg3   init 1
 if kph3 < kold3 then
  kdl3 = random:k(.004, .5)
  kg3  = (random:k(0, 1) < ka*.75 ? 0 : random:k(.5, 1.3))
 endif
 kold3 = kph3
 aw3   = sin(limit(aph3*(1+ka*3), 0, 1)*3.14159265)
 ag3   deltapi kdl3
 ag3   = ag3*aw3*aw3*kg3
 krt4  = 1.27*3*2^(kh*5)
 aph4  phasor krt4
 kph4  downsamp aph4
 kold4 init 1
 kdl4  init .1
 kg4   init 1
 if kph4 < kold4 then
  kdl4 = random:k(.004, .5)
  kg4  = (random:k(0, 1) < ka*.75 ? 0 : random:k(.5, 1.3))
 endif
 kold4 = kph4
 aw4   = sin(limit(aph4*(1+ka*3), 0, 1)*3.14159265)
 ag4   deltapi kdl4
 ag4   = ag4*aw4*aw4*kg4
       delayw (aL+aR)*.9
 aL    = (ag1+ag2*.35+ag3*.7)*(1.1+2*ka)
 aR    = (ag4+ag2*.9+ag3*.45)*(1.1+2*ka)
elseif ityp == 14 then                 ; envelope: the line is the loudness
 kg    = kh*kh*1.5
 kg    = kg*ka*1.6+(1-ka)
 aL    = aL*interp(port(kg, .004))
 aR    = aR*interp(port(kg, .004))
elseif ityp == 15 then                 ; distort: the knob goes from warm to folded
 kd    = 1.5*2^(kh*6)
 kg    = .24/(1+.35*kh)
 aL    = (tanh(aL*kd)*(1-ka)+sin(aL*kd)*ka)*kg
 aR    = (tanh(aR*kd)*(1-ka)+sin(aR*kd)*ka)*kg
elseif ityp == 16 then                 ; clip: everything above the limit is cut off. Higher is harder
 kl    = .5*2^(-7*kh)
 kg    = .24/(kl+.06)
 aL    = limit(aL, -kl, kl)*kg
 aR    = limit(aR, -kl*(1-.9*ka), kl)*kg
 aL    = limit(aL, -kl*kg*(1-.9*ka), 1)
 aL    dcblock2 aL
 aR    dcblock2 aR
elseif ityp == 17 then                 ; reverb: the line is how much of it. The sound itself steps back a little
       Send aL, aR, kh*kh*1.3, ka
 aL    = aL*interp(1-.75*kh*kh)
 aR    = aR*interp(1-.75*kh*kh)
elseif ityp == 18 then                 ; echo: it goes from ear to ear. Higher is shorter
 kdt   = limit(.9*2^(-5*kh), .012, .9)
 kdt   port kdt, .05
 afL   init 0
 afR   init 0
 ax    delayr 1
 aeL   deltapi interp(kdt)
       delayw aL+afR*.99
 ax    delayr 1
 aeR   deltapi interp(kdt)
       delayw aR*.3+afL*.99
 afL   tone aeL*(.15+.75*ka), 7000
 afR   tone aeR*(.15+.75*ka), 7000
 aL    = aL+aeL*.75
 aR    = aR+aeR*.75
elseif ityp == 19 then                 ; left and right: below is left, above is right
 am    = (aL+aR)*.5
 as    = (aL-aR)*.5*(1-ka)
 klr   = port(limit(kh*1.25-.12, 0, 1), .008)
 aL    = (am*interp(cos(klr*1.5708))+as)*1.3
 aR    = (am*interp(sin(klr*1.5708))-as)*1.3
elseif ityp == 20 then                 ; near and far: above is far away. Softer, darker, and more of the room than of the sound
 kfar  = port(kh, .02)*(.3+.7*ka)
 aL    butterlp aL, 17000*2^(-4.6*kfar)
 aR    butterlp aR, 17000*2^(-4.6*kfar)
       Send aL, aR, .1+kfar*.55, .35+.5*kfar
 kg    = 2^(-5.5*kfar)
 am    = (aL+aR)*.5
 aL    = (aL+(am-aL)*interp(kfar*.8))*interp(kg)
 aR    = (aR+(am-aR)*interp(kfar*.8))*interp(kg)
elseif ityp == 21 then                 ; around you: the line is how fast it circles. Behind you it is darker. ka: how wide the circle is
 kph   phasor .04*2^(kh*7.5)
 kx    = sin(kph*6.2831853)
 ky    = cos(kph*6.2831853)
 am    = (aL+aR)*.6
 ax    delayr .05
 aqL   deltapi interp(.02+.0035*ka*(1+kx)*.5+.004*ka*(1-ky))
 aqR   deltapi interp(.02+.0035*ka*(1-kx)*.5+.004*ka*(1-ky))
       delayw am
 kdk   = 15000*2^((ky-1)*1.1*ka)
 aqL   butterlp aqL, kdk*2^(-(1+kx)*.55*ka)
 aqR   butterlp aqR, kdk*2^(-(1-kx)*.55*ka)
 aL    = aqL*interp(cos((1+kx*ka)*.7854)*(1+ky*.25*ka))*1.35
 aR    = aqR*interp(sin((1+kx*ka)*.7854)*(1+ky*.25*ka))*1.35
endif
       xout aL, aR
endop

opcode Chain, aa, aai[]ikp               ; up to four treatments, one after the other. Each one has twelve p-fields, and they come as one list
aL, aR, iP[], ip, kx, i1 xin
ityp   = iP[ip]
if ityp > 0 then
 il[]  fillarray iP[ip+4], iP[ip+5], iP[ip+6], iP[ip+7], iP[ip+8], iP[ip+9], iP[ip+10], iP[ip+11]
 kn    = int(kx)
 ko    = octcps(il[kn])
 ko    = ko+(octcps(il[min(kn+1, 7)])-ko)*(kx-kn)
 kw    lfo 1.1, iP[ip+3]                ; it wobbles
 ks    randh 2, iP[ip+3], .001+rnd(.998), 1 ; or it jumps
 im    = iP[ip+2]
 ko    = limit(ko+(im == 1 ? kw : (im == 2 ? ks : 0)), 5.3, 14)
 aL, aR Treat aL, aR, ityp, limit((ko-octcps(40))/8.644, 0, 1), k(iP[ip+1]), cpsoct(ko)
endif
if i1 < 4 then
 aL, aR Chain aL, aR, iP, ip+12, kx, i1+1
endif
       xout aL, aR
endop

instr 1
ilog[] fillarray octcps(p11), octcps(p12), octcps(p13), octcps(p14), octcps(p15), octcps(p16), octcps(p17), octcps(p18)
kx     = limit(timeinsts()/p3, 0, .9999)*7
kn     = int(kx)                       ; between which two points of the line are we?
ka     = ilog[kn]
kb     = ilog[min(kn+1, 7)]
kf     = cpsoct(ka+(kb-ka)*(kx-kn))
icol   = p7
iwid   = p8
kbw    = kf*(.006*(330^iwid))          ; width 0: a thin whistle. Width 1: two octaves
kbw    limit kbw, 6, 16000
aN     Noise icol, kf
aM     Noise icol, kf
if iwid < .985 then                    ; at the very right, there is no filter at all
 aN    butterbp aN, kf, kbw
 aN    butterbp aN, kf, kbw
 aM    butterbp aM, kf, kbw
 aM    butterbp aM, kf, kbw
 if icol == 4 then                     ; how much is left behind the filter? So it is made louder again
  kg   = 190*(300/(kbw+60))^.72
 elseif icol == 1 then
  kg   = sqrt(15000/kbw)*sqrt(kf/1800)*2.1
 elseif icol == 2 then
  kg   = sqrt(9000/kbw)*limit(kf/420, .3, 30)*1.15
 elseif icol == 3 then
  kg   = sqrt(12000/kbw)*limit(sqrt(3000/kf), .3, 9)*3.2
 elseif icol == 10 then
  kg   = sqrt(18000/kbw)*limit(8000/kf, .7, 14)
 elseif icol == 9 then
  kg   = sqrt(5000/kbw)
 elseif icol == 5 then
  kg   = sqrt((250+kf*2)*.42/kbw)
 else
  kg   = sqrt(18000/kbw)
 endif
 aN    = aN*kg
 aM    = aM*kg
endif
kloud  = limit((700/kf)^.28, .6, 1.7)  ; the ear hears low tones less
if p9 == 1 then                        ; a stroke
 aenv  expsegr 1, p3, .0015, .05, .001
 aatt  linseg 0, .002, 1, 1, 1
 aenv  = aenv*aatt
elseif p9 == 2 then                    ; it grows, and is cut off
 aenv  linseg 0, p3-.012, 1, .01, 0
 aenv  = aenv*aenv
elseif p9 == 3 then                    ; it stays
 iat   = min(.08, p3*.2)
 aenv  linsegr 0, iat, 1, max(.01, p3-iat*2), 1, iat, 0, .05, 0
else                                   ; it comes and goes
 aenv  linsegr 0, p3*.45, 1, p3*.55, 0, .05, 0
 aenv  = aenv*aenv*(3-2*aenv)
endif
if p10 > 0 then                        ; it trembles
 atr   lfo .5, p10
 atr   = (.5+atr)
 aenv  = aenv*(.08+.92*atr*atr)
endif
kpan   line p5, p3, p6
aN     = tanh(aN*.55)*aenv*p4*kloud*.62
aM     = tanh(aM*.55)*aenv*p4*kloud*.62
ispr   = .12+.3*iwid
aL, aR pan2 aN, limit(kpan-ispr, 0, 1)
aU, aV pan2 aM, limit(kpan+ispr, 0, 1)
aL     = aL+aU
aR     = aR+aV
iP[]   init 48
ii     = 0
while ii < 48 do                       ; the treatments, if there are any: p19 and what follows
 iP[ii] = p(19+ii)
 ii    = ii+1
od
if iP[0] > 0 then
 itail = (iP[0] == 18 || iP[12] == 18 || iP[24] == 18 || iP[36] == 18 ? 4 : .6)
 xtratim itail                         ; so that the last echo and the last bell are heard to their end
 aL, aR Chain aL, aR, iP, 0, kx
 aout  linsegr 1, itail-.05, 0
 aL    = tanh(aL)*aout
 aR    = tanh(aR)*aout
endif
aU     = aL
aV     = aR
aL, aR pan2 aU, 0
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 aV, 1
gaL    = gaL+aL
gaR    = gaR+aR
endin

; ---- the Filtered Noise Étude (2021) by Richard Boulanger, after an instrument from Deepest Red by John ffitch. His instrument, and his reverb
gaRL   init 0
gaRR   init 0
instr 2
iDur   = p3
iAmp   = ampdbfs(p4)
iRvb   = p11
iAtk   = p12
iRel   = p13
kFrq   line p5, iDur, p6
kBand  line p7, iDur, p8
kPan   line p9, iDur, p10
kFade  line 1, iDur, ampdbfs(p14)
kEnv   adsr iAtk, .1, 1, iRel
aNoise rand iAmp, .001+rnd(.998), 1
aFilt  butbp aNoise, kFrq, kBand
aSig   = aFilt*kEnv*kFade*3
aU, aV pan2 aSig, kPan
aL, aR pan2 aSig, kPan
gaL    = gaL+aL
gaR    = gaR+aR
gaRL   = gaRL+aU*iRvb
gaRR   = gaRR+aV*iRvb
endin

instr 3                                ; the same line of the étude, with treatments
iDur   = p3
iAmp   = ampdbfs(p4)
iRvb   = p11
iAtk   = p12
iRel   = p13
kFrq   line p5, iDur, p6
kBand  line p7, iDur, p8
kPan   line p9, iDur, p10
kFade  line 1, iDur, ampdbfs(p14)
kEnv   adsr iAtk, .1, 1, iRel
aNoise rand iAmp, .001+rnd(.998), 1
aFilt  butbp aNoise, kFrq, kBand
aSig   = aFilt*kEnv*kFade*3
aL, aR pan2 aSig, kPan
iP[]   init 48
ii     = 0
while ii < 48 do                       ; the treatments, if there are any: p15 and what follows
 iP[ii] = p(15+ii)
 ii    = ii+1
od
kx     = limit(timeinsts()/p3, 0, .9999)*7
itail  = (iP[0] == 18 || iP[12] == 18 || iP[24] == 18 || iP[36] == 18 ? 4 : .6)
xtratim itail
aL, aR Chain aL, aR, iP, 0, kx
aout   linsegr 1, itail-.05, 0
aL     = tanh(aL)*aout
aR     = tanh(aR)*aout
aU     = aL
aV     = aR
aL, aR pan2 aU, 0
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 aV, 1
gaL    = gaL+aL
gaR    = gaR+aR
gaRL   = gaRL+aU*iRvb
gaRR   = gaRR+aV*iRvb
endin

instr 88                               ; the hall and the cathedral, for the treatments Reverb, and Near and far
       denorm gaHL, gaHR, gaCL, gaCR
awL, awR reverbsc gaHL, gaHR, .74, 7500
avL, avR reverbsc gaCL, gaCR, .935, 5200
aZ     = awL*1.1+avL*.8
aL, aR pan2 aZ, 0
gaL    = gaL+aL
gaR    = gaR+aR
aZ     = awR*1.1+avR*.8
aL, aR pan2 aZ, 1
gaL    = gaL+aL
gaR    = gaR+aR
       clear gaHL, gaHR, gaCL, gaCR
endin

instr 89
       denorm gaRL, gaRR
awL, awR reverbsc gaRL, gaRR, .95, sr/2
aL, aR pan2 awL, 0
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 awR, 1
gaL    = gaL+aL
gaR    = gaR+aR
       clear gaRL, gaRR
endin`;
/* only for the hand: noise that follows the finger */
export const LIVE=`instr 5
kf     chnget "hf"
kw     chnget "hw"
kon    chnget "hon"
kf     portk kf, .05
kw     portk kw, .05
kon    portk kon, .04
kbw    = limit(kf*.006*(330^kw), 6, 16000)
aN     Noise p4, kf
aM     Noise p4, kf
aN     butterbp aN, kf, kbw
aN     butterbp aN, kf, kbw
aM     butterbp aM, kf, kbw
aM     butterbp aM, kf, kbw
kg     = sqrt(18000/kbw)*(p4 == 4 ? 3 : (p4 == 1 ? sqrt(kf/1800)*1.3 : (p4 == 2 ? limit(kf/420, .12, 12)*.6 : 1)))
kg     = kg*kon*limit((700/kf)^.28, .6, 1.7)*.3*linsegr:k(1, .2, 0)
aL     = tanh(aN*kg)
aR     = tanh(aM*kg)
if p5 > 0 then
 aL, aR Treat aL*1.6, aR*1.6, p5, limit(log(kf/80)/log(100), 0, 1), chnget:k("hq"), kf
 aL    = tanh(aL)*.8
 aR    = tanh(aR)*.8
endif
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
