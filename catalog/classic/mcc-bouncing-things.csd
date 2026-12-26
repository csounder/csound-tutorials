<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bouncing-things.csd: Something Falls and Bounces
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTabSize =         4096

gitimes   ftgen     1, 0, giTabSize, -16, 1, giTabSize, 0, 0
gitrans   ftgen     2, 0, giTabSize, -16, 0, giTabSize, 0, 0
gifilter  ftgen     3, 0, giTabSize, -16, 14, giTabSize, 0, 4
giamp     ftgen     4, 0, giTabSize, -16, 1, giTabSize, 0, 0.5
giElementAmp ftgen     5, 0, giTabSize, -16, 1, giTabSize, 0, 0.5

gisine    ftgen     6, 0, 4096, 10, 1

gichans   init      0
giReady   init      0
gSfilepath init      ""

          instr     1
gkGestureTrigger init      0      ; Main: Trigger
gkdur     init      4             ; Main: Duration, 0.1 to 20
gkinput   init      2             ; Main: Input, 1 to 6: Sample | Sine | Saw | Square | Tri | Noise
gkFiltType init      1            ; Main: Filter type, 1 to 5: Lowpass | Bandpass | Reson | Highpass | Moogladder

gkbandwidth init      0.1         ; Main: Bandwidth, 0.05 to 2

gkTimeS   init      0.5           ; Time: Start, 0.01 to 1
gkTimeC   init      -0.4          ; Time: Curve, -40 to 40
gkTimeE   init      0.05          ; Time: End, 0.01 to 1

gkTransS  init      0             ; Transpose: Start, -48 to 48
gkTransC  init      0             ; Transpose: Curve, -40 to 40
gkTransE  init      0             ; Transpose: End, -48 to 48

gkFilterS init      14            ; Filter: Start, 4 to 14
gkFilterC init      -2            ; Filter: Curve, -40 to 40
gkFilterE init      5             ; Filter: End, 4 to 14

gkAmpS    init      1             ; Amplitude: Start, 0 to 1
gkAmpC    init      0             ; Amplitude: Curve, -40 to 40
gkAmpE    init      0.5           ; Amplitude: End, 0 to 1

gkElementAmpS init      1         ; Element amplitude: Start, 0 to 1
gkElementAmpC init      0         ; Element amplitude: Curve, -40 to 40
gkElementAmpE init      1         ; Element amplitude: End, 0 to 1

gSfilepath =         ""           ; filename
kNewFileTrg changed   gSfilepath  ; if a new file is loaded generate a trigger
          if kNewFileTrg==1 then  ; if a new file has been loaded...
          event     "i", 99, 0, 0 ; call instrument to update sample storage function table
          endif

ktrig     changed   gkTimeS, gkTimeE, gkTimeC
          if ktrig==1 then
          reinit    UPDATE
UPDATE:
gitimes   ftgen     1, 0, giTabSize, -16, i(gkTimeS), giTabSize, i(gkTimeC), i(gkTimeE)
          rireturn
          chnset    "tablenumber(1)", "table1"
          endif

ktrig     changed   gkTransS, gkTransE, gkTransC
          if ktrig==1 then
          reinit    UPDATE2
UPDATE2:
gitrans   ftgen     2, 0, giTabSize, -16, i(gkTransS), giTabSize, i(gkTransC), i(gkTransE)
          rireturn
          chnset    "tablenumber(2)", "table2"
          endif

ktrig     changed   gkFilterS, gkFilterE, gkFilterC
          if ktrig==1 then
          reinit    UPDATE3
UPDATE3:
gifilter  ftgen     3, 0, giTabSize, -16, i(gkFilterS), giTabSize, i(gkFilterC), i(gkFilterE)
          rireturn
          chnset    "tablenumber(3)", "table3"
          endif

ktrig     changed   gkAmpS, gkAmpE, gkAmpC
          if ktrig==1 then
          reinit    UPDATE4
UPDATE4:
giamp     ftgen     4, 0, giTabSize, -16, i(gkAmpS), giTabSize, i(gkAmpC), i(gkAmpE)
          rireturn
          chnset    "tablenumber(4)", "table4"
          endif

ktrig     changed   gkElementAmpS, gkElementAmpE, gkElementAmpC
          if ktrig==1 then
          reinit    UPDATE5
UPDATE5:
giElementAmp ftgen     5, 0, giTabSize, -16, i(gkElementAmpS), 4096, i(gkElementAmpC), i(gkElementAmpE)
          rireturn
          chnset    "tablenumber(5)", "table5"
          endif

          if changed(gkGestureTrigger)==1 then
          event     "i", 3, 0, gkdur, 60
          endif
          endin

          instr     2
inum      =         p4
ivel      =         0+p5*(1-(0))/127
          event_i   "i", 3, 0, i(gkdur)*ivel, inum
          endin

          instr     3             ; TRIGGERS GESTURE
iInSkip   =         (i(gkdur)-p3)/i(gkdur)
iOffset   =         p4-60
itrans    tablei    0, gitrans, 1
ifilter   tablei    0, gifilter, 1
iamp      tablei    0, giamp, 1
itime     tablei    1, gitimes
kphase    line      0, p3, 1
ktime     table     kphase+iInSkip, gitimes, 1
ktrans    table     kphase+iInSkip, gitrans, 1
kfilter   table     kphase, gifilter, 1
kamp      table     kphase+iInSkip, giamp, 1

ktrig     metro     1/ktime
          schedkwhen ktrig, 0, 0, 4, 0, 0.01, ktrans+iOffset, kfilter, kamp

          endin

          instr     4             ; INDIVIDUAL IMPULSE SOUNDS
          if giReady==1||i(gkinput)!=1 then ; i.e. if a file has been loaded
          if i(gkinput)==1 then
ifn       =         101
iNChans   =         ftchnls(ifn)
imlt      =         semitone(p4)
p3        =         ftlen(ifn)/(sr*imlt)
          else
p3        =         0.1
          endif
icf       =         cpsoct(p5)
aline     line      0, p3, 1
aenv      tablei    aline, giElementAmp, 1
ilevel    =         p6
; iFiltType =  i(gkFiltType)
          if iNChans==1||i(gkinput)!=1 then
          if i(gkinput)==1 then
asig      loscil3   ilevel, imlt, ifn, 1
          elseif i(gkinput)==2 then
aenv2     linseg    0, 0.005, 1, p3-0.005, 0
asig      poscil    aenv2*ilevel*0.2, cpsmidinn(p4+60), gisine
          elseif i(gkinput)==3 then
kenv2     linseg    0, 0.005, 1, p3-0.005, 0
asig      vco2      kenv2*ilevel*0.2, cpsmidinn(p4+60), 0
          elseif i(gkinput)==4 then
kenv2     linseg    0, 0.005, 1, p3-0.005, 0
asig      vco2      kenv2*ilevel*0.2, cpsmidinn(p4+60), 2, 0.5
          elseif i(gkinput)==5 then
kenv2     linseg    0, 0.005, 1, p3-0.005, 0
asig      vco2      kenv2*ilevel*0.2, cpsmidinn(p4+60), 4, 0.5
          elseif i(gkinput)==6 then
kenv      linseg    0, 0.005, 1, p3-0.005, 0
asig      pinkish   kenv2*ilevel
          endif
; asig  poscil3  ilevel,imlt,ifn
          if i(gkFiltType)==1 then
asig      butlp     asig, icf
          elseif i(gkFiltType)==2 then
asig      butbp     asig, icf, icf*i(gkbandwidth)
          elseif i(gkFiltType)==3 then
asig      reson     asig, icf, icf*i(gkbandwidth), 1
          elseif i(gkFiltType)==4 then
asig      buthp     asig, icf
          elseif i(gkFiltType)==5 then
asig      moogladder asig, icf, i(gkbandwidth)*0.49
          endif
asig      =         asig * aenv
          outs      asig*3.1, asig*3.1
          elseif iNChans==2 then
aL, aR    loscil3   ilevel, imlt, ifn, 1
          if i(gkFiltType)==1 then
aL        butlp     aL, icf
aR        butlp     aR, icf
          elseif i(gkFiltType)==2 then
aL        butbp     aL, icf, icf*i(gkbandwidth)
aR        butbp     aR, icf, icf*i(gkbandwidth)
          elseif i(gkFiltType)==3 then
aL        reson     aL, icf, icf*i(gkbandwidth), 1
aR        reson     aR, icf, icf*i(gkbandwidth), 1
          elseif i(gkFiltType)==4 then
aL        buthp     aL, icf
aR        buthp     aR, icf
          elseif i(gkFiltType)==5 then
aL        moogladder aL, icf, i(gkbandwidth)*0.49
aR        moogladder aR, icf, i(gkbandwidth)*0.49
          endif
aL        =         aL * aenv
aR        =         aR * aenv
          outs      aL*3.1, aR*3.1
          endif
          endif
          endin

          instr     99            ; load sound file
gitable   ftgen     101, 0, 0, 1, gSfilepath, 0, 0, 0 ; load sound file into a GEN 01 function table
gichans   filenchnls gSfilepath   ; derive the number of channels (mono=1,stereo=2) in the sound file
giReady   =         1             ; if no string has yet been loaded giReady will be zero
          endin
</CsInstruments>
<CsScore>
i 1 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
