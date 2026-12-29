/* Csound Study 3: the orchestra. One note is one tone mixture. Dr.B & Dr.C */
export const HEAD=S=>`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giLow  init ${+S.sc.lo}                    ; the lowest tone, in Hz
giStep init ${(S.sc.iv**(1/S.sc.div)).toFixed(9)}            ; one step of the scale: ${S.sc.iv}:1, divided into ${S.sc.div}
giTone init ${S.sc.n}                      ; so many tones in every mixture
gkBlur init ${S.blur}                    ; THE ONE BIG KNOB: from the pure tone to the noise
gkRoom init ${S.room}
gkWide init ${S.wide}
gkVol  init ${S.vol}
gaL    init 0
gaR    init 0
`;
export const INS=(live='')=>`
opcode Mixture, a, iiio              ; one tone, and then it calls itself for the next one
  istep, iwidth, itones, icount xin
  ihz    = giLow*giStep^(istep+icount*iwidth)
  asum   = 0
  if icount < itones-1 then
    asum   Mixture istep, iwidth, itones, icount+1
  endif
  if ihz < 17500 then
    kmix   limit gkBlur*5, 0, 1        ; what an echo chamber leaves of a tone:
    krate  = 1.5*400^gkBlur            ; it trembles, as if by chance, about 20 times in a second
    ar1    randi 1.7, krate, 2, 0
    ar2    randi 1.7, krate, 2, 0
    asin   poscil 1, ihz, -1, frac(ihz*.317)
    acos   poscil 1, ihz, -1, .25
    a90    poscil 1, ihz, -1, 0
    abl   interp kmix
    asnd   = asin*(1-abl)+(acos*ar1+a90*ar2)*abl
    asum   = asum+asnd
  endif
  xout asum
endop

instr 1                              ; p4 lowest step, p5 width, p6 and p7 loudness in dB at the beginning and at the end
${live}idec   = p3 < 1 ? .002 : .004
amix   Mixture p4, p5, giTone
kdb    linseg p6, p3, p7
aenv   = interp(ampdb(kdb))*linseg:a(0, idec, 1, max(p3-2*idec, .001), 1, idec, 0)
asig   = amix*aenv*.2/sqrt(giTone)
kplace = .5+(limit(p4/60, 0, 1)-.5)*gkWide
aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the room, and the volume
aL, aR reverbsc gaL, gaR, .7+.27*gkRoom, 9000
kwet   = gkRoom*.9
aoL    = (gaL*(1-kwet)+aL*kwet*.8)*gkVol*2.4
aoR    = (gaR*(1-kwet)+aR*kwet*.8)*gkVol*2.4
       outs tanh(aoL), tanh(aoR)
gaL    = 0
gaR    = 0
endin
`;
export const LIVE=`
instr 2                              ; the knobs of the page
gkBlur portk chnget:k("blur"), .03
gkRoom portk chnget:k("room"), .03
gkWide portk chnget:k("wide"), .03
gkVol  portk chnget:k("vol"), .02
endin

instr 3                              ; stop everything that sounds
       turnoff2 1, 0, 0
endin

instr 4                              ; another scale
giLow  = p4
giStep = p5
giTone = p6
endin
`;
