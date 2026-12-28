<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg84.csd: Page 84: A Theme Times a Theme
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

istart    =         p2
igain     =         p4
itable1_a =         p5
itable2_a =         p6
itable1_b =         p7
itable2_b =         p8
ibasepch  =         p9
itempo    =         p10

; [Number of note events]
ievents_a =         itable2_a - itable1_a
ievents_b =         itable2_b - itable1_b

; [get total duration of theme B]
ictr      =         0
ilength_b =         0  ;

getduration:
; [get the start time and duration of each note in theme b]
itemp1    tablei    0, ictr + itable1_b
itemp2    tablei    1, ictr + itable1_b

; [get duration of theme a]
          if( ilength_b < ( itemp1 + itemp2 ) ) then
ilength_b =         itemp1 + itemp2
          endif

; [control statement stuff]
ictr      =         ictr + 1
          if( ictr <= ievents_b ) igoto getduration

; [create score events]
ictr      =         0

theme_a:
istart_a  tablei    0, ictr + itable1_a
idur_a    tablei    1, ictr + itable1_a
ipch_a    tablei    2, ictr + itable1_a
iamp_a    tablei    3, ictr + itable1_a
ictr2     =         0  ;

theme_b:
istart_b  tablei    0, ictr2 + itable1_b
idur_b    tablei    1, ictr2 + itable1_b
ipch_b    tablei    2, ictr2 + itable1_b
iamp_b    tablei    3, ictr2 + itable1_b

iwhen     =         istart_a + ( istart_b / ilength_b * idur_a )
idur      =         idur_a * idur_b / ilength_b
ipch      =         cpspch( ibasepch )  * ( 2^( ( ipch_a + ipch_b ) / 12 ) )
iamp      =         iamp_a * iamp_b * igain

itmp      =         60 / itempo
iwhen     =         iwhen * itmp

          event_i   "i", 2, iwhen, idur * itmp, iamp, ipch

ictr2     =         ictr2 + 1
          if( ictr2 <= ievents_b ) igoto theme_b

ictr      =         ictr + 1
          if( ictr <= ievents_a ) igoto theme_a

          endin

          instr     2

a2        oscil     p4 * 8, p5, 1
          outall    a2/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7

; Structure of a theme table
; [0] = start time
; [1] = duration
; [2] = note, in half steps relative to starting base pitch
; [3] = amplitude

f 30 0 4 -2 0 2 0 316.225  ; GEN2
f 31 0 4 -2 2 2 4 446.685  ; GEN2
f 32 0 4 -2 4 1.5 2 630.967  ; GEN2
f 33 0 4 -2 5.5 0.5 -3 891.250  ; GEN2
f 34 0 4 -2 6 2 0 1258.92  ; GEN2

f 40 0 4 -2 0 1.08 0 1.584  ; GEN2
f 41 0 4 -2 1.5 .375 2 1.258  ; GEN2
f 42 0 4 -2 2 .75 -1 1  ; GEN2
f 43 0 4 -2 3 .75 0 .794  ; GEN2
f 44 0 4 -2 4 0 0 0  ; GEN2/required for theme duration to equal 4

t 0 60

; Theme A * Theme B
i 1 0 0 1 30 34 40 44 8.05 60

; Theme A * Theme B != Theme B * Theme A * Not Commutative
i 1 10 0 1 40 44 30 34 8.05 60
f 0 14
e
</CsScore>
</CsoundSynthesizer>
