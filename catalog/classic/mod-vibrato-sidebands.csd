<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-vibrato-sidebands.csd: From Vibrato to Sidebands
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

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
          if ktrig==1 then

          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
