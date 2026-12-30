<CsoundSynthesizer>
; A cell in three voices that drift apart
; Study Room Michael Gogins, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
instr 1                              ; a marimba. p4 = key, p5 = loudness, p6 = left and right
ihz   = cpsmidinn(p4)
p3    = max(p3, 1.2)
asig  = poscil:a(expon:a(1, 1.6*2^((45-p4)/14), .001), ihz)+poscil:a(expon:a(.3*p5, .12, .001), ihz*3.93)+poscil:a(expon:a(.12*p5, .04, .001), limit(ihz*9.2, 20, 17000))
asig  = asig*p5*.5*linseg:a(0, .001, 1, p3-.06, 1, .05, 0)
aL, aR pan2 asig, .3+.4*p6
gaL   = gaL+aL
gaR   = gaR+aR
endin

; ---- THE WALK THROUGH THE HARMONY. P, L and R change one tone of a triad, and it becomes another triad
gihT   = 4                          ; one chord lasts so many seconds
gSwalk = "-"
gihar  ftgen 0, 0, -1536, -2, 0          ; 128 chords, 12 places each: 1 = this tone belongs to it
iroot  = 2
imaj   = 0
indx   = 0
while indx < 128 do
 tabw_i 1, indx*12+iroot, gihar
 tabw_i 1, indx*12+(iroot+(imaj == 1 ? 4 : 3))%12, gihar
 tabw_i 1, indx*12+(iroot+7)%12, gihar
 istep strchar gSwalk, indx%strlen(gSwalk)
 if istep == 80 then                     ; P: major and minor on the same root
  imaj  = 1-imaj
 elseif istep == 76 then                 ; L: C major and E minor
  iroot = (iroot+(imaj == 1 ? 4 : 8))%12
  imaj  = 1-imaj
 elseif istep == 82 then                 ; R: C major and A minor
  iroot = (iroot+(imaj == 1 ? 9 : 3))%12
  imaj  = 1-imaj
 endif
 indx = indx+1
od

gisca  ftgen 0, 0, -120, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1   ; the scales, twelve places each
gitb700 ftgen 700, 0, -8, -2, 0, 2, 4, 7, 4, 2, 9, 7   ; the cell. 99 is a rest
; ---- HOW A TONE REACHES ITS INSTRUMENT. If your instrument reads its p-fields in another order, change only this
opcode MetaPlay, 0, iiiiiii              ; who, table, start, length, key, loudness 0-1, left and right 0-1
iwho, itab, ist, idur, ikey, iloud, ipan xin
iloud = limit(iloud, 0, 1)
ipan  = limit(ipan, 0, 1)
if iwho == 40 then                       ; an instrument of the Library, as three recorded keys
 ione = int(frac(itab)*1000+.5)
      schedule 40, ist, idur+.05, cpsmidinn(ikey), iloud, ipan, int(itab), ione
elseif iwho == 9980 then                 ; a CSD of the Library in its MIDI version: key and velocity
      schedule 9980, ist, idur, ikey, int(25+100*iloud)
else                                     ; p4 = key, p5 = loudness, p6 = left and right
      schedule iwho, ist, idur+.1, ikey, iloud, ipan
endif
endop

; ---- THE NEAREST KEY THAT IS ALLOWED: in a scale, or, with scale 0, in the chord of this moment
opcode MetaKey, i, iii
iraw, iscl, itime xin
ikey  = int(iraw+.5)
iat   = (iscl == 0 ? (int(itime/gihT+.000001)%128)*12 : iscl*12)
itb   = (iscl == 0 ? gihar : gisca)
ires  = -1
ij     = 0
while ij < 7 && ires < 0 do
 if tab_i(iat+(ikey+ij)%12, itb) > 0 then
  ires = ikey+ij
 elseif tab_i(iat+(ikey-ij+120)%12, itb) > 0 then
  ires = ikey-ij
 endif
 ij = ij+1
od
      xout (ires < 0 ? ikey : ires)
endop

; p4 who plays   p5 its table, or 0   p6 lowest key   p7 how many keys   p8 scale, 0 = the chords of the walk
; p9 units per second   p10 loudness 0-1   p11 left and right 0-1   p12 to p15 belong to the algorithm

instr 105                            ; CELLS THAT DRIFT APART. p12 = the table of the cell, p13 = voices, p14 = later at each return, p15 = half tones from voice to voice
iu    = 1/p9
inum  = int(p3*p9+.0001)
ilen  = ftlen(p12)
iv    = 0
while iv < p13 do
 ipan = (p13 > 1 ? p11+(iv/(p13-1)-.5)*.8 : p11)
 it   = 0
 while it < inum do
  indx = 0
  while indx < ilen do
   ist = tab_i(indx, p12)
   iat = (it+indx)*iu
   if ist < 99 && iat < p3-.01 then      ; 99 is a rest
    ikey MetaKey p6+ist+iv*p15, p8, p2+iat
         MetaPlay p4, p5, iat, iu*.95, ikey, p10*(indx == 0 ? 1 : .75), ipan
   endif
   indx = indx+1
  od
  it = it+ilen+iv*p14
 od
 iv = iv+1
od
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.25)*0.85), tanh((gaR+awR*0.25)*0.85)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 105 0 13 1 0 50 29 3 7 0.62 0.5 700 3 0.5 7
i 90 0 16
e
</CsScore>
</CsoundSynthesizer>
