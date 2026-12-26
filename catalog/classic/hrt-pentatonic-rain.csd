<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-pentatonic-rain.csd: Notes from a Scale
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10                            ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkTrigFreqMin init      5.008                     ; Trig frequency minimum, 0.01 to 20
gkTrigFreqMax init      5.008                     ; Trig frequency maximum, 0.01 to 20
gkscale   init      0                             ; Scale, 0 to 1: Pentatonic | Whole Tone
          endif
          endin

          instr     1                             ; THIS INSTRUMENT TRIGGERS NOTES IN INSTRUMENT 2 WITH A MINIMUM TIME GAP BETWEEN NOTES OF kmintim SECONDS
kTrigFreq randomi   gkTrigFreqMin, gkTrigFreqMax, 5 ; TRIGGER FREQUENCY - DEFINED RANDOMLY WITHIN THE GIVEN RANGE - FREQUENCY OF NEW RANDOM NUMBER OUTPUT=5Hz
ktrigger  metro     kTrigFreq                     ; CREATE A TRIGGER SIGNAL (MOMENTARY '1' IMPULSES) ACCORDING TO THE FLUCTUATING VARIABLE 'kTrigFreq'
; NOTE DURATIONS WILL BE DEFINED RANDOMLY:
; MIN | MAX | FREQUENCY
kdur      randomh   .1, 2, 5                      ; SAMPLE-AND-HOLD RANDOM NUMBER GENERATOR
; TRIGGER | MINTIM | MAXNUM | INSNUM | WHEN | KDUR
          schedkwhen ktrigger, 0, 0, 2, 0, kdur
          endin

          instr     2                             ; THIS IS THE SOUND PRODUCING INSTRUMENT - A SIMPLE SINE WAVE 'PING'
iamp      random    0.03, 0.5                     ; AMPLITUDES WILL BE RANDOM VALUES BETWEEN 1000 (VERY QUIET) AND 10000 (LOUD)
ipan      random    0, 1                          ; PAN VALUES WILL BE RANDOM VALUES BETWEEN 0 (LEFT SPEAKER) AND 1 (RIGHT SPEAKER)
ipchndx   random    0, 13                         ; A RANDOM INDEX VALUE IS DEFINED FOR EACH NEW NOTE.
; THIS INDEX WILL BE USED TO SELECT VALUES FROM THE 'SCALE' FUNCTION TABLE.
; THE MAXIMUM POSSIBLE VALUE SHOULD NOT EXCEED THE NUMBER OF VALUES (NOTES) DEFINED IN THE CORRESPONDING FUNCTION TABLE (SCALE).
ipch      table     ipchndx, 2+i(gkscale)         ; THE VARIABLE ipch WILL BE SELECTED FROM THE ipchndx VALUE IN FUNCTION TABLE 2
aenv      expseg    1, (p3), .001                 ; PERCUSSIVE-TYPE AMPLITUDE ENVELOPE
asig      oscil     iamp * aenv, cpspch(ipch), 1  ; GENERATE AN AUDIO SIGNAL ACCORDING TO THE WAVEFORM IN FUNCTION TABLE 1 - USE THE SELECTED PCH VALUE AND APPLY THE AMPLITUDE ENVELOPE AND RANDOM AMPLITUDE VALUE
          outs      asig * ipan, asig * (1-ipan)  ; SEND AUDIO TO OUTPUTS AND APPLY SIMPLE PANNING
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; SINE WAVE

; Table_no.|init_time|size|gen_number|values.1.. 2 3 4 5 6 7 8 9 10 11 12 13
f 2 0 64 -2 7 7.03 7.05 7.07 7.10 8 8.03 8.05 8.07 8.10 9  ; PENTATONIC SCALE - 2 OCTAVES
f 3 0 64 -2 7 7.02 7.04 7.06 7.08 7.10 8.00 8.02 8.04 8.06 8.08 8.10 9.00  ; WHOLE TONE SCALE - 2 OCTAVES
; Gen 2 offers us a means to store discrete values, defined value by value - in this case these values will be interpreted in the orchestra as pch format values
; If the gen routine number is given as a negative number then values won't be normalized (rescaled within the range -1 to 1)

i 10 0 36  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
