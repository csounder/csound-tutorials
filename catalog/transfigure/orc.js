/* Transfigured: nine instruments that read a track, each in its own way. Dr.B & Dr.C, January 2027 */
/* p4 track (table 21 to 25), p5 from, p6 to (in seconds of the song), p7 loud, p8 left to right, p9 how much room, p10 and more: see there */
const OUT=`aL, aR pan2 asig*linsegr:a(1, .03, 0)*p7, p8
gaL    = gaL+aL*(1-.35*p9)
gaR    = gaR+aR*(1-.35*p9)
gaSL   = gaSL+aL*p9
gaSR   = gaSR+aR*p9
endin`;
const ENV=(a='.006')=>`linseg:a(0, ${a}, 1, max(p3-2*${a}, .002), 1, ${a}, 0)`;
export const ORC=`instr 1                              ; read it from here to there: as it is, backwards, or at half speed
asig   table3 line:a(p5, p3, p6)*sr, 20+p4
asig   = asig*${ENV()}
${OUT}

instr 2                              ; extend: a phase vocoder walks so slowly that a moment becomes a landscape. p10 transposes
asig   mincer line:a(p5, p3, p6)+interp(jitter:k(.012, 3, 9)), 1, semitone(p10), 20+p4, 0, 4096, 8
asig   = asig*${ENV('p3*.12')}
${OUT}

instr 3                              ; smear: the loudness of each partial is carried on for p10 seconds
asrc   table3 line:a(p5, p3, p6)*sr, 20+p4
fsig   pvsanal asrc, 2048, 512, 2048, 1
fsig   pvsblur fsig, p10, 3
asig   pvsynth fsig
asig   = asig*${ENV('.25')}
${OUT}

instr 4                              ; strata: the track strikes five strings. p10 is the lowest one
asrc   table3 line:a(p5, p3, p6)*sr, 20+p4
asrc   butterhp asrc, 90
a1     streson asrc, cpsmidinn(p10), .97
a2     streson asrc, cpsmidinn(p10+7.02), .97
a3     streson asrc, cpsmidinn(p10+12), .965
a4     streson asrc, cpsmidinn(p10+14.04), .96
a5     streson asrc, cpsmidinn(p10+19.02), .955
asig   dcblock2 a1+a2+a3+a4+a5
asig   balance2 asig, asrc, 2
asig   butterlp asig, 5200
asig   = asig*${ENV('.05')}
${OUT}

instr 5                              ; warp: time itself goes slower and faster, and still arrives on time. p10 how far
kw     = p10*(p6-p5)*sin(3.14159*line:k(0, p3, 1))*jspline:k(1, .15, .6)
asig   mincer limit:a(line:a(p5, p3, p6)+interp(kw), 0, ftlen(20+p4)/sr), 1, 1, 20+p4, 1, 2048, 8
asig   = asig*${ENV('.03')}
${OUT}

instr 6                              ; space: it walks around you on an ellipse. p10 how many times
asig   table3 line:a(p5, p3, p6)*sr, 20+p4
kph    = 6.28319*(line:k(0, p3, p10)+.25)
kd     = .5-.5*sin(kph)              ; 0 is in front of you, 1 is far behind
asig   tone asig, 15000-12500*kd
asig   = asig*interp(1-.62*kd)*${ENV()}*p7
aL, aR pan2 asig, .5+.46*cos(kph)
gaL    = gaL+aL*a(1-.5*kd)
gaR    = gaR+aR*a(1-.5*kd)
gaSL   = gaSL+aL*a(p9+.6*kd)
gaSR   = gaSR+aR*a(p9+.6*kd)
endin

instr 7                              ; stutter: the beginning of each beat, again and again. p10 a beat, p11 how many times, p12 where in the beat
it     = p10/p11
kt     line 0, p3, p3
apos   = (floor(interp(kt)/p10)*p10+phasor:a(1/it)*it+p5+p12)*sr
asig   table3 apos, 20+p4
asig   = asig*linseg:a(0, .004, 1, p3-.01, 1, .006, 0)*tablei:a(phasor:a(1/it), 19, 1)
${OUT}`;
export const TAB=`gi19   ftgen 19, 0, 4096, 7, 0, 90, 1, 3400, 1, 500, 0, 106, 0`;
export const INIT=`gaSL   init 0
gaSR   init 0`;
export const ROOM=`instr 90                             ; the room, and out
aL, aR reverbsc gaSL, gaSR, .87, 7500
aL     dcblock2 gaL+aL*gkRoom*2
aR     dcblock2 gaR+aR*gkRoom*2
aL     = aL*gkVol*1.15
aR     = aR*gkVol*1.15
       outs tanh(aL)*.92, tanh(aR)*.92
gaL    = 0
gaR    = 0
gaSL   = 0
gaSR   = 0
endin`;
