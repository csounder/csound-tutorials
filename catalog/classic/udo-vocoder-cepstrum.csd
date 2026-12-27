<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-vocoder-cepstrum.csd: A Synthesizer Speaks
; Ffanci Silvain. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_vocoder, a, aakkki
acarrier, amodulator, kbands, kompress, kbypass, ifftsize xin
          if kbypass == 0 then          ; Only process the signal if not bypassed
          if kompress == 1 then         ; Only use the compressor if ratio is not 1
acompmod  =         amodulator
          else                          ; Compress and apply makeup gain
acompmod  compress  amodulator, amodulator, 8, 48, 60, kompress, 0.0001, 0.35, 0.01
acompmod  =         acompmod * 2.2 * kompress
          endif
; FFT analyse the input signals
fmodulator pvsanal   acompmod, ifftsize, ifftsize/4, ifftsize, 1
fcarrier  pvsanal   acarrier, ifftsize, ifftsize/4, ifftsize, 1
fvoc      pvsvoc    fmodulator, fcarrier, 1, 1, kbands
aout      pvsynth   fvoc
; Delay the original audio voice input by the size of the fft, so
; it alligns with the processed signal
abuf      delayr    0.1
adel      deltapn   ifftsize
          delayw    acompmod
aout      balance   aout, adel          ; adapt the volume of the vocoder output
          kgoto Output
          else                          ; Output the origina signal, because we're bypassed
aout      =         amodulator
          kgoto Output
          endif
Output:
          xout      aout
          endop

          instr     1
kBands    init      60                  ; Detail, 10 to 120
kChord    init      110                 ; Pitch of the synthesizer, 50 to 440
kComp     init      2                   ; Compress the voice, 1 to 6
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
acar      vco2      .2, kChord
acar2     vco2      .2, kChord*1.498
acar3     vco2      .2, kChord*2.003
aout      m_vocoder acar+acar2+acar3, ain, kBands, kComp, 0, 1024
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
