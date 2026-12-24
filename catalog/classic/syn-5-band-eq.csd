<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-5-band-eq.csd: Five-Band Equalizer
; Lee Zakian. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INSTR 92
; 5 BAND EQUALIZER, BUTTERWORTH FILTERS
; Variable Frequencies
; LEE ZAKIAN 7/31/02 10:40:34 AM

          zakinit   30, 30               ; initialize ZAK system
; 30 audio rate channels, 30 control rate channels

          instr     1                    ; Soprano and Alto of Bach hymn
iamp      =         ampdb(p4)            ; amplitude converter
ifrq      =         cpspch(p5)           ; pitch converter
iout      =         p6
kdclk     linseg    0, .2, 1, p3-.4, 1, .2, 0 ; declick envelope
asig      oscil     iamp, ifrq, 1
          zawm      asig*kdclk*.2, iout  ; mix and output
          endin

          instr     2                    ; Tenor and Bass of Bach hymn
iamp      =         ampdb(p4)            ; amplitude converter
ifrq      =         cpspch(p5)           ; pitch converter
iout      =         p6
kdclk     linseg    0, .2, 1, p3-.4, 1, .2, 0 ; declick envelope
asig      oscil     iamp, ifrq, 2
          zawm      asig*kdclk*.2, iout  ; mix and output
          endin

          instr     92                   ; 5 band equalizer

ilg1      =         p4                   ; low gain1
ilg2      =         p5                   ; low gain2
img       =         p6                   ; mid gain
ihg1      =         p7                   ; high gain1
ihg2      =         p8                   ; high gain2

iin       =         p9                   ; in from other instruments
iout      =         p10                  ; out to mixer or to disk

ilc1      table     0, 3                 ; 200 Hz variable frequency
ilc2      table     1, 3                 ; 600 Hz variable frequency
ihc1      table     2, 3                 ; 2000 Hz variable frequency
ihc2      table     3, 3                 ; 5000 Hz variable frequency

asig      zar       iin
alsig1    butterlp  asig, ilc1           ; low cut 1
alsig2    butterlp  asig, ilc2           ; low cut 2
atemp     butterhp  asig, ilg2-ilc2/4    ; mid range temp
amsig     butterlp  atemp, ihg1+ihc1/4   ; mid cut
ahsig1    butterhp  asig, ihc1           ; high cut 1
ahsig2    butterhp  asig, ihc2           ; high cut 2

; mac opcode multiplies & accumulates signals
aout      mac       ilg1, alsig1, ilg2, alsig2, img, amsig, ihg1, ahsig1, ihg2, ahsig2
          zawm      aout, iout           ; mixed sounds or instruments sent to iout
          endin

          instr     99                   ; MIXER

; ++CHANNEL 1
a1        zar       p4                   ; IN from any instrument out
igL1      init      p5*p6                ; GAIN
igR1      init      p5*(1-p6)            ; PAN 1=left, 0=right
; ++CHANNEL 2
a2        zar       p7                   ; IN from any instrument out
igL2      init      p8*p9                ; GAIN
igR2      init      p8*(1-p9)            ; PAN 1=left, 0=right

aoutL     =         (igL1*a1)+(igL2*a2)
aoutR     =         (igR1*a1)+(igR2*a2)
          outs      aoutL/32768, aoutR/32768
          zacl      0, 30                ; final zak instrument clears audio channels 0 to 30
          endin
</CsInstruments>
<CsScore>
; INSTR 92
; 5 BAND EQUALIZER, BUTTERWORTH FILTERS
; Variable Frequencies
; LEE ZAKIAN 7/31/02 10:40:34 AM

f 1 0 4096 7 0 256 1 256 0 256 -1 256 0  ; triangle waveform
f 2 0 4096 10 1 1 1 .3 .3 .3 1 1 1 1  ; ten harmonics

; Equalizer lcut1     lcut2     hcut1     hcut2
f 3 0 4 -2 150 300 600 1500
; alternative frequency tables
; f3 0  4  -2 75 300 1000 3000
; f3 0  4  -2 200 600 2000 5000
; f3 0  4  -2 300 750 4000 8000

; (1) LOW END BOOST, HIGH END CUT
t 0 48  ; tempo = 48 bpm
; Instr Sta Dur Amp Freq  Out
i 1     0   1   65  10.02 1  ; 1174 Hz
i 1     0   1   <   9.11  .
i 1     1   1   .   10.01 .
i 1     1   1   .   9.04  .
i 1     2   1   .   9.11  .
i 1     2   1   .   9.02  .
i 1     3   1   .   9.09  .
i 1     3   1   .   9.01  .
i 1     4   1   80  9.11  .
i 1     4   1   .   8.11  .
i 1     5   .5  .   9.07  .
i 1     5   .5  .   9.01  .
i 1     5.5 .5  .   9.06  .
i 1     5.5 1   .   9.02  .
i 1     6   1   75  9.04  .
i 1     6.5 .5  .   9.01  .
i 1     7   2   .   9.02  .

i 2 0   .5 65 7.06 1
i 2 0   1  <  6.11 .
i 2 .5  .5 .  7.08 .
i 2 1   1  .  7.10 .
i 2 1   1  .  7.01 .
i 2 2   1  .  7.11 .
i 2 2   .5 .  7.02 .
i 2 2.5 .5 .  7.04 .
i 2 3   .5 .  8.06 .
i 2 3   1  .  7.06 .
i 2 3.5 .5 .  8.04 .
i 2 4   1  80 8.02 .
i 2 4   .5 .  7.07 .
i 2 4.5 .5 .  7.06 .
i 2 5   .5 .  8.04 .
i 2 5   .5 .  7.04 .
i 2 5.5 1  .  7.09 .
i 2 5.5 .5 .  7.02 .
i 2 6   1  75 6.09 .  ; 110 Hz
i 2 6.5 .5 .  7.07 .
i 2 7   2  .  7.06 .
i 2 7   2  .  7.02 .

; 5 BAND EQUALIZER
; Instr Sta Dur     lgain 1 lgain 2 mgain hgain 1 hgain 2 IN OUT
; p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
; Low end boost, high end cut
i 92 0 10 4 4 2 .7 .5 1 2

; MIXER |CHANNEL 1 |CHANNEL 2
; Instr Sta Dur IN GAIN PAN IN GAIN PAN
; p1 p2 p3 p4 p5  p6 p7 p8  p9
i 99 0  10 2  2.4 1  2  2.4 0
s

; (2) HIGH END BOOST, LOW END CUT
t 0 48  ; tempo = 48 bpm
; Instr Sta Dur Amp Freq  Out
i 1     0   1   70  10.02 1  ; 1174 Hz
i 1     0   1   <   9.11  .
i 1     1   1   .   10.01 .
i 1     1   1   .   9.04  .
i 1     2   1   .   9.11  .
i 1     2   1   .   9.02  .
i 1     3   1   .   9.09  .
i 1     3   1   .   9.01  .
i 1     4   1   85  9.11  .
i 1     4   1   .   8.11  .
i 1     5   .5  .   9.07  .
i 1     5   .5  .   9.01  .
i 1     5.5 .5  .   9.06  .
i 1     5.5 1   .   9.02  .
i 1     6   1   75  9.04  .
i 1     6.5 .5  .   9.01  .
i 1     7   2   .   9.02  .

i 2 0   .5 70 7.06 1
i 2 0   1  <  6.11 .
i 2 .5  .5 .  7.08 .
i 2 1   1  .  7.10 .
i 2 1   1  .  7.01 .
i 2 2   1  .  7.11 .
i 2 2   .5 .  7.02 .
i 2 2.5 .5 .  7.04 .
i 2 3   .5 .  8.06 .
i 2 3   1  .  7.06 .
i 2 3.5 .5 .  8.04 .
i 2 4   1  85 8.02 .
i 2 4   .5 .  7.07 .
i 2 4.5 .5 .  7.06 .
i 2 5   .5 .  8.04 .
i 2 5   .5 .  7.04 .
i 2 5.5 1  .  7.09 .
i 2 5.5 .5 .  7.02 .
i 2 6   1  75 6.09 .  ; 110 Hz
i 2 6.5 .5 .  7.07 .
i 2 7   2  .  7.06 .
i 2 7   2  .  7.02 .

; 5 BAND EQUALIZER
; Instr Sta Dur     lgain 1 lgain 2 mgain hgain 1 hgain 2 IN OUT
; p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
; High end boost, low end cut
i 92 0 10 .5 .7 1 2 2 1 2

; MIXER |CHANNEL 1 |CHANNEL 2
; Instr Sta Dur IN GAIN PAN IN GAIN PAN
; p1 p2 p3 p4 p5 p6 p7 p8 p9
i 99 0  10 2  .9 1  2  .9 0
s

; (3) UNFILTERED
t 0 48  ; tempo = 48 bpm
; Instr Sta Dur Amp Freq  Out
i 1     0   1   65  10.02 1  ; 1174 Hz
i 1     0   1   <   9.11  .
i 1     1   1   .   10.01 .
i 1     1   1   .   9.04  .
i 1     2   1   .   9.11  .
i 1     2   1   .   9.02  .
i 1     3   1   .   9.09  .
i 1     3   1   .   9.01  .
i 1     4   1   80  9.11  .
i 1     4   1   .   8.11  .
i 1     5   .5  .   9.07  .
i 1     5   .5  .   9.01  .
i 1     5.5 .5  .   9.06  .
i 1     5.5 1   .   9.02  .
i 1     6   1   75  9.04  .
i 1     6.5 .5  .   9.01  .
i 1     7   2   .   9.02  .

i 2 0   .5 65 7.06 1
i 2 0   1  <  6.11 .
i 2 .5  .5 .  7.08 .
i 2 1   1  .  7.10 .
i 2 1   1  .  7.01 .
i 2 2   1  .  7.11 .
i 2 2   .5 .  7.02 .
i 2 2.5 .5 .  7.04 .
i 2 3   .5 .  8.06 .
i 2 3   1  .  7.06 .
i 2 3.5 .5 .  8.04 .
i 2 4   1  80 8.02 .
i 2 4   .5 .  7.07 .
i 2 4.5 .5 .  7.06 .
i 2 5   .5 .  8.04 .
i 2 5   .5 .  7.04 .
i 2 5.5 1  .  7.09 .
i 2 5.5 .5 .  7.02 .
i 2 6   1  75 6.09 .  ; 110 Hz
i 2 6.5 .5 .  7.07 .
i 2 7   2  .  7.06 .
i 2 7   2  .  7.02 .

; MIXER |CHANNEL 1 |CHANNEL 2
; Instr Sta Dur IN GAIN PAN IN GAIN PAN
; p1 p2 p3 p4 p5  p6 p7 p8  p9
i 99 0  9  1  4.1 1  1  4.1 0
e
</CsScore>
</CsoundSynthesizer>
