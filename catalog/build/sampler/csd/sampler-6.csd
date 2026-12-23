<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; sampler-6.csd: An old machine, and space
; Step 6 of 6: Build a sampler. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "smp"
          chnset    21, "cc_smp"
          chnset    0, "start"
          chnset    22, "cc_start"
          chnset    0, "rev"
          chnset    23, "cc_rev"
          chnset    1, "loop"
          chnset    24, "cc_loop"
          chnset    0.078, "lstart"
          chnset    25, "cc_lstart"
          chnset    0.588, "llen"
          chnset    26, "cc_llen"
          chnset    0.6, "xfade"
          chnset    27, "cc_xfade"
          chnset    0.25, "str"
          chnset    28, "cc_str"
          chnset    0, "time"
          chnset    15, "cc_time"
          chnset    0.091, "att"
          chnset    16, "cc_att"
          chnset    0.616, "rel"
          chnset    17, "cc_rel"
          chnset    0.943, "cut"
          chnset    18, "cc_cut"
          chnset    0.5, "touch"
          chnset    19, "cc_touch"
          chnset    0.714, "bits"
          chnset    70, "cc_bits"
          chnset    0.875, "rate"
          chnset    71, "cc_rate"
          chnset    0.3, "cho"
          chnset    72, "cc_cho"
          chnset    0.15, "del"
          chnset    73, "cc_del"
          chnset    0.368, "dtime"
          chnset    74, "cc_dtime"
          chnset    0.25, "room"
          chnset    75, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ismp      chnget    "smp"
gksmp     init      int(ismp*3+.5)
istart    chnget    "start"
gkstart   init      istart*0.9
irev      chnget    "rev"
gkrev     init      int(irev*1+.5)
iloop     chnget    "loop"
gkloop    init      int(iloop*1+.5)
ilstart   chnget    "lstart"
gklstart  init      ilstart*0.9
illen     chnget    "llen"
gkllen    init      0.01*100^illen
ixfade    chnget    "xfade"
gkxfade   init      ixfade*0.5
istr      chnget    "str"
gkstr     init      istr*2
itime     chnget    "time"
gktime    init      int(itime*1+.5)
iatt      chnget    "att"
gkatt     init      0.001*2000^iatt
irel      chnget    "rel"
gkrel     init      0.01*400^irel
icut      chnget    "cut"
gkcut     init      100*160^icut
itouch    chnget    "touch"
gktouch   init      itouch
ibits     chnget    "bits"
gkbits    init      2+ibits*14
irate     chnget    "rate"
gkrate    init      2000*22.05^irate
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisam     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE SAMPLES
gimar     ftgen     2, 0, 0, 1, "marimba.aif", 0, 0, 0
gibas     ftgen     3, 0, 0, 1, "pluckbas.aif", 0, 0, 0
giflu     ftgen     4, 0, 0, 1, "stoneflute.aif", 0, 0, 0
gisan     ftgen     5, 0, 0, 1, "santur1.aiff", 0, 0, 0
gibase    ftgen     6, 0, 4, -2, 264, 65, 455, 221.6 ; THE PITCH OF EACH SAMPLE, IN HZ

; ONE CONTROLLER: A KNOB ON THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    Control, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc               ; THE CC NUMBER OF THIS CONTROL
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then ; MIDI LEARN: THIS CONTROL IS WAITING
kcc       =         gkcc
          chnset    kcc, Scc
          chnset    k(1), "learn"
          endif
          if        gkcc == kcc then
          chnset    gkccval/127, Sname
          endif
          endif
kval      chnget    Sname
isv       chnget    Sname
kval      portk     kval, .03, isv    ; NO STEPS WHEN YOU TURN IT
          xout      kval
          endop

; READS A SAMPLE ONCE, FROM ANY PLACE, IN BOTH DIRECTIONS
          opcode    Play, a, kii
kratio, ifn, istart xin
ilen      =         ftlen(ifn)
idir      =         1-2*i(gkrev)
iphs      =         (idir > 0 ? istart : 1-istart)
aphs      phasor    kratio*idir*ftsr(ifn)/ilen, iphs
kt        line      0, 1, 1
kleft     =         (kt*kratio*ftsr(ifn)/ilen < 1-istart ? 1 : 0) ; STOP AT THE END
kleft     port      kleft, .004, 1
aout      table3    aphs*ilen, ifn
aout      =         aout*kleft
          xout      aout
          endop

; A LOOP WITH TWO READERS: WHILE ONE JUMPS, THE OTHER ONE SOUNDS
          opcode    Loop, a, kii
kratio, ifn, istart xin
ilen      =         ftlen(ifn)/ftsr(ifn) ; LENGTH IN SECONDS
klen      limit     gkllen, .005, ilen*.95
klst      limit     gklstart*ilen, 0, ilen-klen-.001
itrav     =         i(klst)-istart*ilen
itrav     =         (itrav < .001 ? .001 : itrav)
atrav     linseg    0, itrav*1000, 1000*itrav, 1, 1000*itrav
aplay     phasor    0
apos      init      0
kpos      init      0
kpos      =         kpos+kratio*ksmps/sr
kon       =         (kpos >= itrav ? 1 : 0)
kon       port      kon, .01
apre      interp    kpos
as1       table3    limit(apre+istart*ilen, 0, ilen)*ftsr(ifn), ifn
aph       phasor    kratio/klen
aph2      =         frac(aph+.5)
aw1       =         limit((1-abs(aph*2-1))/(gkxfade+.01), 0, 1)
aw2       =         limit((1-abs(aph2*2-1))/(gkxfade+.01), 0, 1)*gkxfade*2
al1       table3    (klst+aph*klen)*ftsr(ifn), ifn
al2       table3    (klst+aph2*klen)*ftsr(ifn), ifn
aloop     =         al1*aw1+al2*aw2
aout      =         as1*(1-kon)+aloop*kon
          xout      aout
          endop

; FEWER BITS AND FEWER SAMPLES
          opcode    Crush, a, a
ain       xin
kstep     =         2^(1-gkbits)
abit      =         floor(ain/kstep+.5)*kstep
atrig     mpulse    1, 1/gkrate
aout      samphold  abit, atrig
          xout      aout
          endop

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ism       =         i(gksmp)
ifn       table     ism, 1
ibase     table     ism, 6
          if        i(gktime) == 1 then
ilen      =         ftlen(ifn)/ftsr(ifn)
awalk     phasor    gkstr/ilen, i(gkstart)
asig      mincer    awalk*ilen, 1, kcps/ibase, ifn, 1, 2048, 8
          elseif    i(gkloop) == 1 then
asig      Loop      kcps/ibase, ifn, i(gkstart)
          else
asig      Play      kcps/ibase, ifn, i(gkstart)
          endif
ivel      =         iamp/.5
kcf       =         gkcut*(1-gktouch*(1-ivel)*.9) ; A SOFT TOUCH IS DARKER
asig      butterlp  asig, kcf
kenv      madsr     i(gkatt), .1, 1, i(gkrel)
gaL       =         gaL+asig*kenv*iamp
gaR       =         gaR+asig*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksmp      Control   "smp", 3
gksmp     =         int(ksmp*3+.5)
kstart    Control   "start", 4
gkstart   =         kstart*0.9
krev      Control   "rev", 5
gkrev     =         int(krev*1+.5)
kloop     Control   "loop", 6
gkloop    =         int(kloop*1+.5)
klstart   Control   "lstart", 7
gklstart  =         klstart*0.9
kllen     Control   "llen", 8
gkllen    =         0.01*100^kllen
kxfade    Control   "xfade", 9
gkxfade   =         kxfade*0.5
kstr      Control   "str", 10
gkstr     =         kstr*2
ktime     Control   "time", 12
gktime    =         int(ktime*1+.5)
katt      Control   "att", 13
gkatt     =         0.001*2000^katt
krel      Control   "rel", 14
gkrel     =         0.01*400^krel
kcut      Control   "cut", 15
gkcut     =         100*160^kcut
ktouch    Control   "touch", 16
gktouch   =         ktouch
kbits     Control   "bits", 17
gkbits    =         2+kbits*14
krate     Control   "rate", 18
gkrate    =         2000*22.05^krate
kcho      Control   "cho", 19
gkcho     =         kcho
kdel      Control   "del", 20
gkdel     =         kdel
kdtime    Control   "dtime", 21
gkdtime   =         30+kdtime*870
kroom     Control   "room", 22
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        Crush     gaL*gkvolume*gkvolume*2
aR        Crush     gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkroom
          outs      tanh(aL), tanh(aR)
gaL       =         0
gaR       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
