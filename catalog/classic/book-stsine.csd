<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-stsine.csd: Compress, Expand, Limit
; Marc Resibois. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; STATIC SINE COMPRESSED/EXPANDED/LIMITED
; THRESHOLD = 15000
; P4 = OSCILLATOR AMPLITUDE
; P5 = UPPER GAIN
; P6 = LOWER GAIN

          instr     1
ig1       init      p5
ig2       init      p6
isp1      init      1
isp2      init      1
kthresh   init      15000

aosc      oscil     p4, 440, 1
aout      dam       aosc, kthresh, ig1, ig2, isp1, isp2
          outall    aout/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0  ; BASIC SINE WAVE TABLE

; Amplitude over the threshold - compressed

i 1 0.0 0.1 30000 0.1 1.0

; AMPLITUDE OVER THE THRESHOLD - EXPANDED

i 1 0.2 0.1 20000 2.0 1.0

; Amplitude over the threshold - unchanged

i 1 0.4 0.1 25000 1.0 1.0

; Amplitude under the threshold - compressed

i 1 0.6 0.1 10000 1.0 0.1

; Amplitude under the threshold - expanded

i 1 0.8 0.1 1000 1.0 5.0

; Amplitude under the threshold - unchanged

i 1 1.0 0.1 4000 1.0 1.0

e
</CsScore>
</CsoundSynthesizer>
