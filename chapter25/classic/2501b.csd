<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2501b.csd: A Fly-By, with Doppler Shift and Distance
; Elijah Breder and David McIntyre. From The Csound Book, chapter 25. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2501              ; A BUZZING THING FLIES PAST YOU
iside     =         p5                ; HOW CLOSE IT COMES, IN METERS
kx        line      -p4, p3, p4       ; FROM THE LEFT TO THE RIGHT
kdist     =         sqrt(kx*kx+iside*iside)
kaz       =         taninv2(kx, iside)*57.29578 ; WHERE IT IS, IN DEGREES
kpulse    lfo       .3, 11
asrc      vco2      .3+kpulse*.3, 95
asrc      tone      asrc, 3000
; THE SOUND NEEDS TIME TO REACH YOU: THE CHANGING DELAY MAKES THE DOPPLER SHIFT
atime     interp    kdist/344
abuf      delayr    1
amoved    deltap3   atime
          delayw    asrc
afar      tone      amoved*5/(1+kdist), 12000/(1+kdist*.1) ; FAR SOUNDS ARE SOFT AND DULL
aleft, aright hrtfmove2 afar, kaz, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
arev      reverb    amoved*.015, 1.5
          outch     1, aleft+arev, 2, aright+arev
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  far  near
i 2501  0     7    60   2
i 2501  8     4    60   1
</CsScore>
</CsoundSynthesizer>
