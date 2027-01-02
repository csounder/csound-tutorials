/* Inside One Tone: nine colors, five curves, and a tape. Dr.B & Dr.C, January 2027 */
export const COL={horn:['Horn','#e8a33d'],flute:['Low flute','#7cc0ff'],cello:['Cello','#c8643c'],clar:['Bass clarinet','#7fe0b0'],voice:['A voice that hums','#ff9db5'],trom:['Trombone with a mute','#ffd21f'],plate:['A bowed plate of metal','#c8a6ff'],viola:['Viola','#ffb36b'],ond:['The old keyboard','#9fe0ff']};
export const C=Object.keys(COL),NUMS=[1,3];
export const LIVE=`opcode Color, a, ikkk                ; one tone, and nine who can play it
ik, kcps, kbr, kam xin
an     pinker
if ik == 0 then                      ; horn
  a1   vco2 .5, kcps
  ax   butterlp a1, limit(kcps*(1.2+6*kbr*kam), 120, 9000)
  ax   = ax*.95
elseif ik == 1 then                  ; low flute
  ax   = poscil:a(.5, kcps)+poscil:a(.16+.2*kbr, kcps*2)+poscil:a(.12*kbr, kcps*3)+butterbp(an, kcps*2, kcps*.7+80)*(.28+.3*kbr)
elseif ik == 2 || ik == 7 then       ; cello and viola
  a1   vco2 .42, kcps
  a1   = a1+butterbp(an, limit(kcps*3, 300, 7000), 1500)*.1
  ax   = butterbp(a1, 320+ik*40, 260)*.9+butterbp(a1, 760+ik*60, 500)*.8+butterbp(a1, 2500, 1500)*(.25+1.3*kbr)+a1*.22
elseif ik == 3 then                  ; bass clarinet
  a1   vco2 .5, kcps, 10
  ax   butterlp a1, limit(kcps*(2.5+9*kbr*kam), 200, 9000)
elseif ik == 4 then                  ; a voice, from oo to ah
  a1   buzz .9, kcps, limit(int(6000/(kcps+1)), 2, 60), -1
  ax   = butterbp(a1, 320+420*kbr, 110)*1.5+butterbp(a1, 720+480*kbr, 140)*1.1+butterbp(a1, 2500, 260)*(.25+.7*kbr)+butterlp(an, 900)*.02
elseif ik == 5 then                  ; trombone, and the hand in the mute
  a1   vco2 .5, kcps
  ax   = butterbp(a1, limit(420+2100*kbr, 200, 6000), 420)*1.9+butterlp(a1, kcps*1.5)*.3
elseif ik == 6 then                  ; metal
  ax   = poscil:a(.34, kcps)+poscil:a(.15*kbr+.05, kcps*2.76)+poscil:a(.13*kbr, kcps*5.4)+poscil:a(.3, kcps*1.0031)+butterbp(an, limit(kcps*2.76, 200, 9000), 60)*.5*kbr
else                                 ; the old keyboard: a few tubes, and a filter
  a1   vco2 .3, kcps, 2, .28
  a2   vco2 .2, kcps*.5, 10
  ax   = butterlp(a1+a2, limit(500+5200*kbr, 300, 8000))+butterbp(a1, 1450, 240)*.6
endif
ig[]   fillarray 2.5, 1, 2.4, .95, 9, 4.6, 1, 3, .55   ; so that nobody is louder than the others
       xout ax*ig[ik]
endop

opcode Out, 0, aik                   ; where somebody sits
ain, ip, kpr xin
kazim  = (ip-.5)*170
kelev  = 0
kwet   = .35
aL, aR pan2 ain, ip
gaL    = gaL+aL
gaR    = gaR+aR
endop

; somebody who holds the one tone. p4: color, p5: octaves up or down, p6: seat, p7: where we begin, p8: a place from -1 to 1, p9: number
instr 1
iph    = frac(p9*.618034+.2)
kt     = limit((timeinsts:k()+p7)/giLen, 0, 1)*63.99
kwid   tablei kt, 301
kshk   tablei kt+65, 301
klig   tablei kt+130, 301
klou   tablei kt+195, 301
kgli   tablei kt+260, 301
kbow   = .5+.5*poscil:k(1, 1/(7+iph*6), -1, iph)        ; everybody breathes, and nobody at the same time
kp     = gkTone+12*p5+kwid*p8*.5+(kgli-.5)*2+.035*jspline:k(1, .2, .7)
kp     = kp+kshk^1.5*.42*poscil:k(1, 3.2+iph*1.6+2.4*kshk, -1, iph)
ktr    = 1-limit(kshk-.55, 0, 1)*1.6*(.5+.5*poscil:k(1, 8+iph*3))
kam    = (.05+.95*klou)*(.45+.55*kbow)*ktr
kcps   = cpsmidinn(kp)
asig   Color p4, kcps, limit(klig*(.7+.5*kbow), 0, 1), .35+.65*klou
iat    = (p7 > .1 ? .08 : 1.2+iph*2.5)
asig   = asig*a(portk(kam, .03, 0))*linseg:a(0, min(iat, p3*.3), 1, max(.01, p3-min(iat, p3*.3)-min(2.5, p3*.3)), 1, min(2.5, p3*.3), 0)*.13
       Out asig, p6, 0
endin

; what you have played on the tape. p4: color, p5: octaves, p6: seat, p7: where we begin, p8: its table, p9: how long the gesture is
instr 3
kt     = limit((timeinsts:k()+p7)/p9, 0, 1)*63.99
kben   tablei kt, p8
klou   tablei kt+65, p8
kp     = gkTone+12*p5+kben+klou^2*.3*poscil:k(1, 5.3)
kcps   = cpsmidinn(kp)
asig   Color p4, kcps, .15+.85*klou, klou
asig   = asig*a(portk(klou, .03, 0))*linseg:a(0, .06, 1, max(.01, p3-.36), 1, .3, 0)*.5
       Out asig, p6, 0
endin
`;
export const HAND=`instr 5                              ; your finger on the old keyboard
kon    portk gkPon, .05
kben   portk gkPb, .03
klou   portk gkPl, .04
if kon > .002 then
  kcps = cpsmidinn(gkTone+kben+klou^2*.3*poscil:k(1, 5.3))
  asig Color 8, kcps, .15+.85*klou, klou
  asig = asig*a(klou*kon)*.5
  gaL  = gaL+asig*.7
  gaR  = gaR+asig*.7
endif
endin
instr 6                              ; two horns, and the beats between them. p4: how many in a second
asig   = Color:a(0, cpsmidinn(gkTone), .35, .6)+Color:a(0, cpsmidinn(gkTone)+p4, .35, .6)
asig   = asig*linseg:a(0, .3, 1, p3-.8, 1, .5, 0)*.16
gaL    = gaL+asig
gaR    = gaR+asig
endin
`;
export const RC=`instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, .92, 5200
a1     = (gaL+awL*gkRoom*.9)*gkVol*1.3
a2     = (gaR+awR*gkRoom*.9)*gkVol*1.3
kpk    max_k abs(a1)+abs(a2), 1, 1
kg     init 1
kto    = (kpk > 1.3 ? 1.3/kpk : 1)
kg     = (kto < kg ? kg+(kto-kg)*.35 : kg+(kto-kg)*.004)
       outs tanh(delay(a1, .005)*a(kg)), tanh(delay(a2, .005)*a(kg))
gaL    = 0
gaR    = 0
endin`;
export const HEADX=(tone,len)=>`gkTone init ${tone}\ngiLen  = ${len}\ngiCur  ftgen 301, 0, -325, -2, 0   ; five curves: how wide, how it shakes, how bright, how loud, where the tone goes\n\n`;
