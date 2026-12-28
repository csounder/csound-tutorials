<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-paul-keys.csd: Paul Stretch on the Keys
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Paul Stretch on the Keys
; made for this library by Dr.B & Dr.C, December 2026
; after the algorithm of Nasca Octavian Paul (2006): take a long window of the sound,
; keep how loud each frequency is, throw the phases away, and take new ones by chance.

          seed      0
giSnd1    ftgen     1, 0, 0, 1, "celloop1.wav", 0, 0, 1
giSnd2    ftgen     2, 0, 0, 1, "hamlet.aif", 0, 0, 1
giSnd3    ftgen     3, 0, 0, 1, "drumsMlp.wav", 0, 0, 1
giSnd4    ftgen     4, 0, 0, 1, "altosax.aif", 0, 0, 1
giN       =         8192            ; the window: a fifth of a second
giHann    ftgen     0, 0, giN, 20, 2

          opcode    Smear, a, kkii  ; one stream of windows
kread, krate, isnd, ioff xin
kIn[]     init      giN
kOut[]    init      giN
kWin[]    init      giN
kWin      tab2array giHann
kidx      init      (ioff == 0 ? giN : giN / 2) / ksmps
          if kidx >= giN / ksmps then
kidx      =         0
kn        =         0
          while kn < giN do         ; take the window
kIn[kn]   =         table:k(kread + kn * krate, isnd, 0, 0, 1)
kn        +=        1
          od
kSpec[]   rfft      kIn * kWin
kMag[]    mags      kSpec
kPha[]    init      giN / 2 + 1
kn        =         0
          while kn <= giN / 2 do    ; new phases, by chance
kPha[kn]  =         random:k(-3.14159, 3.14159)
kn        +=        1
          od
kNew[]    pol2rect  kMag, kPha
kOut      rifft     kNew
kOut      =         kOut * kWin
          endif
aout      init      0
aout      =         0
kk        =         0
          while kk < ksmps do
          vaset     kOut[kidx * ksmps + kk], kk, aout
kk        +=        1
          od
kidx      +=        1
          xout      aout
          endop

          instr     1
icps      =         p4              ; Pitch: 261.63 is the pitch of the recording
iamp      =         p5              ; Loudness
isnd      =         p6              ; Sound, 1 to 4: cello | voice | drums | saxophone
kslow     init      20              ; How many times slower, 1 to 200
ktone     init      6000            ; Tone, 200 to 12000
kpos      init      0
kpos      =         (kpos + ksmps / kslow) % ftlen(isnd)
aL        Smear     kpos, icps / 261.6256, isnd, 0
aR        Smear     kpos, icps / 261.6256, isnd, giN / 2
aL        butterlp  aL, ktone
aR        butterlp  aR, ktone
aenv      linsegr   0, .4, 1, 1.5, 0
          outs      (aL * aenv * iamp * 2)*.88, (aR * aenv * iamp * 2)*.88
          endin
</CsInstruments>
<CsScore>
i 1 0  14 261.63 .8 1
i 1 5  9  130.81 .7 1
i 1 15 10 261.63 .8 2
e
</CsScore>
</CsoundSynthesizer>
