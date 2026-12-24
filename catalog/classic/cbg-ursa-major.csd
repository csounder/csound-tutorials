<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-ursa-major.csd: Multitap Space Station
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0                                           ; this line ensures that certain random number generators will be seeded from the system clock each time Csound is run, ensuring that the results will be different each time.

          opcode    ListenerTaps, a, kkiip                      ; define the form of the user defined opcode
kSize, kDecay, iMaxDelay, iNLisTaps, iCount xin                 ; read the input variables
iTime     =         (iCount/iNLisTaps) * iMaxDelay              ; spread the taps evenly across the delay range
iTime     +=        random:i(-iMaxDelay/iNLisTaps, iMaxDelay/iNLisTaps) * 0.5 ; add some randomness to the delay time of each tap
iTime     limit     iTime, 1/kr, iMaxDelay                      ; limit the delay times in case the randomness caused any to exceed the buffer.
aTap      deltapi   iTime*kSize                                 ; tap the delay buffer, scale according to the 'Size' control.
aTap      *=        ampdbfs((iCount/iNLisTaps)* kDecay)         ; scale the amplitude of each tap. Later taps will be quieter.
          if (iCount < iNLisTaps) then                          ; conditionally call the UDO again
aMix      ListenerTaps kSize, kDecay, iMaxDelay, iNLisTaps, iCount+1 ; call the UDO again and increment the counter (iCount)
          endif
          xout      aTap + aMix                                 ; send audio back to caller instrument , both the audio from the first layer mixed with all subsequent layers
          endop

          opcode    FeedbackTaps, a, kkiip                      ; define the form of the user defined opcode
kSize, kModulation, iMaxDelay, iNFBTaps, iCount xin             ; read the input variables

; aTime rspline     0.08, iMaxDelay-0.08, 0.4, 0.8
; aTime limit      aTime, 1/kr, iMaxDelay
kRate     rspline   kModulation, kModulation*2, 0.2, 0.5        ; rate of change of the random fucntion in the next line
aTime     randomi   0, iMaxDelay, kRate, 1                      ; a random function (linear segments) defines the delay tap position (time)
aTap      deltapi   aTime*kSize                                 ; tap the delay buffer, scale according to the 'Size' control.
          if (iCount < iNFBTaps) then                           ; conditionally call the UDO again
aMix      FeedbackTaps kSize, kModulation, iMaxDelay, iNFBTaps, iCount+1 ; call the UDO again and increment the counter (iCount)
          endif
          xout      aTap + aMix                                 ; send audio back to caller instrument
          endop

          instr     1

; retrigger a sample periodically

aInL      diskin2   "fox.wav", 1, 0, 1                          ; the live input
aInR      =         aInL

iNLisTaps =         8                                           ; number of listener taps (stationary)
iNFBTaps  =         15                                          ; number of feedback taps (modulated)

iMaxDelay =         0.255
kCF       init      10000                                       ; Damping, 500 to 15000
kFBRatio  =         0.85                                        ; FBRatio, 0 to 1
kFBRatio  *=        0.4
kPortTime linseg    0, 0.01, 0.05
kSize     =         0.5                                         ; Size, 0.1 to 1
kSize     portk     kSize, kPortTime
kDecay    init      24                                          ; Decay, 0 to 24
kModulation init      1                                         ; Modulation, 0.1 to 10

aInLFilt  buthp     aInL, 200
aInLFilt  butlp     aInLFilt, 8000

aInRFilt  buthp     aInR, 200
aInRFilt  butlp     aInRFilt, 8000

aBuf      delayr    iMaxDelay
aLisL     ListenerTaps kSize, -kDecay, iMaxDelay, iNLisTaps
aFBL      FeedbackTaps kSize, kModulation, iMaxDelay, iNLisTaps
aFBL      dcblock2  aFBL
aFBL      clip      aFBL, 0, 0.9
aFBL      tone      aFBL, kCF
          delayw    aInLFilt + ( (aFBL/(iNFBTaps^0.02)) * kFBRatio )

aBuf      delayr    iMaxDelay
aLisR     ListenerTaps kSize, -kDecay, iMaxDelay, iNLisTaps
aFBR      FeedbackTaps kSize, kModulation, iMaxDelay, iNLisTaps
aFBR      dcblock2  aFBR
aFBR      clip      aFBR, 0, 0.9
aFBR      tone      aFBR, kCF
          delayw    aInRFilt + ( (aFBR/(iNFBTaps^0.02)) * kFBRatio )

kDryWet   init      0.7                                         ; DryWet, 0 to 1
aMixL     ntrpol    aInL, (aLisL*0.3), kDryWet
aMixR     ntrpol    aInR, (aLisR*0.3), kDryWet

          outs      aMixL*2.1, aMixR*2.1

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
