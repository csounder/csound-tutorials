<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-you-know-i-know.csd: You Know I Know
; John D. Ramsdell. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;; Csound Orchestra for Knowing, a.k.a. You Know I Know.
; ;; John D. Ramsdell -- February 2001

; ;; Some nice features of these instruments are: (1) here is a global
; ;; volume control, (2) each instrument has an on/off switch, and (3)
; ;; legato instruments ignore the next amplitude field when the note
; ;; is the last one of a slur, and ignore the previous pitch field
; ;; when the note is not tied to a previous one.

; ;; Orchestra References

; ;; [1] Vercoe, Barry, and contributors, "The Public Csound Reference
; ;; Manual", Canonical Version 4.07.

; ;; [2] Boulanger, Richard, Ed., "The Csound Book", MIT Press, 2000.

; ;; This orchestra produces and then mixes three channels.  Instrument
; ;; 40 is the mixer.

; ;; global volume
givol     =         0.9

; ;; instrument flags.  Set to zero to turn off one.
givol10   =         1
givol20   =         1
givol25   =         1
givol30   =         1
givol35   =         1
givol40   =         1

; ;; constant used for stereo
gisr2b2   =         sqrt(2.0)/2.0
; ;; the constant pi/2
gipib2    =         2.0*taninv(1.0)

; ;; SINE WAVE
gisine    ftgen     0, 0, 8192, 10, 1
; ;; QUASI SQUARE WAVE
giqsqr    ftgen     0, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

; ;; The three channels
gaout1    init      0
gaout2    init      0
gaout3    init      0

; ;; Channel 1

          instr     10

; ;; Rhythm instrument--a combination of a pluck and an FM bell.
; ;; p3--duration
; ;; p4--pitch
; ;; p5--amplitude
; ;; p6--mix between plucks and bells--range 0 to 1
; ;; p7--bell vibrato depth

idur      =         abs(p3)
icps      =         cpspch(p4)
iamp      =         ampdb(p5)
imix      =         p6*gipib2
ivibdepth =         p7

          if givol10<=0 goto done
iatt      =         0.02
idec      =         0.5*idur
kenv      linen     iamp, iatt, idur, idec  ; AMPLITUDE ENVELOPE
abell     fmbell    kenv, icps, 0, 0, ivibdepth, 6, gisine, gisine, gisine, gisine, gisine
apluck    pluck     iamp, icps, icps, 0, 1
aout      =         apluck*cos(imix)+abell*sin(imix)
gaout1    =         gaout1+aout
done:
          endin

; ;; Channel 2 -- Legato instruments

; ;; The design of these instruments was strongly influenced by Richard
; ;; W. Dobson, "Designing Legato Instruments in Csound", Chapter 7,
; ;; in [2].

          instr     20

; ;; A legato instrument based on the vco opcode, following Rasmun
; ;; Ekman in [1], section 69.8 on the i-statement, page 69-13.

; ;; p3--duration
; ;; p4--pitch
; ;; p5--amplitude
; ;; p6--previous pitch
; ;; p7--next amplitude

idur      =         abs(p3)
icps      =         cpspch(p4)
iamp      =         ampdb(p5)
iprevcps  =         cpspch(p6)
iampdec   =         ampdb(p7)

          if givol20<=0 goto done
; ;; constants
iatt      =         0.02
iport     =         0.03
idec      =         0.8
; ;; conditional initial values
; ;; assume tied and not last note
iampatt   =         idec*iamp
iampdec   =         idec*iampdec
          tigoto    notfirst
; ;; assume first note
iampatt   =         0
iprevcps  =         icps
kcps      init      icps
notfirst:
          if p3<0 igoto notlast
; ;; assume last note
iampdec   =         0
notlast:
          if iatt<=0.5*idur igoto attok
iatt      =         0.5*idur
attok:
          if iport<=0.5*idur igoto portok
iport     =         0.5*idur
portok:
; ;; Now do amp from the set values:
kenv      linseg    iampatt, iatt, iamp, idur-iatt, iampdec
kcps      linseg    iprevcps, iport, icps, idur-iport, icps
; ;; Skip rest of initialization on tied note:
          tigoto    tieskip
kpw       oscil     .4, .4, gisine          ; A simple triangle-saw oscil
aout      vco       kenv, kcps, 3, kpw+.5, gisine, 1/icps
gaout2    =         gaout2+aout
tieskip:                                    ; Skip some initialization on tied note
done:
          endin

          instr     25

; ;; p3--duration
; ;; p4--pitch
; ;; p5--amplitude
; ;; p6--previous pitch
; ;; p7--next amplitude

idur      =         abs(p3)
icps      =         cpspch(p4)
iamp      =         ampdb(p5)
iprevcps  =         cpspch(p6)
iampdec   =         ampdb(p7)

          if givol25<=0 goto done
; ;; constants
iatt      =         0.02
iport     =         0.03
idec      =         0.9
ifc1      =         400                     ; Fc OF RESON 1
iq1       =         5                       ; Q OF RESON 1
ifc2      =         1100                    ; Fc OF RESON 2
iq2       =         3                       ; Q OF RESON 2
; ;; conditional initial values
; ;; assume tied and not last note
iampatt   =         idec*iamp
iampdec   =         idec*iampdec
          tigoto    notfirst
; ;; assume first note
iampatt   =         0
iprevcps  =         icps
kcps      init      icps
notfirst:
          if p3<0 igoto notlast
; ;; assume last note
iampdec   =         0
notlast:
          if iatt<=0.5*idur igoto attok
iatt      =         0.5*idur
attok:
          if iport<=0.5*idur igoto portok
iport     =         0.5*idur
portok:
; ;; Now do amp from the set values:
kenv      linseg    iampatt, iatt, iamp, idur-iatt, iampdec
kcps      linseg    iprevcps, iport, icps, idur-iport, icps
; ;; Skip rest of initialization on tied note:
          tigoto    tieskip
; ;    asig      oscil       kenv, kcps, giqsqr      ; OSCILLATOR
asig      foscil    kenv, 0.5*kcps, 2, 3, kenv/iamp, gisine ; OSCILLATOR
ares1     reson     asig, ifc1, ifc1/iq1    ; RESON1 - BANDWIDTH = Fc/Q
ares2     reson     asig, ifc2, ifc2/iq2    ; RESON2 - BANDWIDTH = Fc/Q
aout      =         ares1+ares2             ; ADD FILTERED SIGNALS
adel      oscil     .0004, 6, gisine
adel      flanger   aout, adel+.0005, 0.2, .001
aout      =         aout+adel
aout      balance   aout, asig              ; BALANCE AGAINST ORIGINAL
gaout2    =         gaout2+aout
tieskip:                                    ; Skip some initialization on tied note
done:
          endin

; ;; Channel 3

          instr     30

; ;; This is instrument 601 from Stephen David Beck, "Designing
; ;; Acoustically Viable Instruments in Csound", Chapter 6, in [2].

; ;; p3--duration
; ;; p4--pitch
; ;; p5--amplitude

idur      =         abs(p3)
icps      =         cpspch(p4)
iamp      =         ampdb(p5)

          if givol30<=0 goto done
iatt      =         p3*.1                   ; ATTACK IS 10% OF DURATION
idec      =         p3*.1                   ; DECAY IS 10% OF DURATION
ifc1      =         200                     ; Fc OF RESON 1
iq1       =         5                       ; Q OF RESON 1
ifc2      =         550                     ; Fc OF RESON 2
iq2       =         3                       ; Q OF RESON 2
kenv      linen     iamp, iatt, idur, idec  ; AMPLITUDE ENVELOPE
asig      oscil     kenv, icps, giqsqr      ; OSCILLATOR
ares1     reson     asig, ifc1, ifc1/iq1    ; RESON1 - BANDWIDTH = Fc/Q
ares2     reson     asig, ifc2, ifc2/iq2    ; RESON2 - BANDWIDTH = Fc/Q
areso     =         ares1+ares2             ; ADD FILTERED SIGNALS
aout      balance   areso, asig             ; BALANCE AGAINST ORIGINAL
gaout3    =         gaout3+aout
done:
          endin

          instr     35

; ;; A snare drum

; ;; p4--pitch
; ;; p5--amplitude

icps      =         cpspch(p4)
iamp      =         ampdb(p5)

          if givol35<=0 goto done
aout      pluck     iamp, icps, icps, gisine, 3, 0.5
gaout3    =         gaout3+aout
done:
          endin

; ;; Channel mixer

          instr     40

; ;; Mixer with reverb

; ;; p4--reverb time
; ;; p5--reverb amplitude fraction--range 0 to 1
; ;; p6--high frequency decay

irevtime  =         p4
iamp      =         p5
ihdif     =         p6

aout1     =         gaout1*givol
aout2     =         gaout2*givol
aout3     =         gaout3*givol
gaout1    =         0
gaout2    =         0
gaout3    =         0
acntr     =         aout3*gisr2b2
          outs      (aout1+acntr)/68267, (aout2+acntr)/68267

          if givol40<=0 goto done
aout1     =         aout1+aout2+aout3
aout2     =         aout1*iamp*gisr2b2

; aout3     reverb2     aout2, irevtime, ihdif
; outs        aout3, aout3
; goto        done

; ;; Add a stereo diffusion of echoes.  This is essentially instrument
; ;; 2305 from Eric Lyon, "An Introduction to Reverberation Design with
; ;; Csound", Chapter 23 in [2].

aout3     =         aout2/6
adelline  delayr    0.2
amtap1    deltap    0.0430
amtap2    deltap    0.0320
amtap3    deltap    0.1458
amtap4    deltap    0.1423
amtap5    deltap    0.0103
amtap6    deltap    0.0239
amtap7    deltap    0.0446
amtap8    deltap    0.1035
amtap9    deltap    0.1067
amtap10   deltap    0.0087
amtap11   deltap    0.0837
amtap12   deltap    0.1676
          delayw    aout3
arev1     =         amtap1+amtap2+amtap3+amtap4+amtap5+amtap6
arev2     =         amtap7+amtap8+amtap9+amtap10+amtap11+amtap12
aout1     reverb2   arev1, irevtime, ihdif
aout2     reverb2   arev2, irevtime, ihdif
          outs      aout1/68267, aout2/68267
done:
          endin
</CsInstruments>
<CsScore>
; Csound Score for Knowing, a.k.a. You Know I Know.
; John D. Ramsdell -- February 2001

; This score renders a piece written for piano in 1973 for a music
; course at Cornell University. I think the title was chosen as a
; message to the instructor that I knew how to score music. The
; piano score is available on the Internet.

; The score was created from a MIDI file and then edited. The
; conversion process showed errors in the MIDI file near beat 83.0!
; The score was also changed at beat 26.0. Other changes were
; made to take advantage of the fact that the instruments are not
; limited to piano-like behaviors.

; KNOWING.MID - Csound score
; created by Midi2Cs 0.95
; Tue Jan 16 17:27:14 2001

; time: 05/04 beats 0-40, 84-127
; time: 02/04 beats 40-84
; beat 83 has been elongated.
t 0 70.0 83.0 70.0 83.0 65.0 84.0 65.0 84.0 70.0
; a 0 0 35.0 ; Start of bridge
; a 0 0 82.0 ; End of bridge
; a 0 0 104.0 ; Last few bars of song

; Channel 1 -- Rhythm

; p1--instrument
; p2--start
; p3--duration
; p4--pitch
; p5--amplitude
; p6--mix between plucks and bells--range 0 to 1
; p7--bell vibrato depth

; time: 05/04 beat
i 10 0.00 1.00 8.03 79.0 0.25 0.2  ; D#3 ch01
i 10 0.00 1.00 9.00  ; C4 ch01
i 10 1.00 1.00 8.03  ; D#3 ch01
i 10 1.00 1.00 9.03  ; D#4 ch01
i 10 2.00 1.00 8.07  ; G3 ch01
i 10 2.00 1.00 9.03  ; D#4 ch01
i 10 3.00 2.00 9.02  ; D4 ch01
i 10 3.00 2.00 8.05  ; F3 ch01
; bar 1
i 10 5.00 1.00 8.07  ; G3 ch01
i 10 5.00 1.00 9.03  ; D#4 ch01
i 10 6.00 1.00 8.10  ; A#3 ch01
i 10 6.00 1.00 9.07  ; G4 ch01
i 10 7.00 1.00 9.07  ; G4 ch01
i 10 7.00 1.00 9.02  ; D4 ch01
i 10 8.00 2.00 9.05  ; F4 ch01
i 10 8.00 2.00 9.02  ; D4 ch01
; bar 2
i 10 10.00 1.00 9.08  ; G#4 ch01
i 10 10.00 1.00 9.00  ; C4 ch01
i 10 10.00 1.00 8.08  ; G#3 ch01
i 10 11.00 1.00 9.07  ; G4 ch01
i 10 11.00 1.00 8.10  ; A#3 ch01
i 10 11.00 1.00 8.07  ; G3 ch01
i 10 12.00 1.00 9.05  ; F4 ch01
i 10 12.00 1.00 8.08  ; G#3 ch01
i 10 12.00 1.00 8.05  ; F3 ch01
i 10 13.00 2.00 9.03  ; D#4 ch01
i 10 13.00 2.00 8.07  ; G3 ch01
i 10 13.00 2.00 8.03  ; D#3 ch01
; bar 3
i 10 15.00 1.00 8.03  ; D#3 ch01
i 10 15.00 1.00 9.00  ; C4 ch01
i 10 16.00 1.00 8.07  ; G3 ch01
i 10 16.00 1.00 9.03  ; D#4 ch01
i 10 17.00 1.00 9.03  ; D#4 ch01
i 10 17.00 1.00 8.08  ; G#3 ch01
i 10 17.00 1.00 8.03  ; D#3 ch01
i 10 18.00 2.00 9.03  ; D#4 ch01
i 10 18.00 2.00 8.07  ; G3 ch01
i 10 18.00 2.00 8.03  ; D#3 ch01
; bar 4
i 10 20.00 1.00 9.02  ; D4 ch01
i 10 21.00 1.00 9.05  ; F4 ch01
i 10 22.00 1.00 9.05  ; F4 ch01
i 10 23.00 2.00 9.03  ; D#4 ch01
; bar 5
i 10 25.00 1.00 9.05  ; F4 ch01
i 10 26.00 1.00 9.09  ; A4 ch01
i 10 27.00 1.00 9.09  ; A4 ch01
i 10 28.00 2.00 9.07  ; G4 ch01
; bar 6
i 10 30.00 1.00 9.02  ; D4 ch01
i 10 30.00 1.00 9.10  ; A#4 ch01
i 10 31.00 1.00 9.08  ; G#4 ch01
i 10 31.00 1.00 9.00  ; C4 ch01
i 10 32.00 1.00 9.05  ; F4 ch01
i 10 32.00 1.00 8.10  ; A#3 ch01
i 10 33.00 2.00 9.07  ; G4 ch01
i 10 33.00 2.00 9.02  ; D4 ch01
; bar 7
i 10 35.00 1.00 9.00  ; C4 ch01
i 10 35.00 1.00 8.08  ; G#3 ch01
i 10 36.00 1.00 9.03  ; D#4 ch01
i 10 36.00 1.00 8.07  ; G3 ch01
i 10 37.00 1.00 9.02  ; D4 ch01
i 10 37.00 1.00 8.05  ; F3 ch01
i 10 38.00 2.00 9.10 . 0.90 0.5  ; A#4 ch01
i 10 38.00 2.00 9.03  ; D#4 ch01
i 10 38.00 2.00 8.10  ; A#3 ch01
; time: 02/04 beat
; bar 8
i 10 40.00 0.50 8.08  ; G#3 ch01
i 10 40.00 0.50 9.08  ; G#4 ch01
i 10 40.00 0.50 9.04  ; E4 ch01
; bar 9
i 10 42.00 2.00 8.03  ; D#3 ch01
i 10 42.00 2.00 8.10  ; A#3 ch01
i 10 42.00 2.00 9.03  ; D#4 ch01
; bar 10
i 10 44.00 0.50 8.04  ; E3 ch01
i 10 44.00 0.50 8.08  ; G#3 ch01
i 10 44.00 0.50 9.04  ; E4 ch01
; bar 11
i 10 46.00 2.00 8.03  ; D#3 ch01
i 10 46.00 2.00 8.10  ; A#3 ch01
i 10 46.00 2.00 9.03  ; D#4 ch01
; bar 12
; bar 13
; bar 14
; bar 15
; bar 8
; bar 9
; bar 10
; bar 11
; bar 12
; bar 13
; bar 14
; bar 15
; bar 16
; bar 17
; bar 18
; bar 19
; bar 20
; bar 21
; bar 22
; time: 05/04 beat
; bar 23
; bar 24
; bar 25
; bar 26
; bar 27
; bar 28
; bar 29
; bar 30
; bar 31

; Channel 2 -- Lead

; p1--instrument
; p2--start
; p3--duration
; p4--pitch
; p5--amplitude
; p6--previous pitch
; p7--next amplitude

; time: 05/04 beat
i 20 0.50 -0.50 7.03 84.0 0.0 np5  ; D#2 ch02
i 20 1.00 -0.50 7.07 .    pp4 np5  ; G2 ch02
i 20 1.50 -0.50 7.08  ; G#2 ch02
i 20 2.00 -0.50 7.07  ; G2 ch02
i 20 2.50 1.00  7.05  ; F2 ch02
i 20 3.50 -0.50 7.10  ; A#2 ch02
i 20 4.00 -0.50 7.08  ; G#2 ch02
i 20 4.50 0.50  7.05  ; F2 ch02
; bar 1
i 20 5.00 -0.50 7.07  ; G2 ch02
i 20 5.50 -0.50 8.00  ; C3 ch02
i 20 6.00 -0.50 8.03  ; D#3 ch02
i 20 6.50 -0.50 8.00  ; C3 ch02
i 20 7.00 -0.50 7.11  ; B2 ch02
i 20 7.50 1.00  7.10  ; A#2 ch02
i 20 8.50 -0.50 7.08  ; G#2 ch02
i 20 9.00 -0.50 7.05  ; F2 ch02
i 20 9.50 0.50  7.07  ; G2 ch02
; bar 2
i 20 10.00 -0.50 7.03  ; D#2 ch02
i 20 10.50 -0.50 7.05  ; F2 ch02
i 20 11.00 -0.50 7.03  ; D#2 ch02
i 20 11.50 -0.50 7.00  ; C2 ch02
i 20 12.00 -0.50 6.10  ; A#1 ch02
i 20 12.50 1.00  7.02  ; D2 ch02
i 20 13.50 -0.50 7.00  ; C2 ch02
i 20 14.00 -0.50 6.10  ; A#1 ch02
i 20 14.50 0.50  6.07  ; G1 ch02
; bar 3
i 20 15.00 -0.50 7.00  ; C2 ch02
i 20 15.50 -0.50 7.02  ; D2 ch02
i 20 16.00 -0.50 7.03  ; D#2 ch02
i 20 16.50 -0.50 7.08  ; G#2 ch02
i 20 17.00 -0.50 7.00  ; C2 ch02
i 20 17.50 1.00  7.02  ; D2 ch02
i 20 18.50 -0.50 7.03  ; D#2 ch02
i 20 19.00 -0.50 7.05  ; F2 ch02
i 20 19.50 0.50  8.00  ; C3 ch02
; bar 4
i 20 20.00 -0.50 8.02  ; D3 ch02
i 20 20.50 -0.50 8.05  ; F3 ch02
i 20 21.00 -0.50 8.09  ; A3 ch02
i 20 21.50 -0.50 8.10  ; A#3 ch02
i 20 22.00 -0.50 8.09  ; A3 ch02
i 20 22.50 -0.50 8.07  ; G3 ch02
i 20 23.00 0.50  8.07  ; G3 ch02
i 20 23.50 -0.50 9.00  ; C4 ch02
i 20 24.00 -0.50 8.10  ; A#3 ch02
i 20 24.50 0.50  8.07  ; G3 ch02
; bar 5
i 20 25.00 -0.50 8.09  ; A3 ch02
i 20 25.50 -0.50 9.02  ; D4 ch02
; Change from Score! Original
; ;; i20   26.00  -0.50  8.05 ;  F3 ch02
; Became (Note lifted an octave)
i 20 26.00 -0.50 9.05  ; F4 ch02
i 20 26.50 -0.50 9.02  ; D4 ch02
i 20 27.00 -0.50 9.00  ; C4 ch02
i 20 27.50 -0.50 8.10  ; A#3 ch02
i 20 28.00 0.50  8.10  ; A#3 ch02
i 20 28.50 -0.50 9.00  ; C4 ch02
i 20 29.00 -0.50 8.07  ; G3 ch02
i 20 29.50 0.50  8.09  ; A3 ch02
; bar 6
i 20 30.00 -0.50 8.05  ; F3 ch02
i 20 30.50 -0.50 8.07  ; G3 ch02
i 20 31.00 -0.50 8.05  ; F3 ch02
i 20 31.50 -0.50 8.02  ; D3 ch02
i 20 32.00 -0.50 8.02  ; D3 ch02
i 20 32.50 -0.50 7.10  ; A#2 ch02
i 20 33.00 0.50  7.10  ; A#2 ch02
i 20 33.50 -0.50 7.07  ; G2 ch02
i 20 34.00 -0.50 7.05  ; F2 ch02
i 20 34.50 0.50  7.02  ; D2 ch02
; bar 7
i 20 35.00 -0.50 7.03  ; D#2 ch02
i 20 35.50 -0.50 7.05  ; F2 ch02
i 20 36.00 -0.50 7.03  ; D#2 ch02
i 20 36.50 -0.50 7.00  ; C2 ch02
i 20 37.00 -0.50 6.10  ; A#1 ch02
i 20 37.50 0.50  7.02  ; D2 ch02
; rest 2 beats
; time: 02/04 beat
; bar 8
i 25 40.50 -0.25 8.07 84.0 0.0 np5  ; G3 ch02
i 25 40.75 -0.25 8.08 .    pp4 np5  ; G#3 ch02
i 25 41.00 -0.25 8.10  ; A#3 ch02
i 25 41.25 -0.25 8.08  ; G#3 ch02
i 25 41.50 -0.25 8.07  ; G3 ch02
i 25 41.75 -0.25 8.08  ; G#3 ch02
; bar 9
i 25 42.00 2.00 8.03  ; D#3 ch02
; bar 10
i 25 44.50 -0.25 8.04  ; E3 ch02
i 25 44.75 -0.25 8.05  ; F3 ch02
i 25 45.00 -0.25 8.08  ; G#3 ch02
i 25 45.25 -0.25 8.05  ; F3 ch02
i 25 45.50 -0.25 8.04  ; E3 ch02
i 25 45.75 -0.25 8.05  ; F3 ch02
; bar 11
i 25 46.00 2.00 8.03  ; D#3 ch02
; bar 12
; bar 13
; bar 14
; bar 15
; bar 8
; bar 9
; bar 10
; bar 11
; bar 12
; bar 13
; bar 14
; bar 15
; bar 16
; bar 17
; bar 18
; bar 19
; bar 20
; bar 21
; bar 22
; time: 05/04 beat
; bar 23
; bar 24
; bar 25
; bar 26
; bar 27
; bar 28
; bar 29
; bar 30
; bar 31

; Channel 3 -- Bass and Drums

; p1--instrument
; p2--start
; p3--duration
; p4--pitch
; p5--amplitude

; time: 05/04 beat
i 30 0.00 2.00 6.08 85.0  ; G#1 ch03
i 30 2.00 3.00 6.10  ; A#1 ch03
; bar 1
i 30 5.00 2.00 7.00  ; C2 ch03
i 30 7.00 3.00 7.02  ; D2 ch03
; bar 2
i 30 10.00 2.00 6.08  ; G#1 ch03
i 30 12.00 3.00 6.03  ; D#1 ch03
; bar 3
i 30 15.00 2.00 6.08  ; G#1 ch03
i 30 17.00 3.00 6.03  ; D#1 ch03
; bar 4
i 30 20.00 2.00 7.10  ; A#2 ch03
i 30 22.00 3.00 8.00 80.0  ; C3 ch03
; bar 5
i 30 25.00 2.00 8.02  ; D3 ch03
i 30 27.00 3.00 8.03  ; D#3 ch03
; bar 6
i 30 30.00 2.00 7.10 85.0  ; A#2 ch03
i 30 32.00 3.00 7.07  ; G2 ch03
; bar 7
i 30 35.00 2.00 6.08  ; G#1 ch03
i 30 37.00 1.00 6.03  ; D#1 ch03
i 30 38.00 0.75 6.03 84.0  ; D#1 ch03
i 30 38.75 0.25 6.10  ; A#1 ch03
i 30 39.00 0.50 7.03  ; D#2 ch03
i 30 39.50 0.50 6.10  ; A#1 ch03
; time: 02/04 beat
; bar 8
i 30 40.00 0.75 6.04  ; E1 ch03
i 30 40.75 0.25 6.11  ; B1 ch03
i 30 41.00 0.50 7.04  ; E2 ch03
i 30 41.50 0.50 6.11  ; B1 ch03
; bar 9
i 30 42.00 0.75 6.03  ; D#1 ch03
i 30 42.75 0.25 6.10  ; A#1 ch03
i 30 43.00 0.50 7.03  ; D#2 ch03
i 30 43.50 0.50 6.10  ; A#1 ch03
; bar 10
i 30 44.00 0.75 6.04  ; E1 ch03
i 30 44.75 0.25 6.11  ; B1 ch03
i 30 45.00 0.50 7.04  ; E2 ch03
i 30 45.50 0.50 6.11  ; B1 ch03
; bar 11
i 30 46.00 0.75 6.03  ; D#1 ch03
; bar 12
; bar 13
; bar 14
; bar 15
; bar 8
; bar 9
; bar 10
; bar 11
; bar 12
; bar 13
; bar 14
; bar 15
; bar 16
; bar 17
; bar 18
; bar 19
; bar 20
; bar 21
; bar 23
; bar 24
; bar 25
; bar 26
; bar 27
; bar 28
; bar 29
; bar 30
; bar 31

; Drums

; time: 05/04 beat
; bar 7
; rest 3 beats
i 35 38.25 0.75 7.00 72.0
i 35 +     0.50
i 35 +     0.75
; time: 02/04 beat
; bar 8
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
; bar 9
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
; bar 10
i 35 + 0.75
i 35 + 0.50
i 35 + 0.75
; bar 11
; bar 12
; bar 13
; bar 14
; bar 15
; bar 8
; bar 9
; bar 10
; bar 11
; bar 12
; bar 13
; bar 14
; bar 15
; bar 16
; bar 17
; bar 18
; bar 19
; bar 20
; bar 21
; bar 22
; time: 05/04 beat

; After writing the drum section, I decided there must be a better
; way to avoid all the repetition. My solution is Scheme Score.

; Scheme Score is a Csound score preprocessor. Scheme Score
; translates a score file augmented with Scheme code into a Scheme
; program. When the generated program is executed by a Scheme
; interpreter, it produces a processed score file for input to
; Csound. Scheme Score is available on the Internet.

; Channel Mixer -- Reverberation

; p1--instrument
; p2--start
; p3--duration
; p4--reverb time
; p5--reverb amplitude fraction--range 0 to 1
; p6--high frequency decay

;    ;    time vol hf  decay
i 40 0.00 36   2.5 0.1 0.3
; end of score
e
</CsScore>
</CsoundSynthesizer>
