<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 212.csd: Just Intonation with a Movable Tonic
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giref     init      0                 ; INITIALIZE THE PITCH REFERENCE TO C
gibase    init      cpspch(4.00)

          instr     212
inote     init      p5                ; THE NOTE NUMBER FROM THE SCORE...
ivel      init      p4*127
          midinoteonkey inote, ivel   ; ...OR FROM A MIDI KEYBOARD
ioct      =         int(inote/12)     ; THE OCTAVE NUMBER
inote     =         inote%12          ; THE NOTE NUMBER (0-11)
iamp      =         p4
          if        ioct > 3 igoto play ; THE LOWEST KEYS MAKE NO SOUND
giref     =         inote             ; THEY SET THE NEW TONIC
ifact     table     giref, 1
gibase    =         cpspch(4.00)*ifact
iamp      =         0                 ; AND THIS NOTE IS SILENT
play:
ilookup   =         inote-giref       ; OFFSET THE LOOKUP POINT BY THE TONIC
          if        ilookup >= 0 igoto nomod ; IF THE OFFSET GOES BELOW ZERO
ilookup   =         ilookup+12        ; ADD 12
ioct      =         ioct-1            ; AND GO DOWN AN OCTAVE
nomod:
ifact     table     ilookup, 1        ; LOOK UP THE JUST FACTOR
ioctfact  pow       2, ioct-1         ; OCTAVE MULTIPLICATION FACTOR
ifreq     =         ioctfact*gibase*ifact
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      iamp*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  16    -2 1.000000 1.066667 1.125000 1.200000 1.250000 1.333333 1.406250 1.500000 1.600000 1.666667 1.777778 1.875000 ; a 5-limit just scale

; TONIC C, AND A C MAJOR CHORD
; ins  strt  dur  amp  note
i 212  0     .1   .2   36
i 212  0     2    .2   60
i 212  0     2    .2   64
i 212  0     2    .2   67

; TONIC D, D MAJOR
; ins  strt  dur  amp  note
i 212  2     .1   .2   38
i 212  2     2    .2   62
i 212  2     2    .2   66
i 212  2     2    .2   69

; TONIC G, G MAJOR
; ins  strt  dur  amp  note
i 212  4     .1   .2   43
i 212  4     2    .2   59
i 212  4     2    .2   62
i 212  4     2    .2   67

; TONIC C AGAIN
; ins  strt  dur  amp  note
i 212  6     .1   .2   36
i 212  6     3    .2   60
i 212  6     3    .2   64
i 212  6     3    .2   67
</CsScore>
</CsoundSynthesizer>
