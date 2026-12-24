<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vibrato-to-fm.csd: From Vibrato to Sidebands
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                 ; Play Example
; MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkVibratoDepth init      0            ; Vibrato Depth, 0 to 2000
gkVibratoFreq init      0             ; Vibrato Rate (Hz.), 0 to 2000

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 129, 10, 1  ; A SINE WAVE (INTERPOLATING OSCILLATOR OPCODES ARE USED THEREFORE A SMALL TABLE SIZE (+1) CAN BE USED)
          instr     1
ifreq     =         300               ; FREQUENCY OF THE CARRIER
; VIBRATO DEPTH - GRADUALLY INCREASES - WHEN VIBRATO FREQUENCY IS HIGH (MORE THAN ABOUT 15 Hz), INCREASES IN VIBRATO DEPTH ARE PERCEIVED AS INCREASES IN THE STRENGTH AND NUMBERS OF THE SIDE BANDS, I.E. SPECTRAL RICHNESS/BRIGHTNESS OF THE TIMBRE
kVibratoDepth expseg    .001, (4), 30, (8), 1000, (25), 1000, (8), 3000
; VIBRATO FREQUENCY - GRADUALLY BUILDS, EVENTUALLY WE ARE NO LONGER ABLE TO PERCEIVE THE PITCH FLUCTUATIONS BUT INSTEAD HEAR 'SIDE BANDS'
kVibratoFreq expseg    2, (9), 7, (8), 350, (20), 1000, (8), 1000
; THE MODULATOR WAVEFORM IS CREATED
aVibrato  oscili    kVibratoDepth, kVibratoFreq, gisine
; THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM (aModulator) IS ADDED TO THE FREQUENCY OF THE CARRIER WAVEFORM
aSignal   oscili    0.2, ifreq + aVibrato, gisine
          outs      aSignal*4.3, aSignal*4.3
ktrig     metro     10                ; CREATE A REPEATING TRIGGER SIGNAL

          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
