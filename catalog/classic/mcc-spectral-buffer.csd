<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-spectral-buffer.csd: A Circular Spectral Buffer
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)
; http://iainmccurdy.org/csound.html

; FFT attribute tables
giFFTattributes1 ftgen     0, 0, 4, -2, 64, 32, 64, 1
giFFTattributes2 ftgen     0, 0, 4, -2, 128, 64, 128, 1
giFFTattributes3 ftgen     0, 0, 4, -2, 256, 128, 256, 1
giFFTattributes4 ftgen     0, 0, 4, -2, 512, 128, 512, 1
giFFTattributes5 ftgen     0, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes6 ftgen     0, 0, 4, -2, 2048, 512, 2048, 1
giFFTattributes7 ftgen     0, 0, 4, -2, 4096, 1024, 4096, 1
giFFTattributes8 ftgen     0, 0, 4, -2, 8192, 2048, 8192, 1

          opcode    pvsbuffer_module, akk, akkkkkkiiii
ain, kspeed, kbuflen, kscale, kfeedback, kmix, klev, iFFTsize, ioverlap, iwinsize, iwintype xin
kPhOffset =         0
ktrig     changed   kbuflen
ibuflen   init      1
kspeed    init      1
kscale    init      1
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
ibuflen   =         i(kbuflen)
iphasor   ftgen     0, 0, 65536, 7, 0, 65536, 1         ; WAVE SHAPE FOR A MOVING PHASE POINTER
aread     osciliktp kspeed/ibuflen, iphasor, kPhOffset  ; CREATE MOVING POINTER TO READ FROM BUFFER
kread     downsamp  aread
kread     =         kread * ibuflen
aFB       init      0
f_anal    pvsanal   ain+aFB, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
ibuffer, ktime pvsbuffer f_anal, ibuflen                ; BUFFER FSIG
          rireturn
khandle   init      ibuffer                             ; INITIALISE HANDLE TO BUFFER
f_buf     pvsbufread kread, khandle                     ; READ BUFFER
f_scale   pvscale   f_buf, kscale                       ; RESCALE FREQUENCIES
aresyn    pvsynth   f_scale                             ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aFB       dcblock2  aresyn * kfeedback                  ; CREATE FEEDBACK SIGNAL FOR NEXT PASS AND BLOCK DC OFFSET ACCUMULATION
amix      ntrpol    ain, aresyn, kmix                   ; CREATE DRY/WET MIX
          xout      amix*klev, ktime/ibuflen, kread/ibuflen
          endop

          instr     1
ainL      diskin2   "fox.wav", 1, 0, 1                  ; the live input
ainR      =         ainL
; ainL,ainR diskin "SynthPad.wav",1,0,1 ;USE FOR TESTING
kspeed    init      1                                   ; speed, 0 to 4
kbuflen   init      5                                   ; buflen, 0.1 to 20
ksemis    init      0                                   ; semis, -24 to 24
kcents    init      0                                   ; cents, -100 to 100
ksemis    init      0
kcents    init      0
kscale    =         semitone(ksemis)*cent(kcents)
kscale    init      1
kbuflen   init      1
kspeed    init      1
kmix      init      1                                   ; mix, 0 to 1
kfeedback init      0                                   ; FB, 0 to 1.5
klev      init      0.5                                 ; lev, 0 to 1
kmix      init      1
kfeedback init      0
klev      init      0.5

; SET FFT ATTRIBUTES
katt_table init      5                                  ; att_table, 1 to 8
katt_table init      5
ktrig     changed   katt_table
          if ktrig==1 then
          reinit    update
          endif
update:
iFFTsize  table     0, giFFTattributes1 + i(katt_table) - 1
ioverlap  table     1, giFFTattributes1 + i(katt_table) - 1
iwinsize  table     2, giFFTattributes1 + i(katt_table) - 1
iwintype  table     3, giFFTattributes1 + i(katt_table) - 1

aoutL, kwrite, kread pvsbuffer_module ainL, kspeed, kbuflen, kscale, kfeedback, kmix, klev, iFFTsize, ioverlap, iwinsize, iwintype
aoutR, k1, k1 pvsbuffer_module ainR, kspeed, kbuflen, kscale, kfeedback, kmix, klev, iFFTsize, ioverlap, iwinsize, iwintype
          outs      aoutL, aoutR

ktrig     metro     kr/(ksmps*2)
          if ktrig==1 then
Smsg      sprintfk  "size(%d, 3)", kwrite*490
          chnset    Smsg, "RecIndic"
Smsg      sprintfk  "size(%d, 3)", kread*490
          chnset    Smsg, "PlayIndic"
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0.1 36
</CsScore>
</CsoundSynthesizer>
