<CsoundSynthesizer>
; The logistic equation, on the border of chaos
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

instr 101                            ; THE LOGISTIC EQUATION. p12 = c at the beginning, p13 = c at the end, p14 = low tones last longer
iu    = 1/p9
inum  = int(p3*p9+.0001)
iy    = .3
indx  = 0
while indx < inum do
 ic   = p12+(p13-p12)*indx/inum
 iy   = 4*ic*iy*(1-iy)                   ; this line is the composer
 ilen = 1+int((1-iy)*p14)
 ikey MetaKey p6+iy*p7, p8, p2+indx*iu
      MetaPlay p4, p5, indx*iu, ilen*iu*.95, ikey, p10*(.55+.45*iy), p11+(iy-.5)*.5
 indx = indx+ilen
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
i 101 0 13 1 0 50 29 3 7 0.75 0.5 0.955 0.972 1 0
i 90 0 16
e
</CsScore>
</CsoundSynthesizer>
