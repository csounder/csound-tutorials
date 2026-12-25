<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-six-impacts.csd: Hammer and Object, Six Times
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Rory Walsh - 2017
; Simple modal impact instrument using the "mode" opcode.

          instr     PLAYsOUND
kGain     init      0.5  ; gain, 0 to 1

iDur      init      p3
iFreq11   init      p4
iFreq12   init      p5
iQ11      init      p6
iQ12      init      p7
iAmp      init      p8
iFreq21   init      p9
iFreq22   init      p10
iQ21      init      p11
iQ22      init      p12

; mpulse generate a pulse signal which we
; use to excite the modal filter
aShock    mpulse    1, 0
aExc1     mode      aShock, iFreq11, iQ11
aExc1     =         aExc1*iAmp
aExc2     mode      aShock, iFreq12, iQ12
aExc2     =         aExc2*iAmp
aExc      =         (aExc1+aExc2)/2

; the output from the first two mode
; filters are not fed to the next two
aRes1     mode      aExc, iFreq21, iQ21
aRes2     mode      aExc, iFreq22, iQ22
aRes      =         (aRes1+aRes2)/2

; output
          outs      ((aExc+aRes))*.36, ((aExc+aRes))*.36

; create unique file name for recorded

          endin
</CsInstruments>
<CsScore>
; the hammer: two frequencies and their Q; the level; the object: two frequencies and their Q
i "PLAYsOUND" 0    5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 2    5 80   188  8    3   .5 440 888 500 420
i "PLAYsOUND" 4    5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 6    5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 8    5 1000 1800 1000 720 .5 440 882 500 500
i "PLAYsOUND" 10   5 1000 1800 1000 850 .5 440 630 60  53
i "PLAYsOUND" 12.0 5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 12.3 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 12.6 5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 12.9 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 13.2 5 1000 3000 12   8   .5 440 888 500 420
i "PLAYsOUND" 13.5 5 1000 3000 12   8   .5 440 630 60  53
i "PLAYsOUND" 13.8 5 80   180  8    3   .5 440 630 60  53
i "PLAYsOUND" 14.1 5 1000 1800 1000 850 .5 440 630 60  53
i "PLAYsOUND" 14.4 5 1000 1800 1000 720 .5 440 882 500 500
e 20
</CsScore>
</CsoundSynthesizer>
