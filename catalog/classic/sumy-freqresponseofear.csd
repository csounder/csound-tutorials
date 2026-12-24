<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; sumy-freqresponseofear.csd: How Your Ear Hears Frequencies
; Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; FREQUENCY RESPONSE OF THE EAR
; ALTHOUGH SOUNDS WITH A GREATER SOUND PRESSURE LEVEL USUALLY SOUND LOUDER, THIS IS NOT ALWAYS THE CASE.
; THE SENSITIVITY OF THE EAR VARIES WITH THE FREQUENCY AND THE QUALITY OF THE SOUND. MANY YEARS AGO
; FLETCHER AND MUNSON (1933) DETERMINED CURVES OF EQUAL LOUDNESS FOR PURE TONES (THAT IS, TONES OF A
; SINGLE FREQUENCY). THESE CURVES OR SIMILAR CURVES CAN USUALLY BE FOUND IN ACOUSTIC TEXTBOOKS. THESE
; DEMONSTRATE THE RELATIVE INSENSITIVITY OF THE EAR TO LOW INTENSITY LEVELS. HEARING SENSITIVITY REACH
; ES A MAXIMUM AROUND 4000HZ, WHICH IS NEAR THE FIRST RESONANCE FREQUENCY OF THE OUTER EAR CANAL, AND
; AGAIN PEAKS AROUND 13KHZ, THE FREQUENCY OF THE SECOND RESONANCE.
; IN THIS DEMONSTRATION, WE COMPARE THE THRESHOLDS OF AUDIBILITY (IN A ROOM) OF TONES HAVING FREQUEN
; CIES OF 125, 250, 500, 1000, 2000, 4000, AND 8000HZ. THE TONES ARE 100MS IN LENGTH AND DECREASE IN 10
; STEPS OF -5DB.
; FIRST ADJUST THE LEVEL OF THE CALIBRATION TONE SO THAT IT IS JUST AUDIBLE.
; HEADER

          instr     1

iamp      =         ampdbfs(p4)  ; P4 = AMPLITUDE IN DB
ifreq     =         p5           ; P5 = FREQUENCY

k1        linen     iamp, .01, p3, .01
a1        oscili    k1, ifreq, 1
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; Sine wave

; FREQUENCY RESPONSE OF THE EAR

;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  10  -31.4 1000  ; CALIBRATION TONE
s
; 5dB DECRIMENTS

;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  125
i 1    1.4  .1  -6.4  125
i 1    1.8  .1  -11.4 125
i 1    2.2  .1  -16.4 125
i 1    2.6  .1  -21.4 125
i 1    3.0  .1  -26.4 125
i 1    3.4  .1  -31.4 125
i 1    3.8  .1  -36.4 125
i 1    4.2  .1  -41.4 125
i 1    4.6  .1  -46.4 125
i 1    5.0  .1  -51.4 125
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  250
i 1    1.4  .1  -6.4  250
i 1    1.8  .1  -11.4 250
i 1    2.2  .1  -16.4 250
i 1    2.6  .1  -21.4 250
i 1    3.0  .1  -26.4 250
i 1    3.4  .1  -31.4 250
i 1    3.8  .1  -36.4 250
i 1    4.2  .1  -41.4 250
i 1    4.6  .1  -46.4 250
i 1    5.0  .1  -51.4 250
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  500
i 1    1.4  .1  -6.4  500
i 1    1.8  .1  -11.4 500
i 1    2.2  .1  -16.4 500
i 1    2.6  .1  -21.4 500
i 1    3.0  .1  -26.4 500
i 1    3.4  .1  -31.4 500
i 1    3.8  .1  -36.4 500
i 1    4.2  .1  -41.4 500
i 1    4.6  .1  -46.4 500
i 1    5.0  .1  -51.4 500
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  1000
i 1    1.4  .1  -6.4  1000
i 1    1.8  .1  -11.4 1000
i 1    2.2  .1  -16.4 1000
i 1    2.6  .1  -21.4 1000
i 1    3.0  .1  -26.4 1000
i 1    3.4  .1  -31.4 1000
i 1    3.8  .1  -36.4 1000
i 1    4.2  .1  -41.4 1000
i 1    4.6  .1  -46.4 1000
i 1    5.0  .1  -51.4 1000
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  2000
i 1    1.4  .1  -6.4  2000
i 1    1.8  .1  -11.4 2000
i 1    2.2  .1  -16.4 2000
i 1    2.6  .1  -21.4 2000
i 1    3.0  .1  -26.4 2000
i 1    3.4  .1  -31.4 2000
i 1    3.8  .1  -36.4 2000
i 1    4.2  .1  -41.4 2000
i 1    4.6  .1  -46.4 2000
i 1    5.0  .1  -51.4 2000
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  4000
i 1    1.4  .1  -6.4  4000
i 1    1.8  .1  -11.4 4000
i 1    2.2  .1  -16.4 4000
i 1    2.6  .1  -21.4 4000
i 1    3.0  .1  -26.4 4000
i 1    3.4  .1  -31.4 4000
i 1    3.8  .1  -36.4 4000
i 1    4.2  .1  -41.4 4000
i 1    4.6  .1  -46.4 4000
i 1    5.0  .1  -51.4 4000
s
;    p1      p2      p3     p4      p5
; inst strt dur amp   ifreq
i 1    1.0  .1  -1.4  8000
i 1    1.4  .1  -6.4  8000
i 1    1.8  .1  -11.4 8000
i 1    2.2  .1  -16.4 8000
i 1    2.6  .1  -21.4 8000
i 1    3.0  .1  -26.4 8000
i 1    3.4  .1  -31.4 8000
i 1    3.8  .1  -36.4 8000
i 1    4.2  .1  -41.4 8000
i 1    4.6  .1  -46.4 8000
i 1    5.0  .1  -51.4 8000
e
</CsScore>
</CsoundSynthesizer>
