<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-stuck-buffer.csd: A Computer That Hangs
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gibufferL ftgen     0, 0, 131072, 2, 0         ; buffer tables
gibufferR ftgen     0, 0, 131072, 2, 0

          instr     1

; aInL,aInR diskin "ClassicalGuitar.wav",1,0,1 ; for testing
; aL diskin "MFEM.wav",1,0,1 ; for testing
; aR = aL
aInL      diskin2   "fox.wav", 1, 0, 1         ; the live input
aInR      =         aInL

kporttime linseg    0, 0.01, 0.05              ; portamento time
kthresh   =         0.4                        ; Threshold, 0 to 1
khold     init      0                          ; Hold
kthresh   +=        khold                      ; add hold value to threshold value
kFreqMin  init      0.5                        ; Frequency minimum, 0.1 to 100
kFreqMax  init      4                          ; Frequency maximum, 0.1 to 100
kSizeMin  =         10                         ; Size minimum, 2 to 16
kSizeMax  =         14                         ; Size maximum, 2 to 16
kinteger  init      0                          ; Integerise
kTransMin =         0                          ; Transposition minimum, -7 to 7
kTransMax =         0                          ; Transposition maximum, -7 to 7
kinterp   init      2                          ; Interpolation, 1 to 3: No Interp. | Linear | Cubic
kPanWidth init      0                          ; Width, 0 to 1
kmix      init      0.5                        ; Mix, 0 to 1
klevel    init      1                          ; Level, 0 to 1

kwet      limit     kmix*2, 0, 1
kdry      limit     2-(kmix*2), 0, 1

kSizeMin  portk     kSizeMin, kporttime        ; smooth changes to widgets
kSizeMax  portk     kSizeMax, kporttime
kTransMin portk     kTransMin, kporttime
kTransMax portk     kTransMax, kporttime

krate     randomh   kFreqMin, kFreqMax, 1      ; rate of generation of random values
kTestVal  randomh   0, 1, krate                ; generate a random value for testing

ktrig     trigger   kTestVal, kthresh, 1       ; if we are exiting a stuck buffer event, generate a trigger (i.e. new buffer sizes are only generated when a stuck buffer becomes unstuck)
ksize     trandom   ktrig, kSizeMin, kSizeMax  ; generate a new buffer size when a stuck buffer unsticks

kpan      trandom   ktrig, 0.5-(kPanWidth*0.5), 0.5+(kPanWidth*0.5) ; generate a random pan value when triggered
ktrans    trandom   ktrig, kTransMin, kTransMax ; generate a random transposition value when triggered

          if kinteger==1 then                  ; if 'INTEGERISE' is on...
kfrac     =         frac(kSizeMin)             ; remember fractional value of Size.Min.
ksize     =         int(ksize)+kfrac
ktrans    =         int(ktrans)
          endif

ksize     limit     ksize, kSizeMin, kSizeMax  ; limit buffer size value
          if kinterp==1 then
ksize     =         int(2 ^ ksize)             ; create power of two value (integer)
          else
ksize     =         2 ^ ksize                  ; create power of two value
          endif

ktrans    limit     ktrans, kTransMin, kTransMax ; limit transposition

; write to buffer

          if kTestVal>=kthresh then            ; normal
kPhsFrq   =         sr/ksize
          else
kPhsFrq   =         (sr*octave(ktrans))/ksize
          endif

aphsr     phasor    kPhsFrq                    ; create a moving phasor
aphsr     =         aphsr * ksize              ; rescale scope of phasor according to buffer size

          if kTestVal>=kthresh then            ; normal
          tablew    aInL, aphsr, gibufferL     ; write to buffer
          tablew    aInR, aphsr, gibufferR
          else                                 ; stuck buffer
          if kinterp==1 then                   ; choose interpolation method:
aL        table     aphsr, gibufferL           ; none
aR        table     aphsr, gibufferR
          elseif kinterp==2 then               ; linear
aL        tablei    aphsr, gibufferL
aR        tablei    aphsr, gibufferR
          else                                 ; cubic
aL        table3    aphsr, gibufferL
aR        table3    aphsr, gibufferR
          endif
aL        =         aL * kpan * kwet           ; pan audio
aR        =         aR * (1-kpan) * kwet
          endif

aL        sum       aL*kwet, aInL*kdry
aR        sum       aR*kwet, aInR*kdry

          outs      (aL*klevel)*.82, (aR*klevel)*.82
aL        =         0
aR        =         0

          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
