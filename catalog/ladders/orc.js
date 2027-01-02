/* Ladders and Folds: one voice, four ways to fold a wave, five filters. Dr.B & Dr.C, January 2027. The Lockhart folder: Csound code by Steven Yi, MIT license */
export const SYI=`; ---- the Lockhart wavefolder, by Steven Yi (libsyi, 2019, MIT license), after a model by
; ---- Fabian Esqueda, Henri Pontynen, Julian D. Parker and Stefan Bilbao (SMC 2017)
opcode wavefolder_lambert, k, kk
  kx, kLn1 xin
  ithresh = 10e-10
  kw = kLn1
  kndx = 0
  while (kndx < 1000) do
    kexpw = exp(kw)
    kp = kw * kexpw - kx
    kR = (kw + 1) * kexpw
    ks = (kw + 2) / (2 * (kw+1))
    kerr = (kp / (kR - (kp * ks)))
    if (abs(kerr) < ithresh) then
      kndx = 1000
    else
      kw = kw - kerr
      kndx = kndx + 1
    endif
  od
  xout kw
endop

opcode wavefolder, a, a
  ain xin
  aout init 0
  kLn1 init 0
  kFn1 init 0
  kxn1 init 0
  iRL = 7.5e3
  iR  = 15e3
  iVT = 26e-3
  iIs = 10e-16
  ia = 2*iRL/iR
  ib = (iR+2*iRL)/(iVT*iR)
  id = (iRL*iIs)/iVT
  ithresh = 10e-10
  kndx = 0
  while (kndx < ksmps) do
    kin vaget kndx, ain
    kl = signum(kin)
    ku = id * exp(kl * ib * kin)
    kLn wavefolder_lambert ku, kLn1
    kFn = (0.5 * iVT / ib) * (kLn * (kLn + 2)) - 0.5 * ia * kin * kin
    if (abs(kin-kxn1) < ithresh) then
        kxn = 0.5 * (kin + kxn1)
        ku = id * exp(kl * ib * kxn)
        kLn wavefolder_lambert ku, kLn1
        kout = kl * iVT * kLn - ia * kxn
    else
        kout = (kFn - kFn1) / (kin - kxn1)
    endif
    vaset kout, kndx, aout
    kLn1 = kLn
    kFn1 = kFn
    kxn1 = kin
    kndx = kndx + 1
  od
  xout aout
endop
`;
export const VOICE=`instr 1                              ; one tone: p4 pitch, p5 the pitch before, p6 accent, p7 slide, p8 place in the piece
iosc   = int(i(gkOsc)+.5)
ifold  = (p10 > 0 ? p10-1 : int(i(gkFold)+.5))
ifilt  = (p9 > 0 ? p9-1 : int(i(gkFilt)+.5))
islow  = i(gkBreath)*.3*sin(6.2832*p8)   ; the whole piece breathes: p8 tells where we are in it
khz    linseg p5, (p7 > 0 ? .07 : .0005), p4, 1, p4
; ---- the source
if iosc == 0 then
 asrc  poscil .9, khz
elseif iosc == 1 then
 asrc  vco2 .9, khz, 12
elseif iosc == 2 then
 asrc  vco2 .7, khz
else
 asrc  vco2 .7, khz, 2, .5
endif
; ---- the fold: the wave gets larger, and what is too large turns back
kdrive = .35+gkDrive*gkDrive*5*(1+p6*.4)
if ifold == 1 then
 asrc  = sin((asrc*kdrive+gkOff*1.2)*1.5708)
elseif ifold == 2 then
 asrc  mirror asrc*kdrive+gkOff*1.2, -1, 1
elseif ifold == 3 then
 asrc  wavefolder asrc*kdrive*.6+gkOff*.6
 asrc  wavefolder asrc                ; two of them, one behind the other
 asrc  = asrc*2.2
elseif ifold == 4 then
 asrc  = tanh(asrc*kdrive+gkOff*1.2)           ; no fold at all: only squeezed
endif
if ifold > 0 then
 asrc  dcblock2 asrc
endif
; ---- the filter, opened by an envelope
kenv   expseg 1, .04+i(gkDec)*i(gkDec)*1.6, .05, 1, .0001
khigh  limit 45*2^(limit:k(gkCut+islow, 0, 1)*7.6+kenv*gkEnv*(4+p6*1.5)), 30, 16000
ahigh  interp khigh
kq     limit gkRes+p6*.06, 0, 1
if ifilt == 1 then                    ; transistors: the ladder of Robert Moog
 aout  moogladder asrc, khigh, kq*.93
 aout  = aout*(1+kq*1.3)
elseif ifilt == 2 then                ; diodes: each step pulls at the one before
 aout  diode_ladder asrc, ahigh, kq*15.5, 1, 1.2
 aout  = aout*(1.25+kq*4)
elseif ifilt == 3 then                ; two steps, and a feedback that screams
 aout  K35_lpf asrc, ahigh, 1+kq*8.5, 1, 1.5
 aout  = aout*(1-kq*.35)
elseif ifilt == 4 then                ; the ladder once more, calculated in another way
 aout  zdf_ladder asrc, khigh, .5+kq*kq*20
 aout  = aout*(1+kq*1.2)
elseif ifilt == 5 then                ; a state variable filter, clean and polite
 aout, abp, ahp zdf_2pole_mode asrc, khigh, .5+kq*kq*14
 aout  = aout*(1-kq*.45)
else
 aout  = asrc*.55
endif
aout   = tanh(aout*(.9+p6*.25))
aenv   linseg 0, .003, 1, max(p3-.018, .001), 1, .014, 0
asig   = aout*aenv*.42*(1+p6*.35)
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 2                              ; the small bell that counts: every third, fifth or seventh step
aenv   expon 1, p3, .001
abell  poscil .11, p4*4
a2     poscil .05, p4*11.02
asig   = (abell+a2*aenv)*aenv
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
