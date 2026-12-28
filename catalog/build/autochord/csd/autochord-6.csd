<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; autochord-6.csd: Only when it is needed
; Step 6 of 9: Build an AutoChord. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "home"
          chnset    21, "cc_home"
          chnset    0, "mode"
          chnset    22, "cc_mode"
          chnset    0.333, "drop"
          chnset    24, "cc_drop"
          chnset    0.7, "bass"
          chnset    25, "cc_bass"
          chnset    0, "stay"
          chnset    26, "cc_stay"
          chnset    0.5, "color"
          chnset    27, "cc_color"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ihome     chnget    "home"
gkhome    init      int(ihome*11+.5)
imode     chnget    "mode"
gkmode    init      int(imode*7+.5)
idrop     chnget    "drop"
gkdrop    init      int(idrop*3+.5)
ibass     chnget    "bass"
gkbass    init      ibass
istay     chnget    "stay"
gkstay    init      int(istay*1+.5)
icolor    chnget    "color"
gkcolor   init      int(icolor*4+.5)

; THE FUNCTION TABLES
gimode    ftgen     20, 0, 64, -2, \
          0, 2, 4, 5, 7, 9, 11, 0, 0, 2, 3, 5, 7, 8, 10, 0, \
          0, 2, 3, 5, 7, 9, 10, 0, 0, 1, 3, 5, 7, 8, 10, 0, \
          0, 2, 4, 6, 7, 9, 11, 0, 0, 2, 4, 5, 7, 9, 10, 0, \
          0, 2, 3, 5, 7, 8, 11, 0, 0, 2, 3, 5, 7, 9, 11, 0 ; EIGHT MODES, IN HALF STEPS
giroot1   init      4                 ; THE ROOT OF THE LAST CHORD
giset     ftgen     21, 0, 32, -2, \
          1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, \
          0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; TRIAD, SEVENTH, NINTH: WHICH STEPS ABOVE THE ROOT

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

; FROM A KEY OF THE PIANO TO A STEP OF OUR KEY. A STRANGER BECOMES THE STEP BELOW
          opcode    ToStep, i, i
inote     xin
irel      =         inote-i(gkhome)
ioct      =         int(irel/12)
ipc       =         irel%12
istep     =         0
ix        =         1
          while     ix < 7 do
itone     table     i(gkmode)*8+ix, 20
istep     =         (itone <= ipc ? ix : istep)
ix        =         ix+1
          od
iout      =         ioct*7+istep
          xout      iout
          endop

; AND BACK: FROM A STEP TO A KEY OF THE PIANO
          opcode    ToKey, i, i
istep     xin
ioct      =         int(istep/7)
itone     table     i(gkmode)*8+istep%7, 20
ikey      =         i(gkhome)+ioct*12+itone
          xout      ikey
          endop

; ONE VOICE: A SMALL ELECTRIC PIANO
          opcode    Tine, a, ik
inote, kb xin
kf        =         cpsmidinn(inote)*semitone(kb*2)
kx        expseg    1, .25, .3, 2, .12, 1, .12
amod      poscil    kf*kx*.9, kf
a1        poscil    .8, kf+amod
a2        poscil    kx*.12, kf*4
aout      =         a1+a2
          xout      aout
          endop

; WHICH CHORD? THREE CANDIDATES: YOUR NOTE IS THE ROOT, THE THIRD OR THE FIFTH
          opcode    Choose, i, i
istep     xin
ibest     =         -100
iroot     =         istep
ix        =         0
          while     ix < 3 do
icand     =         istep-ix*2
imove     =         (icand-giroot1+700)%7 ; HOW MANY STEPS UP FROM THE LAST ROOT
ifit      =         (ix == 1 ? 1.6 : (ix == 2 ? 1.2 : 1)) ; A THIRD IS WORTH THE MOST
ik1       ToKey     icand
ik5       ToKey     icand+4
ifit      =         (ik5-ik1 == 6 ? ifit-1.5 : ifit) ; A DIMINISHED CHORD ONLY IF NOTHING ELSE WILL DO
igood     =         (imove == 3 ? 2 : (imove == 1 || imove == 5 ? 1.3 : (imove == 0 ? -.5 : .4))) ; A FOURTH UP IS THE STRONGEST STEP
iroot     =         (ifit+igood > ibest ? icand : iroot)
ibest     =         (ifit+igood > ibest ? ifit+igood : ibest)
ix        =         ix+1
          od
giroot1   =         iroot
          xout      iroot
          endop

; THE NEXT TONE OF THE CHORD BELOW A STEP
          opcode    Under, i, iii
ifrom, iroot, iset xin
istep     =         ifrom
ifound    =         0
          while     ifound == 0 do
istep     =         istep-1
ifound    table     iset*8+(istep-iroot+700)%7, 21
          od
          xout      istep
          endop

; DOES YOUR NOTE FIT INTO THE LAST CHORD?
          opcode    Fits, i, i
istep     xin
iup       =         (istep-giroot1+700)%7
iyes      =         (iup == 0 || iup == 2 || iup == 4 || iup == 6 ? 1 : 0)
          xout      iyes
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
istep     ToStep    inote
ifits     Fits      istep
          if        i(gkstay) == 1 && ifits == 1 then
iroot     =         giroot1            ; NO NEED FOR A NEW ONE
          else
iroot     Choose    istep
          endif
icol      =         i(gkcolor)
          if        icol < 3 then
is1       Under     istep, iroot, icol
is2       Under     is1, iroot, icol
is3       Under     is2, iroot, icol
          else
igap      =         (icol == 3 ? 3 : 1)
is1       =         istep-igap
is2       =         istep-igap*2
is3       =         istep-igap*3
          endif
idrop     =         (icol < 3 ? i(gkdrop) : 0)
is1       =         (idrop == 1 || idrop == 3 ? is1-7 : is1) ; SEVEN STEPS ARE ONE OCTAVE
is2       =         (idrop == 2 ? is2-7 : is2)
is3       =         (idrop == 3 ? is3-7 : is3)
i1        ToKey     is1
i2        ToKey     is2
i3        ToKey     is3
a0        Tine      inote, kbend
a1        Tine      i1, kbend
a2        Tine      i2, kbend
a3        Tine      i3, kbend
ib        ToKey     iroot%7+14
ab        Tine      ib, kbend
asum      =         a0+(a1+a2+a3)*.7+ab*i(gkbass)
aenv      madsr     .004, 1.6, .5, .25
gaL       =         gaL+asum*aenv*iamp*.3
gaR       =         gaR+asum*aenv*iamp*.3
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
khome     Control   "home", 3
gkhome    =         int(khome*11+.5)
kmode     Control   "mode", 4
gkmode    =         int(kmode*7+.5)
kdrop     Control   "drop", 6
gkdrop    =         int(kdrop*3+.5)
kbass     Control   "bass", 7
gkbass    =         kbass
kstay     Control   "stay", 8
gkstay    =         int(kstay*1+.5)
kcolor    Control   "color", 9
gkcolor   =         int(kcolor*4+.5)
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
