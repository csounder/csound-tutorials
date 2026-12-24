<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-stretch-tenth.csd: Ten Times Slower
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; we load a sound file into a buffer
giFox     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 1

          instr     time_stretch

; we use the opcode pvstanal to read the sound in the buffer
; this will create an f-signal
kTimescale =         0.1
; uncomment the next line to see the potential
; kTimescale randomi -1, 1, 1, 3
fSound    pvstanal  kTimescale, 1, 1, giFox

; then we go simply back to time domain
aOut      pvsynth   fSound

; output
          outs      aOut, aOut

          endin
</CsInstruments>
<CsScore>
i "time_stretch" 0 40
</CsScore>
</CsoundSynthesizer>
