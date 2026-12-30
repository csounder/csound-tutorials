<CsoundSynthesizer>
; The curve of Koch, a grammar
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

; ---- THE PEN. A F B = write a tone   r = rest   + - = up, down   > < = twice as long, half as long   [ ] = remember this place, go back to it
gipenT init 0                            ; where the pen is: time, key, length of a tone
gipenK init 0
gipenL init 1
gipenM init 0                            ; how far it came
gipenC init 0                            ; how many tones
gipenS init 0                            ; how many places it remembers
gistk  ftgen 0, 0, -3000, -2, 0
opcode MetaRule, S, ii                   ; which grammar, which letter: what does it become?
igr, ich xin
Sr     = ""
if igr == 3 && ich == 70 then            ; Koch: F becomes
 Sr    = "F+F--F+F"
endif
       xout Sr
endop
opcode MetaStart, S, i
igr xin
Sr     = "F"
if igr == 3 then
 Sr    = "F"
endif
       xout Sr
endop
opcode MetaPen, 0, iiiiiiiiiii           ; one tone
iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr xin
if gipenC < 3000 then
 gipenC = gipenC+1
 if iwr == 1 then
  iq   = gipenK+int(irng/2)
  iw   = 2*irng
  iq   = ((iq%iw)+iw)%iw                 ; at the edge of its range the pen turns round
  iq   = (iq > irng ? iw-iq : iq)
  ikey MetaKey ilow+iq, iscl, ibeg+gipenT*isec
       MetaPlay iwho, itab, gipenT*isec, gipenL*isec*.95, ikey, iloud*(.55+.45*iq/irng), ipan+(iq/irng-.5)*.6
 endif
endif
gipenT = gipenT+gipenL
gipenM = max(gipenM, gipenT)
endop
opcode MetaGrow, 0, Siiiiiiiiiiiii       ; a sentence is read letter by letter. If a letter has a rule, the rule is read in its place
Stx, igen, igr, iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr xin
ilen   strlen Stx
ij      = 0
while ij < ilen do
 ich   strchar Stx, ij
 Sr    = ""
 if igen > 0 then
  Sr   MetaRule igr, ich
 endif
 ihas  strlen Sr
 if ihas > 0 then
       MetaGrow Sr, igen-1, igr, iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr
 elseif ich == 65 || ich == 66 || ich == 70 then
       MetaPen iwho, itab, ilow, irng, iscl, iloud, ipan, istp, isec, ibeg, iwr
 elseif ich == 114 then
  gipenT = gipenT+gipenL
 elseif ich == 43 then
  gipenK = gipenK+istp
 elseif ich == 45 then
  gipenK = gipenK-istp
 elseif ich == 62 then
  gipenL = gipenL*2
 elseif ich == 60 then
  gipenL = gipenL/2
 elseif ich == 91 && gipenS < 990 then
       tabw_i gipenT, gipenS*3, gistk
       tabw_i gipenK, gipenS*3+1, gistk
       tabw_i gipenL, gipenS*3+2, gistk
  gipenS = gipenS+1
 elseif ich == 93 && gipenS > 0 then
  gipenS = gipenS-1
  gipenT = tab_i(gipenS*3, gistk)
  gipenK = tab_i(gipenS*3+1, gistk)
  gipenL = tab_i(gipenS*3+2, gistk)
 endif
 ij     = ij+1
od
endop

instr 104                            ; A PEN THAT FOLLOWS A GRAMMAR. p12 = which grammar, p13 = generations, p14 = half tones for one step
Sax   MetaStart p12
isec  = 1
ipass = 0
while ipass < 2 do                       ; first we only measure how long it becomes. Then we write
 gipenT = 0
 gipenK = 0
 gipenL = 1
 gipenM = 0
 gipenC = 0
 gipenS = 0
      MetaGrow Sax, p13, p12, p4, p5, p6, p7, p8, p10, p11, p14, isec, p2, ipass
 isec = p3/max(gipenM, .0001)
 ipass = ipass+1
od
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.25)*0.95), tanh((gaR+awR*0.25)*0.95)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 104 0 13 1 0 46 34 3 7 0.8 0.5 3 3 3 0
i 90 0 16
e
</CsScore>
</CsoundSynthesizer>
