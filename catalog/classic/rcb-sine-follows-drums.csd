<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-sine-follows-drums.csd: A Sine Wave Follows a Drum Loop
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        soundin   "dl_break1.aif"
          outall    a1*.71
          endin

; Instrument #2 - have another waveform follow the WAV file.
          instr     2
; Follow the WAV file.
as        soundin   "dl_break1.aif"
af        follow    as, 0.01

; Use a sine waveform.
as        oscil     4000, 440, 1
; Have it use the amplitude of the followed WAV file.
a1        balance   as, af

          outall    a1*.71
          endin

; follow.orc
</CsInstruments>
<CsScore>
f 1 0 32768 10 1

i 1 0 4
i 2 5 4
e
</CsScore>
</CsoundSynthesizer>
