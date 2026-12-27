<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-voice-on-pitch.csd: Pitch Correction for a Voice
; Ffanci Silvain. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_pitchcorrect, a, akkkkkkki
ain, ksmooth, ktrans, keepform, kstrength, khold, kompress, kbypass, ifftsize xin
klastfreq init      110                          ; last frequency, after processing
ibasefreq init      220                          ; base frequency for note calculation
ibasemidinote init      57                       ; MIDI note number corresponding to ibasefreq
          if kompress == 1 then                  ; No compression
acomp     =         ain
          else                                   ; Compress the signal
acomp     compress  ain, ain, 8, 48, 60, kompress, 0.0001, 0.35, 0.001
acomp     =         acomp * 3 * kompress
          endif
; Delay the input signal, so bypass will be smooth
abuf      delayr    0.1
adel      deltapn   ifftsize
          delayw    acomp
          if kbypass == 0 then
; FFT analyse the audio signal and run the pitch tracker on it
fsrc      pvsanal   acomp, ifftsize, ifftsize / 4, ifftsize, 1
fsig      pvslock   fsrc, 1
kfreq, kamp pvspitch  fsig, 0.04
          if kfreq > 10 then                     ; below 10Hz is not a wanted frequency/an error
          kgoto Process
          else
kfreq     =         klastfreq
          endif
          else                                   ; Output the delayed input signal so it alligns to the analysed one
aout      =         adel
          kgoto Output
          endif
; Do the real work
Process:
; Set up the Sample and HOld
kphs      phasor    khold
ktrig     diff      (1 - kphs)
ktmpmidinote =         round(12 * (log(kfreq / ibasefreq) / log(2)) + ibasemidinote + ktrans)
; calculate the nearest MIDI note, so we can get a frequency from that
kmidinote samphold  ktmpmidinote, ktrig
krealnote =         cpsmidinn(kmidinote)
klastfreq =         krealnote
ktmpratio =         krealnote / kfreq
kratio    =         (ktmpratio * kstrength) + (1 - kstrength) ; the correction factor for the original frequency
kratiofilt portk     kratio, ksmooth, ibasefreq  ; smooth it
fpitched  pvscale   fsig, kratiofilt, keepform   ; shift it
adone     pvsynth   fpitched
aout      balance   adone, adel
          kgoto Output
Output:
          xout      aout
          endop

          instr     1
kSmooth   init      0.02                         ; Smoothing in seconds, 0.001 to 0.3
kTrans    init      0                            ; Transpose in semitones, -12 to 12
kStrength init      1                            ; Strength, 0 to 1
kHold     init      100                          ; Steps in a second, 2 to 200
ain       diskin2   "fox.wav", 1, 0, 1           ; the live input
atun      m_pitchcorrect ain, kSmooth, kTrans, 0, kStrength, kHold, 1, 0, 1024
aout      =         atun*.7
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
