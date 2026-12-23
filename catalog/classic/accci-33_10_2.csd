<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-33_10_2.csd: Ring Modulated Santur
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:      33_10_2.ORC
; synthesis:  Amplitude Modulation(33)
; ring modulation, exterior soundfile (10)
; santur1.aiff(2)
; coded:      jpg 2/94

          instr     1                       ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqm      =         p5
ifm       =         p6
istsec    =         p7

a1        soundin   "santur1.aiff", istsec  ; carrier is santur
a1        =         a1*32768
a2        line      .171, idur, .171        ; control signal
a1        balance   a1, a2                  ; normalize a1

amod      oscili    iamp, ifqm, ifm         ; modulator
aenv      linen     1, .1, idur, 1          ; envelope
          outall    (a1*amod*aenv)/32768    ; ring modulation
          endin
</CsInstruments>
<CsScore>
; ACCCI: 33_10_2.SCO
; coded: jpg 2/94

; GEN functions
; for both oscillators
f 1 0 512 10 1  ; one sinus
f 2 0 512 10 5 4 3 2 1  ; five harmonics

; score

;     idur iamp  ifqm  ifm istsec
i 1 0 5 8000 200 1 0  ; audio range: split frequencies
i 1 + 2 .    100 . 3  ; "
i 1 . 2 .    50  . 2  ; "
i 1 . 2 .    10  . 1  ; sub audio: vibrato effect
i 1 . 2 .    5   . 0  ; "

s
; section 2: five harmonics modulator

i 1 2 2 8000 200 2 3  ; more inharmonics; noise
i 1 + . .    100 . 3
i 1 . 3 .    50  . 2
i 1 . 4 .    10  . 1  ; vibrato effect
i 1 . 5 .    5   . 0
e
</CsScore>
</CsoundSynthesizer>
