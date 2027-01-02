/* The nine boxes of a synthesizer, each one an instrument of its own. Table 100 holds all knobs, from 0 to 1. Dr.B & Dr.C, January 2027 */
/* places in the table: box*4 + 0, 1, 2 = its three knobs, box*4 + 3 = Csound turns them; 40 + box = plugged in; 50-57 = the eight steps; 58 = scale */
export const HEAD_=k=>`; all the knobs of all the boxes, from 0 to 1, as they stand at the beginning
giK    ftgen 100, 0, 64, -2, ${k.slice(0,20).join(', ')}, \\
       ${k.slice(20,40).join(', ')}, \\
       ${k.slice(40,64).join(', ')}
giFree ftgen 101, 0, 16, -2, 12, 0,1,2,3,4,5,6,7,8,9,10,11        ; twelve half-tones
giPent ftgen 102, 0, 16, -2, 5, 0,2,4,7,9                         ; five notes
giMin  ftgen 103, 0, 16, -2, 7, 0,2,3,5,7,8,10                    ; minor
giHarm ftgen 104, 0, 16, -2, 6, 0,2,4,7,10,11                     ; close to the overtones
; ---- the cables between the boxes
gkTrig init 0        ; the clock says: now!
gkStep init 0        ; how many steps so far
gkLfo  init 0        ; the slow wave, from -1 to 1
gkLfoP init 0        ; ... how many half-tones
gkLfoF init 0        ; ... how many octaves of the filter
gkSh   init 0        ; what sample and hold has caught, from -1 to 1
gkShP  init 0
gkShF  init 0
gkNote init 60       ; the note that the steps want
gkEnv  init 0        ; the envelope, from 0 to 1
gkEnvF init 0        ; ... how many octaves of the filter
gkOn   init 0
gaOsc  init 0
gaNoi  init 0
gkNoi  init 0
gaDry  init 0
       seed 3        ; the same chances every time

; one knob. If Csound plays this box, the knob wanders slowly around its place
opcode Knob, k, ii
ibox, iknob xin
i1     tab_i ibox*4+iknob, 100
k1     tab ibox*4+iknob, 100
kauto  tab ibox*4+3, 100
ktime  timeinsts
kfrom  tab 60, 100                   ; ... if we begin in the middle
ktime  = ktime+kfrom
kmove  = .28*sin(6.2832*ktime/(11+ibox*1.7+iknob*5.3)+ibox*2+iknob)
k2     portk limit(k1+kauto*kmove, 0, 1), .03, i1
       xout k2
endop

instr 1                              ; somebody turns a knob: p4 = its place in the table, p5 = the new value
       tabw_i p5, p4, 100
endin`;
export const BOX=[
`instr 11                             ; BOX 1, THE CLOCK
ktempo Knob 0, 0
kswing Knob 0, 1
kholes Knob 0, 2
kin    tab 40, 100                   ; is it plugged in?
krate  = .7*2^(ktempo*4.2)           ; from 0.7 to 13 steps in a second
kph    init 1
klong  init 1
gkTrig = 0
kph    = kph+krate/kr
if kph >= klong then
 kph    = kph-klong
 gkStep = gkStep+1
 klong  = (gkStep%2 == 1 ? 1+kswing*.7 : 1-kswing*.7)
 kdice  random 0, 1
 gkTrig = (kdice >= kholes*.9 && kin > .5 ? 1 : 0)
endif
endin`,
`instr 12                             ; BOX 2, THE SLOW WAVE
kspeed Knob 1, 0
kpitch Knob 1, 1
kfilt  Knob 1, 2
kin    tab 41, 100
gkLfo  lfo 1, .05*2^(kspeed*8), 0     ; from one wave in 20 seconds to 13 in a second
gkLfo  = gkLfo*kin
gkLfoP = gkLfo*kpitch*kpitch*12      ; up to an octave up and down
gkLfoF = gkLfo*kfilt*3               ; up to three octaves of the filter
endin`,
`instr 13                             ; BOX 3, SAMPLE AND HOLD
kevery Knob 2, 0
kpitch Knob 2, 1
kfilt  Knob 2, 2
kin    tab 42, 100
knoise random -1, 1                  ; a wild voltage that never rests
kn     = 1+int((1-kevery)*7.99)      ; catch it at every step, or at every eighth one
ktrig  = (gkTrig == 1 && int(gkStep)%kn == 0 ? 1 : 0)
gkSh   samphold knoise, ktrig        ; ... and hold it until the next time
gkSh   = gkSh*kin
gkShP  = gkSh*kpitch*18
gkShF  = gkSh*kfilt*3
endin`,
`instr 14                             ; BOX 4, THE STEPS
kbase  Knob 3, 0
krange Knob 3, 1
kmany  Knob 3, 2
kin    tab 43, 100
kscale tab 58, 100
kat    = (int(gkStep)-1)%(1+int(kmany*7.99))
kat    = (kat < 0 ? 0 : kat)
kvolt  tab 50+kat, 100               ; the height of this step
kraw   = int(24+kbase*48+kvolt*krange*36+.5)
koct   = int(kraw/12)
kpc    = kraw-koct*12
kft    = 101+int(kscale)
kmuch  tablekt 0, kft
kbest  = 0                           ; the nearest lower tone of the scale
kx     = 1
while kx <= kmuch do
 kt    tablekt kx, kft
 kbest = (kt <= kpc ? kt : kbest)
 kx    = kx+1
od
gkNote = (kin > .5 ? koct*12+kbest : 48)
endin`,
`instr 15                             ; BOX 5, THE ENVELOPE
katt   Knob 4, 0
kdec   Knob 4, 1
kfilt  Knob 4, 2
kin    tab 44, 100
krise  = .002*2^(katt*9)             ; from 2 milliseconds to a second
kfall  = .03*2^(kdec*7.3)            ; from 30 milliseconds to almost 5 seconds
kup    init 0
ke     init 0
if gkTrig == 1 then
 kup   = 1
endif
if kup == 1 then                     ; it goes up in a straight line ...
 ke    = ke+1/(krise*kr)
 if ke >= 1 then
  ke   = 1
  kup  = 0
 endif
else                                 ; ... and falls in a curve, as a string does
 ke    = ke*exp(-4/(kfall*kr))
endif
gkEnv  = (kin > .5 ? ke : 1)         ; without this box, the door is always open
gkEnvF = (kin > .5 ? ke*kfilt*6 : 0)
endin`,
`instr 16                             ; BOX 6, THE OSCILLATOR
kshape Knob 5, 0
ktwo   Knob 5, 1
kslide Knob 5, 2
kin    tab 45, 100
knote  portk gkNote, .0005+kslide*kslide*.25, i(gkNote)
khz    = cpsmidinn(limit(knote+gkLfoP+gkShP, 12, 120))
k4     = kshape*3                    ; four shapes, and everything between them
ksin   limit 1-k4, 0, 1
ktri   limit 1-abs(k4-1), 0, 1
ksaw   limit 1-abs(k4-2), 0, 1
kpul   limit k4-2, 0, 1
k2nd   = (ktwo < .5 ? 1+ktwo*.03 : (ktwo < .75 ? 1.5 : 2))   ; out of tune, a fifth, an octave
a1     poscil .9, khz
a2     vco2 .9, khz, 12
a3     vco2 .6, khz
a4     vco2 .6, khz, 2, .18
a5     vco2 .6, khz*k2nd
a6     poscil .8, khz*k2nd
asum   = a1*ksin+a2*ktri+a3*ksaw+a4*kpul
atwo   = a6*(ksin+ktri*.7)+a5*(ksaw+kpul)
kmix   limit ktwo*12, 0, 1
gaOsc  = (asum+atwo*kmix*.8)*interp(portk(kin, .01, i(kin)))
endin`,
`instr 17                             ; BOX 7, THE NOISE
kmuch  Knob 6, 0
kcolor Knob 6, 1
krain  Knob 6, 2
kin    tab 46, 100
awind  rand .8, 2, 1                 ; wind ...
adrop  dust2 1, 2500*2^(-krain*9)    ; ... or single drops
adrop  butterlp adrop*6, 9000
anoi   = awind*(1-krain)+adrop*krain*1.6
anoi   tone anoi, 150*2^(kcolor*7)
gkNoi  = kmuch*portk(kin, .01, i(kin))
gaNoi  = anoi*(2.2-kcolor*1.2)
endin`,
`instr 18                             ; BOX 8, THE FILTER
kcut   Knob 7, 0
kres   Knob 7, 1
ktype  Knob 7, 2
kin    tab 47, 100
ain    = gaOsc*(1-gkNoi)+gaNoi*gkNoi
khz    = 50*2^(limit(kcut*8+gkEnvF+gkLfoF+gkShF, 0, 8.4))
khz    portk khz, .002, 50*2^(i(kcut)*8)
kq     = .6*2^(kres*4.6)             ; from a soft slope to a whistle
alo, aba, ahi zdf_2pole_mode ain, khz, kq
k2     = ktype*2                     ; lets the low pass, or the middle, or the high
aout   = alo*limit:k(1-k2, 0, 1)+aba*limit:k(1-abs(k2-1), 0, 1)+ahi*limit:k(k2-1, 0, 1)
aout   = tanh(aout*(1.1-kres*.45))
kplug  portk kin, .01, i(kin)
aout   = aout*kplug+ain*(1-kplug)*.7
aenv   interp gkEnv                  ; the door that the envelope opens
ahold  linsegr 0, .01, 1, .06, 0
gaDry  = aout*aenv*ahold*.45
endin`,
`instr 19                             ; BOX 9, THE ECHO
ktime  Knob 8, 0
kagain Knob 8, 1
kmuch  Knob 8, 2
kin    tab 48, 100
ksec   portk .012*2^(ktime*6.3), .15, .012*2^(i(ktime)*6.3)
alinL  init 0
alinR  init 0
abuf   delayr 1.2
aL     deltap3 ksec
aL     dcblock2 aL
       delayw gaDry+tanh(aL*kagain*.93)
abu2   delayr 1.2
aR     deltap3 ksec*.75
aR     dcblock2 aR
       delayw gaDry+tanh(aR*kagain*.93)
kwet   = kmuch*portk(kin, .02, i(kin))
ahold  linsegr 1, .05, 1, .12, 0
gaL    = gaL+(gaDry+aL*kwet)*ahold
gaR    = gaR+(gaDry+aR*kwet)*ahold
gaDry  = 0
endin`];

export const WATCH=`instr 96                             ; only for the picture on the page
 chnset gkStep, "mstep"
 chnset gkEnv, "menv"
 chnset gkLfo, "mlfo"
 chnset gkSh, "msh"
 chnset gkNote, "mnote"
endin`;
