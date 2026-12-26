<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-buffer-freeze.csd: Freeze a Moment
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

giDispBuffer ftgen     1, 0, -600, 2, 0                       ; define live audio buffer table for display. It makes sense if this corresponds to the display size in pixels.
giAudBuffer ftgen     2, 0, 2^18, 10, 0                       ; define live audio buffer table

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1                        ; the live input
aR        =         aL
kfreeze   lfo       1, .4, 3                                  ; the freeze button goes on and off by itself

koffset   init      0
kInGain   init      1                                         ; Input gain, 0 to 8
aL        *=        kInGain
aR        *=        kInGain
kDryGain  init      1                                         ; Dry gain, 0 to 8
kFreezeGain init      1                                       ; Freeze gain, 0 to 8

          if kfreeze==0 then                                  ; if writing to table mode...

; write audio to table
aptr      phasor    sr/ftlen(giAudBuffer)
          tablew    aL, aptr, giAudBuffer, 1

koffset   downsamp  aptr                                      ; amount of offset added to freeze read pointer (NB. audio buffer does not scroll)

          if metro(sr*ftlen(giDispBuffer)/ftlen(giAudBuffer))==1 then ; update according to size of display table and size of audio buffer
          tablew    k(aL), ftlen(giDispBuffer), giDispBuffer  ; write current audio sample value (as a downsampled krate value) to table

; SHUNT ENTIRE TABLE CONTENTS ONE STEP TO THE RIGHT
kcount    =         0
loop:
kval      table     kcount+1, giDispBuffer
          tablew    kval, kcount, giDispBuffer
          loop_lt   kcount, 1, ftlen(giDispBuffer), loop

          chnset    "tablenumber(1)", "table"                 ; update table display

          endif
          outs      (aL*kDryGain)*.85, (aR*kDryGain)*.85

          else                                                ; otherwise freeze/read mode

kptr      =         1                                         ; Pointer, 0 to 1
kporttime linseg    0, 0.001, 0.01
kptr      portk     kptr, kporttime
kptr      wrap      kptr+koffset, 0, 1
asig      mincer    a(kptr*(ftlen(giAudBuffer)/sr)), 1, 1, giAudBuffer, 0, 1024
          outs      (asig*kFreezeGain)*.85, (asig*kFreezeGain)*.85

          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
