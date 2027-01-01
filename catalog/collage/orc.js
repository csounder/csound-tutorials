/* The Collageotron: one instrument, a knife. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one cut. p4 which sound, p5 from (seconds), p6 speed (below zero: backward), p7 loud, p8 left to right, p9 room
ilen   = ftlen(p4)
aph    line 0, p3, p3
apos   limit (p5+aph*p6)*sr, 0, ilen-2
asig   table3 apos, p4
isp    = min(.008, p3*.25)           ; the splice: the knife cuts at an angle
asig   = asig*linseg:a(0, isp, 1, p3-2*isp, 1, isp, 0)*p7
if abs(p6) < .6 then                 ; a slow tape is dark, so give it some air
 asig  pareq asig, 2600, 1.7, .7, 2
endif
aL, aR pan2 asig, p8
gaL    = gaL+aL*(1-.4*p9)
gaR    = gaR+aR*(1-.4*p9)
gaSL   = gaSL+aL*p9
gaSR   = gaSR+aR*p9
endin`;
export const INIT=`gaSL   init 0
gaSR   init 0`;
export const ROOM=`instr 90                             ; the room, and out
aL, aR reverbsc gaSL, gaSR, .86, 8000
aL     = (gaL+aL*gkRoom*2)*gkVol
aR     = (gaR+aR*gkRoom*2)*gkVol
aL     dcblock2 aL
aR     dcblock2 aR
       outs tanh(aL*1.1)*.78, tanh(aR*1.1)*.78
gaL    = 0
gaR    = 0
gaSL   = 0
gaSR   = 0
endin`;
