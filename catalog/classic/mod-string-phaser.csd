<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-string-phaser.csd: String Phaser
; Sean Costello and Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Sean Costello, August 23-26, 1999
; GUI and some additions by Josep M Comajuncosas, July 2001
; CsoundQt version by Andres Cabrera 2010

gasig2    init      0              ; global variable to send pulse waves to ensemble section
ga2       init      0              ; global variable to send output of ensemble to reverb

          instr     1              ; Used to generate simple sawtooth-like waveforms

ifreq     =         440 * 2 ^((cpsmidinn(p4) -69)/12)

iharms    =         (sr*.4) / ifreq ; Limits number of harmonics in bandlimited
; pulse waveform

asig      gbuzz     1, ifreq, iharms, 1, .9, 2
kenv      madsr     1, 0, 1, 1.5

aout      =         kenv * asig * .45
; The output of instr 19 is sent to the "ensemble" chorusing
; section. None of the dry signal will be heard in the output.
gasig2    =         gasig2 + aout

          endin

          instr     22             ; Ensemble section. Takes static sawtooth waves,
; and produces an animated flanged/chorused/vibratoed
; output. The phase shifter follows the output
; of the ensemble.

kVcf1     init      0.31999999     ; Phaser: Vowel X, 0 to 2
kVcf2     init      7883.44824219  ; Phaser: Vowel Y, 100 to 10000
kLfoWave  init      3              ; LFO: Shape, 0 to 3: Sine | Saw Down | Saw Up | Triangle
kLfoDepth init      0.93           ; LFO: Depth, 0 to 1
kLfoFreq  init      18.2001        ; LFO: Frequency, 0.001 to 20
kPhFreq   init      7376           ; Phaser: Frequency, 200 to 8000
kPhFdbk   init      0.8918         ; Phaser: Feedback, -0.99 to 0.95
kPhQ      init      3.8125         ; Phaser: Q, 0.25 to 4
kPhStages init      16             ; Phaser: Order, 1 to 16
kPhSep    init      3.55           ; Phaser: Separation, 0.25 to 4

ivib      =         p4 * .00025    ; Determines amount of pitch change/vibrato/
; chorusing. A value of 1 gives moderately thick
; chorusing, without excessive vibrato. Vary this
; according to taste.

; LFOs
ktimea    oscil     4, 0.33, 1
ktimeb    oscil     4, 0.33, 1, .333
ktimec    oscil     4, 0.33, 1, .667

ktimed    oscil     1, 5.5, 1
ktimee    oscil     1, 5.5, 1, .333
ktimef    oscil     1, 5.5, 1, .667

ktime1    =         (ktimea + ktimed) * ivib
ktime2    =         (ktimeb + ktimee) * ivib
ktime3    =         (ktimec + ktimef) * ivib

; Chorus
adummy    delayr    .030
asig1     deltap3   ktime1 + .012
asig2     deltap3   ktime2 + .012
asig3     deltap3   ktime3 + .012
          delayw    gasig2

aVcfIn    =         (asig1 + asig2 + asig3) * .01
; Vcf
klow      limit     1-kVcf2, 0, 1
kband     mirror    kVcf2, 0, 1
khigh     limit     kVcf2-1, 0, 1

alow, ahigh, aband svfilter  aVcfIn, kVcf1, 10
aPhaserIn mac       klow, alow, kband, aband, khigh, ahigh

          outs      aband*.48, aband*.48
; Lfo
lfo:
ilfowave  =         10+i(kLfoWave)
klfofrq   oscil     kLfoDepth, kLfoFreq, ilfowave, -1
          rigoto    end
; rireturn
          igoto skip0
          if ilfowave == kLfoWave kgoto skip0
          reinit    lfo

skip0:
kmod      =         kPhFreq*(1+klfofrq)
kmod      limit     kmod, 20, sr/4

; Phaser
phaser:
istages   =         i(kPhStages)

aphs      phaser2   aPhaserIn, kmod, kPhQ, istages, 2, kPhSep, kPhFdbk
aout2     =         (aPhaserIn + aphs) * .5

          rireturn
          igoto skip1
          if istages == kPhStages kgoto skip1
          reinit    phaser
skip1:

ga2       =         ga2 + aout2

gasig2    =         0
end:
          endin

          instr     99             ; Simple implementation of Feedback Delay Network (FDN)
; reverb, as described by John Stautner and Miller
; Puckette, "Designing Multi-Channel Reverberators,"

kRevWet   init      0.94           ; Hard freeverb: D/w, 0 to 1
kRevSize  init      0.9242         ; Hard freeverb: Size, 0.05 to 0.99
kRevColor init      0.98           ; Hard freeverb: Color, 0 to 1

atap      multitap  ga2, 0.00043, 0.0215, 0.00268, 0.0298, 0.00485, 0.0572, 0.00595, 0.0708, 0.00741, 0.0797, 0.0142, \
                      0.134, 0.0217, 0.181, 0.0272, 0.192, 0.0379, 0.346, 0.0841, 0.504

aRvb_FreeL, aRvb_FreeR freeverb  ga2, ga2, kRevSize, kRevColor

          outs      (aRvb_FreeL*kRevWet + ga2*(1-kRevWet))*.48, (aRvb_FreeR*kRevWet + ga2*(1-kRevWet))*.48

ga2       =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1  ; Sine wave for delay line modulation
f 2 0 8192 9 1 1 .25  ; Cosine wave for gbuzz

; several shapes for the lfo
f 10 0 32768 10 1  ; sine
f 11 0 32768 7 0 15360 1 2048 -1 15360 0  ; saw up
f 12 0 32768 7 0 15360 -1 2048 1 15360 0  ; saw down
f 13 0 32768 7 0 8192 1 8192 0 8192 -1 8192 0  ; triangle

; freeverb time constants, as direct (negative) sample, with arbitrary gains
f 71 0 16 -2 -1116 -1188 -1277 -1356 -1422 -1491 -1557 -1617 0.8 0.79 0.78 0.77 0.76 0.75 0.74 0.73
f 72 0 16 -2 -556 -441 -341 -225 0.7 0.72 0.74 0.76

; Global instrument for ensemble/phaser effect. p4 sets amount
; of pitch change in chorusing.

i 22 0 14 .9

; Global instrument for reverb.
i 99 0 14 .93 1.2 1 7000 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
