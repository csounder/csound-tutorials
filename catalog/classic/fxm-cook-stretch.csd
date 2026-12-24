<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-stretch.csd: Time Stretch with sndwarp
; Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                    ; Instrument #1 - play an audio file.

a1        diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1  ; Use the audio file defined in Table #1.
          outall    a1

          endin

          instr     2                                    ; Instrument #2 - time-stretch an audio file.

kamp      init      .198                                 ; Start at 1 second and end at 3.5 seconds.
ktimewarp line      1, p3, 3.5                           ; Playback at the normal speed.
kresample init      1                                    ; Use the audio file defined in Table #1.
ifn1      =         1
ibeg      =         0
iwsize    =         4410
irandw    =         882
ioverlap  =         15                                   ; Use Table #2 for the windowing function.
ifn2      =         2                                    ; Use the ktimewarp parameter as a "time" pointer.
itimemode =         1

a1        sndwarp   kamp, ktimewarp, kresample, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itimemode
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 1 "sa_BT_Fast_Satellite.wav" 0 4 0  ; GEN1
f 2 0 16384 9 0.5 1 0  ; GEN9

i 1 0   3.5  ; Play Instrument #1 for 3.5 seconds.
i 2 3.5 10.5  ; Play Instrument #2 for 7 seconds (time-stretched).
e
</CsScore>
</CsoundSynthesizer>
