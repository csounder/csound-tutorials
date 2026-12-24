<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-ws-fork.csd: Split a Sound into Four Bands
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_ws_fork, aaaa, akkk
aInput, kCross1, kCross2, kCross3 xin

; Initialisation and setup
; Set up the output audio
aBand1    init      0
aBand2    init      0
aBand3    init      0
aBand4    init      0

; Save guard the crossover points
kCross1   =         limit:k(kCross1, 80, 200)
kCross2   =         limit:k(kCross2, 400, 800)
kCross3   =         limit:k(kCross3, 1200, 6000)

; Calculate the centre frequencies and bandwidths for band 3 and 4
kCentre2  =         (kCross1 + kCross2) / 2
kCentre3  =         (kCross2 + kCross3) / 2
kWidth2   =         (kCross2 - kCross1)
kWidth3   =         (kCross3 - kCross2)

; Process the input through the filters
aBand1    =         butterlp(aInput, kCross1)
aBand2    =         butterbp(aInput, kCentre2, kWidth2)
aBand3    =         butterbp(aInput, kCentre3, kWidth3)
aBand4    =         butterhp(aInput, kCross3)

; Output the audio bands
          xout      aBand1, aBand2, aBand3, aBand4
          endop

; LOOK In this instrument we use the m_ws_fork. We slowly blend from the
; original oscillator to the processed version
; This instrument has the following parameters:
; p4 = iPitch (pitch of the played note)
          instr     Play
; Copy the parameters to meaningful variable names
iPitch    init      p4      ; Pitch of the oscillator

; Create a constant sawtooth with just a bit of an attack/decay to avoid
; clicking
kAmpEnv   =         linseg:k(0, .01, 1, (p3 - .11), 1, .1, 0) * .5
aOscillator =         vco2(kAmpEnv, iPitch)

; LOOK Set up the parameters for m_ws_fork
kCrossover1 init      200   ; first crossover at 200Hz
kCrossover2 init      500   ; second crossover at 500Hz
kCrossover3 init      1500  ; Third crossover at 1500Hz

; Now we process the audio
aBand1, aBand2, aBand3, aBand4 m_ws_fork aOscillator, kCrossover1, kCrossover2, kCrossover3

; Now we mix the four  bands together
aMerge    =         aBand1 + aBand2 + aBand3 + aBand4

; Now we use ntrpol to change the mix balance between the raw oscillator
; and the merged output of m_ws_fork. We use linseg to achieve the following
; automation: 1/3 of running time oscillator only, 1/3 blend over, 1/3
; aMerge only
kMix      =         linseg:k(0, p3/3, 0, p3/3, 1, p3/3, 1)
aOut      =         ntrpol:a(aOscillator, aMerge, kMix)

; Output the audio
          outs      aOut, aOut
          endin

; LOOK In this instrument we use the outputs of m_ws_fork creatively
; No parameters
          instr     Rhythm
; Create a minimal envelope to avoid clicking and leave a bit of
; silence, so the reverb can ring out
aEnv      =         linseg:a(0, .01, 1, (p3 -4.11), 1, .1, 0, 4, 0)

; Now create a simple sawtooth oscillator at 55Hz (low A) and  apply the
; envelope
aOscillator =         vco2(.3, 55)
aOscillator *=        aEnv

; LOOK Now we set up m_ws_fork
kCross1   init      150     ; Lowest crossover at 150Hz

; The next one moves around with a simple LFO, don't worry, if you don't
; understand it
; It goes from 300 to 500 at a rate of 1/2Hz
kCross2   =         oscil:k(100, .5, -1) + 400
kCross3   init      1800    ; The highest crossover is fixed at 1800Hz

; Now split the oscillator into the bands
aBand1, aBand2, aBand3, aBand4 m_ws_fork aOscillator, kCross1, kCross2, kCross3

; Now we get creative and do something different to every band
; The bass we rhythmically gate with a sawtooth
aBassLFO  =         vco2(.5, 1) + .5
aBass     =         aBand1 * aBassLFO

; Bands 2 and 3 are panned and their volume is slowly modulated by more
; LFOs, don't worry, if you don't understand it here
kBand2VolLFO =         oscil:k(.5, 1/3, -1, 0) + .5
kBand3VolLFO =         oscil:k(.5, 1/3, -1, .5) + .5
kBand2PanLFO =         oscil:k(.5, .75, -1, 0) + .5
kBand3PanLFO =         oscil:k(.5, .7, -1, .25) + .5
aBand2L, aBand2R pan2      (aBand2 * kBand2VolLFO), kBand2PanLFO
aBand3L, aBand3R pan2      (aBand3 * kBand3VolLFO), kBand3PanLFO

; Apply another volume LFO to the highest band and put it through a reverb.
; We will use Csound's reverbsc
aHiVolLFO =         vco2(.5, 3) + .5
; Apply the LFO to the highest band
aBand4    *=        aHiVolLFO
; Set up the reverb
kFeedback init      .95     ; a long reverb
kHighcut  init      5000    ; lowpass filter the reverb at 5000Hz
aReverbL, aReverbR reverbsc  aBand4, aBand4, kFeedback, kHighcut

; Mix all processed outputs together
aOutL     =         aBass + aBand2L + aBand3L + aReverbL + aBand4
aOutR     =         aBass + aBand2R + aBand3R + aReverbR + aBand4

; Output the audio
          outs      aOutL, aOutR
          endin
</CsInstruments>
<CsScore>
; LOOK Here we play sustained notes
; The instrument has the following parameters:
; i"InstrumentName" StartTime NoteLength PitchInHz
i "Play"   0    10 110
i "Rhythm" 10.2 16
e
</CsScore>
</CsoundSynthesizer>
