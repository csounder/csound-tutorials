/* A Part for the Listener: the instruments. Dr.B & Dr.C, January 2027 */
const OUT=`kg     = gkG[p6]                       ; how near is your attention?
asig   tone asig, 500+15000*limit(kg, 0, 1)
aL, aR pan2 asig*interp(kg), gkP[p6]
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*(.12+.1*kg)
endin`;
export const ORC=`opcode Octaves, a, ii                ; one tone, and then the same one an octave higher, and so on
ifr, iok xin
idis   = log2(ifr/523.25)            ; how far from the middle?
asig   oscili exp(-idis*idis/2.2), ifr   ; the hill of loudness always stays there
if iok < 7 then
 arest Octaves ifr*2, iok+1
 asig  = asig+arest
endif
       xout asig
endop

instr 1                              ; plucked. p4 tone, p5 loud, p6 voice
asig   pluck p5*.9, cpsmidinn(p4), cpsmidinn(p4), 0, 1
asig   tone asig, 900+5200*p5
asig   = asig*linseg:a(1, p3-.06, 1, .05, 0)
${OUT}

instr 2                              ; a bell that does not insist
kf     = cpsmidinn(p4)
amod   poscil expseg:k(1.6, p3, .05)*kf, kf*2.003
asig   poscil expseg:a(p5*.42, p3, .0004), kf+amod
asi2   poscil expseg:a(p5*.16, p3*.6, .0004, p3, .0004), kf*3.01
asig   = (asig+asi2)*linseg:a(0, .004, 1, p3-.03, 1, .02, 0)
${OUT}

instr 3                              ; the bass: it says where home is
asig   poscil p5*.5, cpsmidinn(p4)
asi2   poscil p5*.22, cpsmidinn(p4)*2
asi3   poscil p5*.09, cpsmidinn(p4)*3
asig   = (asig+asi2+asi3)*linseg:a(0, .02, 1, p3*.5, .6, p3*.5-.03, 0, .01, 0)
${OUT}

instr 4                              ; warm, and behind everything
asig   vco2 p5*.12, cpsmidinn(p4)*1.0025
asi2   vco2 p5*.12, cpsmidinn(p4)*.9975
asig   butterlp asig+asi2, 500+380*sin(3.14*line:k(0, p3, 1))
asig   = asig*linseg:a(0, p3*.35, 1, p3*.3, 1, p3*.35-.01, 0, .01, 0)
${OUT}

instr 5                              ; air, with a little tone in it
anoi   rand p5*.5, 2
asig   reson anoi, cpsmidinn(p4), 18+cpsmidinn(p4)*.006, 2
asig   = asig*linseg:a(0, p3*.4, 1, p3*.6-.01, 0, .01, 0)
${OUT}

instr 6                              ; the drum: it says where the beat is
kf     expseg 130, .05, 62, p3, 50
asig   poscil expseg:a(p5*.75, p3, .001), kf
anoi   rand p5*.2
asig   = asig+butterbp(anoi, 900, 500)*expseg:a(1, .03, .01, p3, .001)
asig   = asig*linseg:a(0, .002, 1, p3-.03, 1, .02, 0)
${OUT}

instr 7                              ; a tone without an opinion. All of them are alike
asig   poscil p5*.34, cpsmidinn(p4)
asi2   poscil p5*.09, cpsmidinn(p4)*2
asi3   poscil p5*.04, cpsmidinn(p4)*3
asig   = (asig+asi2+asi3)*linseg:a(0, .008, 1, p3*.4, .7, p3*.6-.01, 0, .01, 0)
${OUT}

instr 8                              ; a tone with a name but without a height: eight octaves, and the loudness does not move (Shepard)
asig   Octaves cpsmidinn(p4%12+24), 0
asig   = asig*p5*.16*linseg:a(0, .02, 1, p3-.09, 1, .07, 0)
${OUT}

instr 9                              ; rain, or a fire?
adus   dust2 p5*.9, 32+14*jspline:k(1, .3, 1.2)
ares   reson adus, 2600+900*jspline:k(1, 2, 7), 900, 1
are2   reson adus, 900, 350, 1
anoi   butterbp rand:a(p5*.05, 2), 1500, 1400
asig   = tanh((ares*6+are2*3+anoi)*6)*.4*linseg:a(0, .5, 1, p3-1.5, 1, 1, 0)
${OUT}

instr 10                             ; a sound from the world. p4 which
asig   table3 line:a(0, p3, p3)*sr, 20+p4
asig   = asig*p5*linseg:a(0, .003, 1, p3-.03, 1, .025, 0)
${OUT}

instr 80                             ; where do you listen? p4 left to right, p5 top to bottom, p6 how much
gkPx   = p4
gkPy   = p5
gkPf   = p6
endin`;
/* places of the five voices: the plucked one, the bell, the bass, the warm one, the air */
export const PL=[[.24,.55],[.7,.28],[.5,.88],[.84,.7],[.3,.12]];
export const INIT=`gaW    init 0
gkPx   init .5
gkPy   init .5
gkPf   init 0
gkG[]  fillarray 1, 1, 1, 1, 1, 1
gkP[]  fillarray ${PL.map(p=>p[0]).join(', ')}, .5
gkX[]  fillarray ${PL.map(p=>p[0]).join(', ')}, .5
gkY[]  fillarray ${PL.map(p=>p[1]).join(', ')}, .5`;
export const ROOM=`instr 90                             ; the room, and your attention
kx     port gkPx, .12, .5
ky     port gkPy, .12, .5
kf     port gkPf, .2, 0
kn     = 0
while kn < 5 do
 kd    = sqrt((gkX[kn]-kx)^2+(gkY[kn]-ky)^2)
 gkG[kn] = (1+.5*kf)*exp(-2.6*kf*kd)
 gkP[kn] = limit((1-limit(kf, 0, 1))*gkX[kn]+limit(kf, 0, 1)*(.5+gkX[kn]-kx), .04, .96)
 kn    += 1
od
aL, aR reverbsc gaW*gkRoom*2, gaW*gkRoom*2, .88, 8000
       outs tanh((gaL+aL)*gkVol), tanh((gaR+aR)*gkVol)
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
