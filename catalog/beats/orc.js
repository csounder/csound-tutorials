/* Beats That Grow: a drum kit in Csound, every drum with its own few numbers. Dr.B & Dr.C, January 2027 */
export const INIT=`gkDuck init 1                         ; the kick drum pushes the bass aside
gaRev  init 0
gkHp   init 20                        ; the build-up: the low tones go away
gkLp   init 18000
`;
const P=`aL, aR pan2 asig, p5\ngaL    = gaL+aL\ngaR    = gaR+aR`;
/* p4 loudness, p5 left and right, and from p6 on the numbers of each drum */
export const DR={
11:`instr 11                             ; kick: p6 pitch, p7 how far it falls, p8 how quickly, p9 how long, p10 click, p11 how dirty
gkDuck linseg .25, .16, 1, 1, 1
khz    = p6*(1+p7*expseg:k(1, p8, .01, 1, .01))
asig   poscil expseg:a(1, p9, .001, 1, .001), khz, -1, .25
aclk   rand expseg:a(p10+.0001, .012, .0001, 1, .0001), 2, 1
aclk   butterhp aclk, 900
asig   = tanh((asig+aclk*.7)*(1+p11*5))/(1+p11*1.4)
asig   = asig*p4*.95*linseg:a(0, .0008, 1, max(p3-.02, .001), 1, .015, 0)
${P}
endin`,
12:`instr 12                             ; snare: p6 pitch, p7 how long, p8 how much noise, p9 color, p10 snap
khz    = p6*(1+.7*expseg:k(1, .03, .01, 1, .01))
a1     poscil expseg:a(.7, p7*.55, .001, 1, .0001), khz
a2     poscil expseg:a(.4, p7*.35, .001, 1, .0001), khz*1.72
an     rand expseg:a(1, p7, .001, 1, .0001), 2, 1
an     butterhp an, p9
an     butterlp an, 9500
asn    rand expseg:a(p10+.0001, .008, .0001, 1, .0001), 2, 1
asig   = (a1+a2)*(1-p8*.75)+an*p8*.75+asn*.4
asig   = tanh(asig*1.3)*p4*.62
gaRev  = gaRev+asig*.14
${P}
endin`,
13:`instr 13                             ; clap: p6 color, p7 how long, p8 how far apart the hands are
ig     = p8*.011
aenv   linseg 0, .001, 1, ig, .2, .001, 1, ig, .2, .001, 1, ig*1.3, .25, .001, 1, p7, 0, 1, 0
an     rand 1, 2, 1
asig   butterbp an, p6, p6*.9
asig   = asig*aenv*aenv*p4*1.05
gaRev  = gaRev+asig*.3
${P}
endin`,
14:`instr 14                             ; closed hi-hat: p6 pitch, p7 how long, p8 how bright, p9 metal or air
       turnoff2 15, 0, 0               ; it shuts the open one
aenv   expseg 1, p7, .001, 1, .0001
a1     vco2 .3, p6, 10
a2     vco2 .3, p6*1.342, 10
a3     vco2 .3, p6*1.2312, 10
a4     vco2 .3, p6*1.6532, 10
a5     vco2 .3, p6*1.9523, 10
a6     vco2 .3, p6*2.1523, 10
an     rand .8, 2, 1
asig   = (a1+a2+a3+a4+a5+a6)*(1-p9)+an*p9
asig   butterhp asig, p8
asig   butterhp asig, p8*.8
asig   = asig*aenv*p4*.85
${P}
endin`,
15:`instr 15                             ; open hi-hat or cymbal: the same numbers
aenv   expseg 1, p7, .001, 1, .0001
a1     vco2 .3, p6, 10
a2     vco2 .3, p6*1.342, 10
a3     vco2 .3, p6*1.2312, 10
a4     vco2 .3, p6*1.6532, 10
a5     vco2 .3, p6*1.9523, 10
a6     vco2 .3, p6*2.1523, 10
an     rand .8, 2, 1
asig   = (a1+a2+a3+a4+a5+a6)*(1-p9)+an*p9
asig   butterhp asig, p8
asig   = asig*aenv*linsegr:a(1, .01, 1, .02, 0)*p4*.62
gaRev  = gaRev+asig*.08
${P}
endin`,
16:`instr 16                             ; a skin under a hand: p6 pitch, p7 how long, p8 how it bends, p9 slap
khz    = p6*(1+p8*expseg:k(1, .05, .01, 1, .01))
a1     poscil expseg:a(.9, p7, .001, 1, .0001), khz
a2     poscil expseg:a(.35, p7*.4, .001, 1, .0001), khz*1.59
a3     poscil expseg:a(.2, p7*.25, .001, 1, .0001), khz*2.14
an     rand expseg:a(p9+.0001, .02, .0001, 1, .0001), 2, 1
an     butterbp an, 1800, 1600
asig   = (a1+a2+a3+an*1.6)*p4*.6
gaRev  = gaRev+asig*.12
${P}
endin`,
17:`instr 17                             ; one sine modulates another: p6 pitch, p7 ratio, p8 how strongly, p9 how long
aix    expseg 1, p9*.6, .001, 1, .0001
amd    poscil aix*p8*p6*p7, p6*p7
asig   poscil expseg:a(1, p9, .001, 1, .0001), a(p6)+amd
asig   = asig*p4*.38*linseg:a(0, .0008, 1, 1, 1)
gaRev  = gaRev+asig*.16
${P}
endin`,
18:`instr 18                             ; wood, metal or glass: p6 pitch, p7 how long, p8 the material: 0, 1 or 2
i1     = (p8 == 0 ? 2.57 : (p8 == 1 ? 1.48 : 2.32))
i2     = (p8 == 0 ? 4.95 : (p8 == 1 ? 2.09 : 4.25))
i3     = (p8 == 0 ? 7.8 : (p8 == 1 ? 3.43 : 6.63))
aex    rand expseg:a(1, .004, .0001, 1, .0001), 2, 1
a1     mode aex, p6, p7*p6*1.1
a2     mode aex, min(p6*i1, 15000), p7*p6*i1*.7
a3     mode aex, min(p6*i2, 15000), p7*p6*i2*.5
a4     mode aex, min(p6*i3, 15000), p7*p6*i3*.35
asig   = (a1/(p6*.02)+a2/(p6*i1*.02)*.7+a3/(p6*i2*.02)*.5+a4/(p6*i3*.02)*.3)
ig     = (p8 == 0 ? 7 : (p8 == 1 ? 2.6 : 6))
asig   = tanh(asig*ig)*p4*.55*linseg:a(1, max(p3-.05, .001), 1, .05, 0)
gaRev  = gaRev+asig*.25
${P}
endin`,
19:`instr 19                             ; a siren: p6 where it begins, p7 where it arrives
khz    expseg p6, p3*.55, p7, p3*.45, p6*1.1
a1     vco2 .5, khz, 12
a2     poscil .4, khz*2.003
an     rand .06, 2, 1
asig   = (a1+a2+an)*linseg:a(0, p3*.3, 1, p3*.35, 1, p3*.35, 0)*p4*.17
gaRev  = gaRev+asig*.5
${P}
endin`,
20:`instr 20                             ; the bass: p6 pitch, p7 how open, p8 how long
a1     vco2 .6, p6
a2     poscil .7, p6
kcut   = p6*2+p7*expseg:k(1, p8, .05, 1, .01)
asig   moogladder a1+a2*.6, limit:k(kcut, 40, 12000), .25
asig   = tanh(asig*1.4)*linsegr:a(0, .004, 1, max(p3-.02, .001), 1, .015, 0)*p4*.5*gkDuck
${P}
endin`,
21:`instr 21                             ; a recorded sound: p6 its table, p7 its speed, p8 how long at most
ilen   = ftlen(p6)/ftsr(p6)/abs(p7)
idur   = min(ilen, p8)
asig   loscil3 1, p7, p6, 1, 0
asig   = asig*linseg:a(1, max(min(p3, idur)-.02, .001), 1, .02, 0, 1, 0)*p4*.8
gaRev  = gaRev+asig*.1
${P}
endin`};
export const BUS=`instr 80                             ; the filter over everything: p4 to p5 from below, p6 to p7 from above
gkHp   expseg p4, p3, p5
gkLp   expseg p6, p3, p7
endin`;
export const ROOM_=`instr 90                             ; the room, the filter, and the glue
awL, awR reverbsc gaRev, gaRev, .72, 7000
aL     = gaL+awL*gkRoom*1.6
aR     = gaR+awR*gkRoom*1.6
khp    port gkHp, .02
klp    port gkLp, .02
aL     butterhp aL, khp
aR     butterhp aR, khp
aL     butterlp aL, klp
aR     butterlp aR, klp
krms   rms (aL+aR)*.5, 12
kgr    = 1/(1+max(0, krms-.14)*2.2)    ; what is too loud is held back a little
aL     = aL*interp(kgr)*gkVol*1.15
aR     = aR*interp(kgr)*gkVol*1.15
       outs tanh(aL), tanh(aR)
gaL    = 0
gaR    = 0
gaRev  = 0
endin`;
