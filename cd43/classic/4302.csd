<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4302.csd: Any Text in 26 Microtones
; Sal Sofia. From The Csound Book, CD-ROM chapter 43. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; READS A TEXT: EVERY LETTER IS A PITCH
; P4 THE TEXT, P5 THE LOWEST A IN HZ, P6 SECONDS FOR EACH LETTER
Stext     strget    p4
ilen      strlen    Stext
ipos      =         0
itime     =         0
while ipos < ilen do
ichar     strchar   Stext, ipos
ichar     =         (ichar >= 97 ? ichar-32 : ichar) ; SMALL LETTERS ARE CAPITALS
          if        ichar >= 65 && ichar <= 90 then
istep     =         ichar-65          ; A = 0, B = 1 ... Z = 25
ifreq     =         p5*2^(istep/26)   ; 26 EQUAL STEPS IN THE OCTAVE
          event_i   "i", 2, itime, p6*1.6, .25, ifreq, ifreq/2, 0, 2, 5, 2
itime     =         itime+p6
          else
itime     =         itime+p6*.7       ; A SPACE OR A COMMA IS A SHORT REST
          endif
ipos      =         ipos+1
od
          endin

          instr     2                 ; SINGLE CARRIER FM
i1        =         1/p3              ; ONE CYCLE PER DURATION OF NOTE
i2        =         p7*p6             ; DEVIATION FOR INDEX 1
i3        =         (p8-p7)*p6        ; DEVIATION FOR INDEX 2
ampcar    oscil     p4, i1, p9        ; AMPLITUDE ENVELOPE OF THE CARRIER
ampmod    oscil     i3, i1, p10       ; AMPLITUDE ENVELOPE OF THE MODULATOR
amod      oscili    ampmod+i2, p6, 1  ; MODULATING OSCILLATOR
asig      oscili    ampcar, p5+amod, 1 ; CARRIER OSCILLATOR
attack    linen     1, .005, p3, .02
          outall    asig*attack
          endin
</CsInstruments>
<CsScore>
f1   0  1024  9 1 1 0 1 1 .05                                   ; SINE
f2   0  513   7 0 85.33 1 85.33 .75 85.33 .65 170.66 .5 85.33 0 ; ADSR TRUMPET ENVELOPE
f5   0  513   5 1 12 1024 500 1                                 ; EXPONENTIAL DECAY, FOR BELLS AND PLUCKS

; THE FIRST WORDS OF THE PIECE
; ins  strt  dur  text                                         low  sec
i 1    0     .1   "Exaudi orationem meam, Domine"              440  .22

; THE THIRD MOVEMENT
; ins  strt  dur  text                                         low  sec
i 1    8.5   .1   "Alleluia. Laudate Dominum in sanctis eius"  440  .18

; CHANGE THE TEXT AND PLAY YOUR OWN
; ins  strt  dur  text                                         low  sec
i 1    18    .1   "The Csound Book"                            220  .3
</CsScore>
</CsoundSynthesizer>
