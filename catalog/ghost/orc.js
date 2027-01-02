/* The Ghost Box: it has no sound of its own. Dr.B & Dr.C, January 2027 */
export const LN=[['Where','left','right','#ffd21f',.5],['How much of it','nothing','all','#7fe0b0',0],['Shifted','down','up','#ff8a70',.5],['Ring','pure','metal','#c8a6ff',0],['Trembling','still','fast','#7cc0ff',0],['Shadow','dry','it comes back','#ffb36b',0]];
export const WHO={clar:['A clarinet',0],cello:['A cello',1],hum:['Somebody hums',2],pic:['A piccolo',3]},NUMS=[1,2,3];
export const ORC=`giGhost ftgen 301, 0, -390, -2, 0       ; the ghost score: six curves with 65 numbers. Nobody hears it
gaIn    init 0                         ; what the player plays
gkNow   init 0

opcode Player, a, ikk                  ; clarinet, cello, a voice, piccolo
iw, kcps, kam xin
an      pinker
if iw == 0 then
  a1    vco2 .5, kcps, 10
  ax    = butterlp(a1, limit(kcps*(1.6+7*kam), 150, 9000))*1.1+butterbp(an, kcps*3, kcps)*.06
elseif iw == 1 then
  a1    vco2 .42, kcps
  a1    = a1+butterbp(an, limit(kcps*3, 300, 7000), 1500)*.1
  ax    = butterbp(a1, 240, 150)*1.3+butterbp(a1, 620, 350)*1.2+butterbp(a1, 2400, 1500)*(.2+.9*kam)+a1*.25
elseif iw == 2 then
  a1    buzz .9, kcps, limit(int(6000/(kcps+1)), 2, 60), -1
  ax    = butterbp(a1, 340+260*kam, 110)*2.6+butterbp(a1, 900+300*kam, 150)*1.3+butterbp(a1, 2600, 260)*.4
else
  ax    = poscil:a(.55, kcps*2)+poscil:a(.12*kam, kcps*4)+butterbp(an, kcps*2, kcps)*(.2+.2*kam)
endif
ig[]    fillarray .55, 1.5, 2.6, .8     ; nobody is louder than the others
        xout ax*ig[iw]
endop

instr 1                                ; a note of the player. p4: tone, p5: loudness, p6: who, p7: how it grows (0 to 1), p8: from which tone it slides
kline   = linseg:k(p8, .09, p4, p3, p4)
kvib    = .18*poscil:k(1, 5.1)*linseg:k(0, .35, 0, .6, 1)
kam     = p5*(p7 > .5 ? .25+.75*sin(3.14159*.8*line:k(0, p3, 1)) : linseg:k(1, p3*.5, .6, p3*.5, .35))
asig    Player p6, cpsmidinn(kline+kvib), kam
gaIn    = gaIn+asig*a(kam)*linseg:a(0, min(.04, p3*.3), 1, max(.01, p3-min(.04, p3*.3)-min(.12, p3*.4)), 1, min(.12, p3*.4), 0)
endin

instr 2                                ; your own recording is the player. p4: how long it is, p5: where we begin
apos    line p5, p3, p5+p3
gaIn    = gaIn+table3:a(apos*sr, 401)*.8
endin

instr 3                                ; the ghost reads its score. p4: where we begin, p5: how long it is, p6: 1 = nobody reads, everything stays as it is
gkNow   = limit((p4+timeinsts:k())/p5, 0, 1)*63.99
endin
`;
/* the box itself: always on */
export const BOX=`instr 80                               ; the box. Without a player, it is silent
kwhr    portk tablei:k(gkNow, 301), .03, .5
kamt    portk tablei:k(gkNow+65, 301), .02
kshf    portk tablei:k(gkNow+130, 301), .03, .5
krng    portk tablei:k(gkNow+195, 301), .03
ktre    portk tablei:k(gkNow+260, 301), .03
kshd    portk tablei:k(gkNow+325, 301), .03
ain     = gaIn
gaIn    = 0
; 1. it listens: how loud does somebody play?
krms    rms ain, 12
kenv    portk limit(krms*5, 0, 1), .02
kear    = 1-gkEar+gkEar*kenv*1.5             ; the louder you play, the more it does
; 2. all frequencies go up or down by the same number of Hertz
khz     = (kshf-.5)*2
khz     = (khz < 0 ? -1 : 1)*abs(khz)^2.2*gkFar*kear
are, aim hilbert ain
ac      poscil 1, khz, -1, .25
as      poscil 1, khz
ash     = are*ac-aim*as
; 3. ring: multiplied with a tone that follows the loudness
arg     = ash*poscil:a(1, 60+740*krng*(.5+.5*kenv))*1.5
ash     = ash*(1-krng*.85)+arg*krng
; 4. the amplifier trembles
ktm     = 1-limit(ktre*1.4, 0, 1)*(.5+.5*poscil:k(1, 1.2+15*ktre*kear))
ash     = ash*a(portk(ktm, .004))
; 5. the shadow: it comes back, and each time it is shifted once more
afb     init 0
adl     vdelay3 ash*kshd+afb*.72*kshd, a(portk(260+380*(1-kshd), .2)), 1500
adl     butterlp adl, 4200
are2, aim2 hilbert adl
afb     = are2*poscil:a(1, khz*.25, -1, .25)-aim2*poscil:a(1, khz*.25)
awet    = (ash+adl*.9)*kamt
; 6. where: the player stands still, and the ghost walks
kazim   = (kwhr-.5)*170
kelev   = 0
kwet    = .25
aL, aR  pan2 awet, kwhr
gaL     = gaL+aL+ain*.5*gkSelf
gaR     = gaR+aR+ain*.5*gkSelf
gkSeen  = kenv
        chnset kenv, "seen"
endin
`;
export const INIT=s=>`gkSelf init ${s.self}\ngkEar  init ${s.ear}\ngkFar  init ${s.far}\ngkSeen init 0\n`;
export const LIVE=`instr 5                                ; you are the player: one key, one tone
kon     chnget "pon"
kn      chnget "pnote"
kv      chnget "pvel"
kw      chnget "pwho"
kg      portk kon, (kon > .5 ? .025 : .09)
kl      portk kn, .03
if kg > .003 && kl > 20 then
  kv2   portk kv, .05
  kcps  = cpsmidinn(kl+.15*poscil:k(1, 5.2))
  a0    Player 0, kcps, kv2
  a1    Player 1, kcps, kv2
  a2    Player 2, kcps, kv2
  a3    Player 3, kcps, kv2
  asig  = (kw < .5 ? a0 : (kw < 1.5 ? a1 : (kw < 2.5 ? a2 : a3)))
  gaIn  = gaIn+asig*a(kg*kv2)
endif
endin
`;
