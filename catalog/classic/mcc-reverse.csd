<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-reverse.csd: Backwards, Live
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)
; http://iainmccurdy.org/csound.html

          opcode    Reverse, a, aKkkk                   ; nb. CAPITAL K CREATE A K-RATE VARIABLE THAT HAS A USEFUL VALUE ALSO AT I-TIME
ain, ktime, kreverse, kforward, klink xin               ; READ IN INPUT ARGUMENTS
; four windowing envelopes. An appropriate one will be chosen based on the reversed chunk duration
ienv1     ftgenonce 0, 0, 131072, 7, 0, 1024, 1, 131072-(1024*2), 1, 1024, 0 ; for longest chunk times
ienv2     ftgenonce 0, 0, 131072, 7, 0, 4096, 1, 131072-(4096*2), 1, 4096, 0
ienv3     ftgenonce 0, 0, 131072, 7, 0, 16384, 1, 131072-(16384*2), 1, 16384, 0
ienv4     ftgenonce 0, 0, 131072, 7, 0, 32768, 1, 131072-(32768*2), 1, 32768, 0 ; for shortest chunk times

atime     interp    ktime                               ; INTERPOLATE TO CREATE A-RATE VERSION OF K-TIME

iratio    =         octave(1)

ktrig     trigger   klink, 0.5, 0                       ; if 'Link L&R' is turned on restart delay time phasors to ensure sync between the two channels
          if ktrig=1 then
          reinit    RESTART_PHASOR
          endif
RESTART_PHASOR:
aptr      phasor    (2/ktime)                           ; CREATE A MOVING PHASOR THAT WITH BE USED TO TAP THE DELAY BUFFER
          rireturn
          if ktime<0.2 then                             ; IF CHUNK TIME IS LESS THAN 0.2... (VERY SHORT)
aenv      table3    aptr, ienv4, 1                      ; CREATE AMPLITUDE ENVELOPE
          elseif ktime<0.4 then
aenv      table3    aptr, ienv3, 1
          elseif ktime<2 then
aenv      table3    aptr, ienv2, 1
          else                                          ; other longest bracket of delay times
aenv      table3    aptr, ienv1, 1
          endif
aptr      =         aptr*atime                          ; SCALE PHASOR ACCORDING TO THE LENGTH OF THE DELAY TIME CHOSEN BY THE USER

abuffer   delayr    4                                   ; + 0.01 ;CREATE A DELAY BUFFER
abwd      deltap3   aptr                                ; READ AUDIO FROM A TAP WITHIN THE DELAY BUFFER
afwd      deltap3   atime                               ; FORWARD DELAY
          delayw    ain                                 ; WRITE AUDIO INTO DELAY BUFFER

; rireturn    ;RETURN FROM REINITIALISATION PASS
          xout      abwd*aenv*kreverse+(afwd*kforward)  ; SEND AUDIO BACK TO CALLER INSTRUMENT. APPLY AMPLITUDE ENVELOPE TO PREVENT CLICKS.
          endop

          instr     1
ktimeL    init      1                                   ; Time L, 0.01 to 4
ktimeR    init      1                                   ; Time R, 0.01 to 4
kspread   =         1                                   ; Spread, 0 to 1
kmix      init      1                                   ; Mix, 0 to 1
klevel    init      1                                   ; Level, 0 to 1
kreverse  init      1                                   ; Reverse
kforward  init      0                                   ; Forward
kTMod     init      0                                   ; Time modulation
kPMod     init      0                                   ; Pan modulation

; LINK
klink     init      0                                   ; Link L&R
          if klink=1&&kTMod=0 then
ktrigL    changed   ktimeL, klink
ktrigR    changed   ktimeR
          if ktrigL=1 then
          chnset    ktimeL, "timeR"
          elseif ktrigR=1 then
          chnset    ktimeR, "timeL"
          endif
          endif

a1        diskin2   "fox.wav", 1, 0, 1                  ; the live input
a2        =         a1

          if kTMod=1 then                               ; if time modulation is selected....
          if klink=0 then                               ; and if 'link L&R' is off...
ktime1    rspline   ktimeL, ktimeR, 0.2, 1              ; generate delay time value: random spline between ktimeL and ktimeR
ktime2    rspline   ktimeL, ktimeR, 0.2, 1
ktimeL    limit     ktime1, 0.01, 4                     ; assign to delay time variable and limit to prevent out of range values (possible with rspline)
ktimeR    limit     ktime2, 0.01, 4
          else
ktime     rspline   ktimeL, ktimeR, 0.2, 1
ktimeL    limit     ktime, 0.01, 4
ktimeR    =         ktimeL                              ; right channel delay the same as left
          endif
          endif

arev1     Reverse   a1, ktimeL, kreverse, kforward, klink ; call UDO
arev2     Reverse   a2, ktimeR, kreverse, kforward, klink

          if kPMod=1 then                               ; if panning modulation is on...
kpan      rspline   0, 1, 0.2, 1                        ; pan position generated as a random spline
ap1       =         (arev1*kpan)     + (arev2*(1-kpan)) ; create new left channel
ap2       =         (arev1*(1-kpan)) + (arev2*kpan)     ; create new right channel
arev1     =         ap1                                 ; reassign left channel to new left channel
arev2     =         ap2                                 ; reassign right channel to new right channel
          endif

a1        ntrpol    a1, arev1, kmix                     ; dry/wet mix
a2        ntrpol    a2, arev2, kmix
a1        =         a1 * klevel                         ; apply level control
a2        =         a2 * klevel
kspread   scale     kspread, 1, 0.5                     ; rescale from range 0 - 1 to 0.5 - 1
aL        sum       a1*kspread, a2*(1-kspread)          ; create stereo mix according to Spread control
aR        sum       a2*kspread, a1*(1-kspread)          ; create stereo mix according to Spread control
          outs      aL*.85, aR*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
