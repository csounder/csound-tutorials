<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-akbari-vowels.csd: Ten Vowels
; David Akbari. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; //
; // Â±Â± Coded by Â±Â±
; //    Dave Akbari
; //
; //
; //  An experiment in
; // rendering vowel sounds.
; //

garvb     init      0

          instr     1  ; Male vowels using vco2 opcode

; init

irvbl     =         .6
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifnF      =         p6
ivowel    =         p7
          if (ivowel == .1) kgoto AH
          if (ivowel == .2) kgoto ER
          if (ivowel == .3) kgoto OO
          if (ivowel == .4) kgoto U
          if (ivowel == .5) kgoto IY
          if (ivowel == .6) kgoto AE
          if (ivowel == .7) kgoto e
          if (ivowel == .8) kgoto i
          if (ivowel == .9) kgoto u
          if (ivowel == 1) kgoto AW

; synth

AH:                    ; AH Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(1)), 730, 10
af2       butterbp  (asnd - ampdb(5)), 1090, 20
af3       butterbp  (asnd - ampdb(28)), 2440, 40
          kgoto contin

ER:                    ; ER Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .95
af1       butterbp  (asnd - ampdb(5)), 490, 20
af2       butterbp  (asnd - ampdb(15)), 1350, 40
af3       butterbp  (asnd - ampdb(20)), 1690, 80
          kgoto contin

OO:                    ; OO Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(3)), 300, 10
af2       butterbp  (asnd - ampdb(19)), 870, 20
af3       butterbp  (asnd - ampdb(43)), 2240, 40
          kgoto contin

U:                     ; U Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(1)), 640, 25
af2       butterbp  (asnd - ampdb(10)), 1190, 50
af3       butterbp  (asnd - ampdb(27)), 2390, 80
          kgoto contin

IY:                    ; IY Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(4)), 270, 10
af2       butterbp  (asnd - ampdb(24)), 2290, 20
af3       butterbp  (asnd - ampdb(28)), 3010, 40
          kgoto contin

AE:                    ; AE Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(1)), 660, 20
af2       butterbp  (asnd - ampdb(12)), 1720, 40
af3       butterbp  (asnd - ampdb(22)), 2410, 80
          kgoto contin

e:                     ; e Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(2)), 530, 20
af2       butterbp  (asnd - ampdb(17)), 1840, 40
af3       butterbp  (asnd - ampdb(24)), 2480, 80
          kgoto contin

i:                     ; i Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(3)), 390, 20
af2       butterbp  (asnd - ampdb(23)), 1990, 40
af3       butterbp  (asnd - ampdb(27)), 2550, 80
          kgoto contin

u:                     ; u Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(1)), 440, 20
af2       butterbp  (asnd - ampdb(12)), 1020, 40
af3       butterbp  (asnd - ampdb(34)), 2240, 80
          kgoto contin

AW:                    ; AW Vowel sound, Male
kshp      oscil     iamp, 1/idur, ifnF
asnd      vco2      kshp, ifrq, 10, .9
af1       butterbp  (asnd - ampdb(0)), 570, 20
af2       butterbp  (asnd - ampdb(7)), 840, 40
af3       butterbp  (asnd - ampdb(34)), 2410, 80
          kgoto contin

; output

contin:
amst      oscil     1, 1/idur, 10
amix      =         af1+af2+af3
; ahpf  butterhp amix, 750
          outall    (amix*amst)/32768
garvb     =         garvb+(amix*irvbl)

          endin

          instr     199 ; Reverb Bus

; init

idur      =         p3
itime     =         p4
ihdif     =         p5

; synth

arvb      nreverb   garvb, itime, ihdif

; output

kenv      oscil     1, 1/idur, 11
          outall    (arvb*kenv)/32768
garvb     =         0

          endin
</CsInstruments>
<CsScore>
; // Â±Â± Coded by Â±Â±
; // Dave Akbari
; // An experiment in
; // rendering vowel sounds.

f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw
f 3 0 16384 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 4 0 16384 11 1  ; Cosine
f 5 0 1024 19 .5 .5 270 .5  ; Long Env
f 6 0 1024 20 2 1  ; Medium Env
f 7 0 4096 5 .01 64 .8 4032 .01  ; Short Env
f 8 0 1024 5 .01 512 .9 512 .2  ; More *attempts* at vowel shaping vvv
f 9 0 1024 7 0.5 512 1 500 .5 12 0
f 10 0 16384 5 1 16384 .75
f 11 0 16384 5 .2 512 .8 16872 .4  ; Reverb decay

; // Reference
;  .1  kgoto  AH
;  .2  kgoto ER
;  .3  kgoto OO
;  .4  kgoto U
;  .5  kgoto IY
;  .6  kgoto AE
;  .7  kgoto e
;  .8  kgoto i
;  .9 kgoto  u
;  1  kgoto  AW

t 0 120

; begin clockbase here

i 199 0 12 .8 .0001
i 1   0 2  98 6     7 .1
b .175
i 1 0 2 98 6 5 .2
b 3
i 1 0 2 98 6 7 .5
b 3.2
i 1 0 2 98 6 6 .3

; // *IMPORTANT NOTE
; // Not all defined macros are executed in this SCO file.
; // Please feel free to experiment!!!

; in st dur amp frq fnF ivwl
; i1 0 1 98 5.10 7 .1
; i1 .5 .5 . 6 6 .2
; i. 1.2 2 98 . 7 .3
; i1 3 1 . . 7 .6
; i1 3 1 . . 9 .6
; i1 3.75 1.5 . 6 5 .5
; i1 5.25 1 . 6 7 .7
; s
; i1 0 2 98 6 5 .4
; i. + . . . 6 .9
; i. . . . . 7 .8
; i. . . . . 7 1

e
</CsScore>
</CsoundSynthesizer>
