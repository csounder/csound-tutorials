/* The Singing Stones: waves on a beach without sand, and the stones that roll in them. After Jasper Beach in Maine. Own sound, own code. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one number in the table of the tones changes. p4 place, p5 value
 tablew p5, p4, 91
endin

instr 40                             ; a wave. p4 how strong, p5 from which side, p6 how long it has been here already, p7 its whole length
it     = p7
kt     = (p6+timeinsts:k())/it
; ---- it rises, breaks, and runs back
if kt < .2 then
 kup   = .4*kt/.2
elseif kt < .28 then
 kup   = .4+.6*(kt-.2)/.08
elseif kt < .4 then
 kup   = 1-.5*(kt-.28)/.12
else
 kup   = .5*(limit((1-kt)/.6, 0, 1))^1.6
endif
; ---- the stones: a few are pushed up, most of them roll when the water runs back
if kt < .24 then
 kst   = 0
elseif kt < .34 then
 kst   = .45*(kt-.24)/.1
elseif kt < .5 then
 kst   = .45+.55*(kt-.34)/.16
else
 kst   = (limit((1-kt)/.5, 0, 1))^1.5
endif
kbr    = (300+3200*kup)/(1+(gkSlow-1)*.35)
anz    pinker
anz    buthp anz*2.2, 200/(1+(gkSlow-1)*.35)
alo    butterlp anz, port(kbr, .02, 300)
ahi    buthp anz, 2600
aedge  linsegr 0, .01, 1, .15, 0
asea   = (alo*1.3+ahi*.2*a(kst))*interp(kup)*p4*(1.25-.45*p4)*a(gkWater)/sqrt(i(gkSlow))*aedge
aL, aR pan2 asea, .5+.4*(p5-.5)
aR2    vdelay3 aR, a(9+4*jspline(1, .1, .3)), 30
gaL    = gaL+aL
gaR    = gaR+aR2
; ---- each of these ticks is a stone that touches another one
kpr    = kst*kst*(8+150*gkMany^2)*p4/gkSlow/kr
kdice  random 0, 1
schedkwhen (kdice < kpr ? 1 : 0), 0, 48, 41, 0, 1, p4, -1
endin

instr 41                             ; two stones touch each other. p4 how hard, p5 how big (0 to 1), or -1: nobody knows
ibig   = (p5 < 0 ? limit(rnd(1)^(2.6-2.1*i(gkSize)), 0, 1)*(.35+.65*i(gkSize)) : p5)
iwild  = 5400*(.13^ibig)*(.94+rnd(.12)) ; a big stone has a low voice
isong  = (rnd(1) < i(gkSing) ? 1 : 0)
ikey   = 69+12*log(iwild/440)/log(2)
ikey   = (ikey > 96 ? ikey-12 : ikey)
inear  table int(ikey+.5), 91
if0    = (isong > 0 ? cpsmidinn(inear) : iwild)/(1+(i(gkSlow)-1)*.5)
iring  = i(gkRing)
iq     = (isong > 0 ? 260+900*iring : 25+(30+240*iring)*(.6+rnd(.8)))
idur   = limit(iq/if0*2.2, .08, 6)
p3     = idur+.05
ihard  = (p5 < 0 ? .12+.88*rnd(1)^3 : 1)
iamp   = p4*ihard*(.55+.45*ibig)/sqrt(i(gkSlow))*(isong > 0 ? .55 : 1)
apu    mpulse 1, 0
ack    tone apu, 9000
a1     mode ack, if0, iq
a2     mode ack, if0*(isong > 0 ? 2.76 : 1.52+rnd(.1)), iq*.7
a3     mode ack, min(if0*(isong > 0 ? 5.4 : 2.31+rnd(.16)), 15000), iq*.5
asig   = a1+a2*(isong > 0 ? .25 : .6)+a3*(isong > 0 ? .1 : .35)
asig   dcblock asig*iamp*2.3*i(gkStone)
asig   linen asig, 0, p3, .04
aL, aR pan2 asig, .08+rnd(.84)
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
export const SCALE={five:['five tones',[0,2,4,7,9]],moll:['five tones, darker',[0,3,5,7,10]],japan:['five tones with half steps',[0,1,5,7,8]],dorian:['dorian',[0,2,3,5,7,9,10]],whole:['whole tones',[0,2,4,6,8,10]],chord:['one chord',[0,4,7,11,2]],fifths:['only fifths',[0,7]]};
export const snap=(sc,root)=>{const l=SCALE[sc][1];return Array.from({length:128},(_,k)=>{for(let d=0;d<7;d++)for(const q of[k-d,k+d])if(l.includes((((q-root)%12)+12)%12))return Math.min(127,Math.max(0,q));return k})};
