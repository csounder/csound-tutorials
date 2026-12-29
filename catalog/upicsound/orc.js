/* UPICsound: the orchestra. One instrument plays one arc. Dr.B & Dr.C */
export const HEAD=(room,vol,wide)=>`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkVol  init ${vol}
gkRoom init ${room}
gkWide init ${wide}
gaL    init 0
gaR    init 0

opcode Drawn, a, ki                  ; the drawn wave. High tones take a version with fewer harmonics
  kcps, itab xin
  kkind  tab (itab-100)/5, 90        ; table 90: which noise this wave has ...
  kamt   tab (itab-100)/5+1, 90      ; ... and how much of it
  acps   interp kcps
  if kkind == 1 then                 ; ROUGH: the pitch trembles, as fast as the tone itself
    ashake randi kamt, kcps*1.3, 2, 0
    acps   = acps*(1+ashake)
  endif
  kq     = (kcps < 1350 ? limit((kcps-450)/450, 0, 1) : 1+limit((kcps-1350)/1350, 0, 1))
  kn     = int(min(kq, 1.999))
  kmix   = kq-kn
  a1     oscilikt 1, acps, itab+kn
  a2     oscilikt 1, acps, itab+kn+1
  amix   interp kmix
  asig   = a1+(a2-a1)*amix
  if kkind == 2 then                 ; A BAND: every harmonic of the wave becomes a small band of noise
    anoi   randi 1.7, kcps*.03*40^kamt, 2, 0
    asig   = asig*anoi
  elseif kkind == 3 then             ; WIND: noise in a resonance that wanders a little
    anoi   rand 1, 2, 1
    kwan   jspline .06*kamt, .5, 4
    kf     limit kcps*(1+kwan), 20, 18000
    kbw    = kf*.012*50^kamt
    awin   reson anoi, kf, kbw, 2
    awin   reson awin, kf, kbw, 2
    asig   = awin*.015*8^kamt
  elseif kkind == 4 then             ; GRAVEL: a new number by chance, several times in every wave
    astep  randh 1, kcps*(1+5*kamt), 2, 0
    asig   = asig*(1-kamt)+astep*kamt
  elseif kkind == 5 then             ; CRACKLE: sparks that ring at this pitch
    adust  dust2 1, 4+kcps*kamt*.35
    kf     limit kcps, 20, 16000
    aspk   reson adust, kf, kf*.35, 0
    asig   = asig*(1-kamt)*.5+aspk*.055*2^kamt
  elseif kkind == 6 then             ; METAL: the wave times other tones that do not fit
    anoi   randi 1, kcps*.35, 2, 0
    am1    poscil 1, kcps*1.417
    am2    poscil 1, kcps*2.763
    asig   = asig*(1-kamt)+asig*(am1*.9+am2*.8+anoi*.9)*kamt*1.3
  elseif kkind == 7 then             ; STORM: broad noise, cut off above the pitch
    anoi   rand 1, 2, 1
    kf     limit kcps*(1+7*kamt), 30, 17000
    abro   butterlp anoi, kf
    abro   butterhp abro, kcps*.5
    asig   = abro*sqrt(5000/kf)*1.3
  endif
         xout asig
endop
`;
export const ARC=`
instr 1                              ; ONE ARC. p4 its line, p5 its wave, p6 its envelope, p7 loudness, p8 place
kpos   linseg 0, p3, 1               ; where are we in the arc, from 0 to 1?
kkey   tablei kpos, p4, 1            ; the pitch at this place, as a key of the piano
kenv   tablei kpos, p6, 1            ; the loudness at this place
asig   Drawn cpsmidinn(kkey), p5
aenv   interp kenv
asig   = asig*aenv*linseg:a(0, min(.004, p3*.2), 1, p3-2*min(.004, p3*.2), 1, min(.004, p3*.2), 0)*p7*.3
aL, aR pan2 asig, .5+(p8-.5)*i(gkWide)
gaL    = gaL+aL
gaR    = gaR+aR
endin
`;
export const ROOM=`
instr 90                             ; the room, and the volume
aL, aR reverbsc gaL, gaR, .86, 8000
kdry   = 1-gkRoom*.45
aoL    = (gaL*kdry+aL*gkRoom*.8)*gkVol
aoR    = (gaR*kdry+aR*gkRoom*.8)*gkVol
       outs tanh(dcblock2(aoL)), tanh(dcblock2(aoR))
gaL    = 0
gaR    = 0
endin
`;
/* only for the page: the place in the piece is a number that everybody reads, so that a hand can hold it, too */
export const LIVE=`
gkPos  init 0
gkRun  init 0
gkHand init 0

instr 2                              ; a clock, or a hand
khand  chnget "hand"
gkHand chnget "byhand"
gkRun  chnget "run"
kjump  chnget "jump"
if changed2(kjump) == 1 then
  gkPos  chnget "to"
endif
if gkHand > .5 then
  gkPos  = gkPos+(khand-gkPos)*.06
else
  gkPos  = gkPos+gkRun*ksmps/sr
endif
       chnset gkPos, "pos"
gkVol  portk chnget:k("vol"), .02
gkRoom portk chnget:k("room"), .02
gkWide = chnget:k("wide")
endin

instr 3                              ; an arc that is played: p4 to p8 as before, p9 where it begins, p10 how long it is
if gkPos < p9-1 || gkPos > p9+p10+1 then
       turnoff
endif
kpos   = (gkPos-p9)/p10
kin    = (kpos >= 0 && kpos <= 1 && (gkRun != 0 || gkHand > .5) ? 1 : 0)
kpos   limit kpos, 0, 1
kkey   tablei kpos, p4, 1
kenv   tablei kpos, p6, 1
kenv   portk kenv*kin, .004
asig   Drawn cpsmidinn(kkey), p5
asig   = asig*interp(kenv)*p7*.3*linsegr:a(1, .01, 1, .02, 0)
kpan   = .5+(p8-.5)*gkWide
aL     = asig*sqrt(1-kpan)
aR     = asig*sqrt(kpan)
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; one tone, to hear a wave and an envelope
kenv   tablei linseg:k(0, p3, 1), p6, 1
asig   Drawn cpsmidinn(p4), p5
asig   = asig*interp(portk(kenv, .003))*p7*.3*linseg:a(0, .004, 1, p3-.01, 1, .006, 0)
gaL    = gaL+asig
gaR    = gaR+asig
endin
`;
