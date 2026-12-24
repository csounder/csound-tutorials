<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-myfile.csd: Oscillator, Envelope, ADSR
; The Csound Magazine. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         2
nchnls    =         2
0dbfs     =         1

          instr     1                   ; Instrument 1 begins here
aout      oscil     .854, 440, 1        ; An oscillator
          outs      aout, aout          ; Output the results to a stereo sound file
          endin                         ; Instrument 1 ends here

          instr     2                   ; Instrument 2 begins here
iamp      =         p4                  ; Amplitude
ifqc      =         p5                  ; Frequency
itabl1    =         p6                  ; Waveform Table
aout      oscil     iamp, ifqc, itabl1  ; An oscillator
          outs      aout, aout          ; Output the results to a stereo sound file
          endin                         ; Instrument 2 ends here

          instr     3                   ; Instrument 1 begins here
idur      =         p3                  ; Duration
iamp      =         p4                  ; Amplitude
ifqc      =         cpspch(p5)          ; Frequency
itabl1    =         p6                  ; Waveform

; ATTACK DECAY SUSTAIN RELEASE ENVELOPE

kamp      linseg    0, .1, 1, .2, .8, p3-.5, .8, .2, 0
aout      oscil     iamp, ifqc, itabl1  ; An oscillator
          outs      aout*kamp, aout*kamp ; Output the results to a stereo sound file
          endin                         ; Instrument 3 ends here
</CsInstruments>
<CsScore>
; SCORE

; Table# Start TableSize TableGenerator Parameter  Comment
f 1 0 16384 10 1  ; Sine

; Instrument# Start Duration
i 1 0 1

; Instrument#(p1) Start(p2) Duration(p3) Amplitude(p4) Frequency(p5) Table(p6)
i 2 1 1 .854 440 1

; Instr Sta Dur Amp  Freq Table
i 2     2   1   .171 330  1
i 2     3   1   .342 440  1
i 2     4   1   .513 600  1
i 2     5   1   .684 660  1

; Instr Sta Dur Amp  Freq Table
i 3     6   1   .684 8.00 1
i 3     +   .   .598 8.02 .
i 3     .   .   .513 8.04 .
i 3     .   .   .684 8.05 .
</CsScore>
</CsoundSynthesizer>
