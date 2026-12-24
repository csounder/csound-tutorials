<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cla-riley-in-c.csd: Terry Riley: In C (1964)
; Stefano Valli. From The Csound Catalog: Classic Works in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Terry Riley, In C (1964): 53 short patterns, played in order by any number of players,
; each repeating a pattern as often as he or she likes before going on.
; Csound realization by Stefano Valli (2009), released under the CC-by-sa license.
; Tables tested by Joachim Heintz, table reading by Andres Cabrera, CsoundQt version by Rene (2011).
; In CsoundQt the players were started and moved on by hand. Here instrument 3 is the
; conductor: it brings the nine players in one by one and moves each through the 53 patterns.

          zakinit   20, 1

; INITIALIZATION
gisin     ftgen     1, 0, 16384, 10, 1                          ; sine wave
gisqu     ftgen     2, 0, 16384, 10, 1, 0, .333, 0, .25, 0, .14285 ; square wave
gitri     ftgen     3, 0, 16384, 10, 1, 0, .11111, 0, .04, 0, .0204 ; triangle wave
gisaw     ftgen     4, 0, 16384, 10, 1, .5, .3333, .25, .2, .1666, .142857, .125, .111 ; sawtooth

; table that store pattern length
gipattdur ftgen     100, 0, 64, -2, 11, 22, 33, 44, 55, 66, 77, 88, 99, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
; pattern tables
; table dimension must be equal or higher of the table recorded numbers
; p6=legato 1 or 0
; middle C = 261.626 C4 Midi60 8.00
itab01    ftgen     101, 0, -54, -2, 0, 0, .1, 30000, 8.00, 0, .1, .9, 30000, 8.04, 0, 1, .1, 30000, 8.00, 0, 1.1, .9, \
                      30000, 8.04, 0, 2, .1, 30000, 8.00, 0, 2.1, .9, 30000, 8.04, 0, 3, .1, 30000, 8.00, -1, 3, -1, \
                      -1, -1, -1, -1, -1, -1, -1

itab02    ftgen     102, 0, -42, -2, 0, 0, 0.1, 30000, 8.00, 0, 0.1, 0.4, 30000, 8.04, 0, 0.5, 0.5, 30000, 8.05, 0, 1, \
                      1, 30000, 8.04, 0, 2, 0.1, 30000, 8.00, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab03    ftgen     103, 0, -36, -2, 0, 0.5, 0.5, 30000, 8.04, 0, 1, 0.5, 30000, 8.05, 0, 1.5, 0.5, 30000, 8.04, 0, 2, \
                      0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab04    ftgen     104, 0, -36, -2, 0, 0.5, 0.5, 30000, 8.04, 0, 1, 0.5, 30000, 8.05, 0, 1.5, 0.5, 30000, 8.07, 0, 2, \
                      0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab05    ftgen     105, 0, -36, -2, 0, 0, 0.5, 30000, 8.04, 0, 0.5, 0.5, 30000, 8.05, 0, 1, 0.5, 30000, 8.07, 0, 2, \
                      0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab06    ftgen     106, 0, -24, -2, 0, 0, 8, 30000, 9.00, 0, 8, 8, 30000, 9.00, -1, 8, -1, -1, -1, -1, -1, -1, -1, -1

itab07    ftgen     107, 0, -30, -2, 0, 3.5, 0.25, 30000, 8.00, 0, 3.75, 0.25, 30000, 8.00, 0, 4, 0.50, 30000, 8.00, \
                      -1, 9, -1, -1, -1, -1, -1, -1, -1, -1

itab08    ftgen     108, 0, -30, -2, 0, 0, 6.00, 30000, 8.07, 0, 6, 8.00, 30000, 8.05, 0, 14, 6.00, 30000, 8.07, -1, \
                      14, -1, -1, -1, -1, -1, -1, -1, -1

itab09    ftgen     109, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 4, 0.25, 30000, 8.11, -1, \
                      4, -1, -1, -1, -1, -1, -1, -1, -1

itab10    ftgen     110, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab11    ftgen     111, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, \
                      30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1

itab12    ftgen     112, 0, -42, -2, 0, 0, 0.50, 30000, 8.05, 0, 0.5, 0.50, 30000, 8.07, 0, 1, 4.00, 30000, 8.11, 0, \
                      5, 1.00, 30000, 9.00, 0, 6, 0.50, 30000, 8.05, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1

itab13    ftgen     113, 0, -54, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.75, 30000, 8.07, 0, 1, 0.25, 30000, 8.07, 0, \
                      1.25, 0.25, 30000, 8.05, 0, 1.5, 0.50, 30000, 8.07, 0, 2.75, 3.25, 30000, 8.07, 0, 6, 0.25, \
                      30000, 8.11, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1

itab14    ftgen     114, 0, -42, -2, 0, 0, 4.00, 30000, 9.00, 0, 4, 4.00, 30000, 8.11, 0, 8, 4.00, 30000, 8.07, 0, 12, \
                      4.00, 30000, 8.06, 0, 16, 4.00, 30000, 9.00, -1, 16, -1, -1, -1, -1, -1, -1, -1, -1

itab15    ftgen     115, 0, -24, -2, 0, 0, 0.25, 30000, 8.07, 0, 4, 0.25, 30000, 8.07, -1, 4, -1, -1, -1, -1, -1, -1, -1, -1

itab16    ftgen     116, 0, -42, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.11, 0, 0.5, 0.25, 30000, 9.00, \
                      0, 0.75, 0.25, 30000, 8.11, 0, 1, 0.25, 30000, 8.07, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1

itab17    ftgen     117, 0, -48, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 9.00, 0, 0.5, 0.25, 30000, 8.11, \
                      0, 0.75, 0.25, 30000, 9.00, 0, 1, 0.25, 30000, 8.11, 0, 1.5, 0.25, 30000, 8.11, -1, 1.5, -1, -1, \
                      -1, -1, -1, -1, -1, -1

itab18    ftgen     118, 0, -54, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, \
                      0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 8.04, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 0.25, \
                      30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab19    ftgen     119, 0, -30, -2, 0, 0, 1.50, 0, 8.04, 0, 1.5, 1.50, 30000, 9.07, 0, 3, 1.50, 0, 8.04, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1

itab20    ftgen     120, 0, -78, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, \
                      0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 7.07, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 1.00, \
                      30000, 8.06, 0, 3, 1.00, 30000, 8.04, 0, 4, 1.00, 30000, 8.06, 0, 5, 1.00, 30000, 8.04, 0, 6, \
                      0.25, 30000, 8.04, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1

itab21    ftgen     121, 0, -24, -2, 0, 0, 3.00, 30000, 8.06, 0, 3, 3.00, 30000, 8.06, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1

itab22    ftgen     122, 0, -72, -2, 0, 0, 1.50, 30000, 8.04, 0, 1.5, 1.50, 30000, 8.04, 0, 3, 1.50, 30000, 8.04, 0, \
                      4.5, 1.50, 30000, 8.04, 0, 6, 1.50, 30000, 8.04, 0, 7.5, 1.50, 30000, 8.06, 0, 9, 1.50, 30000, \
                      8.07, 0, 10.5, 1.50, 30000, 8.09, 0, 12, 0.50, 30000, 8.11, 0, 12.5, 1.50, 30000, 8.04, -1, \
                      12.5, -1, -1, -1, -1, -1, -1, -1, -1

itab23    ftgen     123, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 1.50, 30000, 8.06, 0, 2, 1.50, 30000, 8.06, 0, \
                      3.5, 1.50, 30000, 8.06, 0, 5, 1.50, 30000, 8.06, 0, 6.5, 1.50, 30000, 8.06, 0, 8, 1.50, 30000, \
                      8.07, 0, 9.5, 1.50, 30000, 8.09, 0, 11, 1.00, 30000, 8.11, 0, 12, 0.50, 30000, 8.04, -1, 12, -1, \
                      -1, -1, -1, -1, -1, -1, -1

itab24    ftgen     124, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 1.50, 30000, 8.07, 0, \
                      2.5, 1.50, 30000, 8.07, 0, 4, 1.50, 30000, 8.07, 0, 5.5, 1.50, 30000, 8.07, 0, 7, 1.50, 30000, \
                      8.07, 0, 8.5, 1.50, 30000, 8.09, 0, 10, 1.00, 30000, 8.11, 0, 11, 0.50, 30000, 8.04, -1, 11, -1, \
                      -1, -1, -1, -1, -1, -1, -1

itab25    ftgen     125, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, \
                      1.5, 1.50, 30000, 8.09, 0, 3, 1.50, 30000, 8.09, 0, 4.5, 1.50, 30000, 8.09, 0, 6, 1.50, 30000, \
                      8.09, 0, 7.5, 1.50, 30000, 8.09, 0, 9, 1.50, 30000, 8.11, 0, 10.5, 0.50, 30000, 8.04, -1, 10.5, \
                      -1, -1, -1, -1, -1, -1, -1, -1

itab26    ftgen     126, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, \
                      1.5, 0.50, 30000, 8.09, 0, 2, 1.50, 30000, 8.11, 0, 3.5, 1.50, 30000, 8.11, 0, 5, 1.50, 30000, \
                      8.11, 0, 6.5, 1.50, 30000, 8.11, 0, 8, 1.50, 30000, 8.11, 0, 9.5, 0.50, 30000, 8.04, -1, 9.5, \
                      -1, -1, -1, -1, -1, -1, -1, -1

itab27    ftgen     127, 0, -84, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, \
                      0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.04, 0, 1.75, 0.25, \
                      30000, 8.07, 0, 2, 0.25, 30000, 8.06, 0, 2.25, 0.25, 30000, 8.04, 0, 2.5, 0.25, 30000, 8.06, 0, \
                      2.75, 0.25, 30000, 8.04, 0, 3, 0.25, 30000, 8.04, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1

itab28    ftgen     128, 0, -54, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, \
                      0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 8.04, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 0.25, \
                      30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1

itab29    ftgen     129, 0, -36, -2, 0, 0, 3.00, 30000, 8.04, 0, 3, 3.00, 30000, 8.07, 0, 6, 3.00, 30000, 9.00, 0, 9, \
                      3.00, 30000, 8.04, -1, 9, -1, -1, -1, -1, -1, -1, -1, -1

itab30    ftgen     130, 0, -24, -2, 0, 0, 6.00, 30000, 9.00, 0, 6, 6.00, 30000, 9.00, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1

itab31    ftgen     131, 0, -54, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.07, \
                      0, 0.75, 0.25, 30000, 8.11, 0, 1, 0.25, 30000, 8.07, 0, 1.25, 0.25, 30000, 8.11, 0, 1.5, 0.25, \
                      30000, 8.07, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1

itab32    ftgen     132, 0, -60, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 3.25, 30000, 8.05, 0, 4.5, 1.50, \
                      30000, 8.07, 0, 6, 0.25, 30000, 8.05, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1

itab33    ftgen     133, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 1, 0.25, 30000, 8.07, -1, \
                      1, -1, -1, -1, -1, -1, -1, -1, -1

itab34    ftgen     134, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.07, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab35    ftgen     135, 0, -150, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, \
                      30000, 8.11, 0, 1.75, 0.25, 30000, 8.07, 0, 2, 0.25, 30000, 8.11, 0, 2.25, 0.25, 30000, 8.07, 0, \
                      6, 1.00, 30000, 8.10, 0, 7, 3.00, 30000, 9.07, 0, 10, 0.50, 30000, 9.09, 0, 10.5, 1.00, 30000, \
                      9.07, 0, 11.5, 0.50, 30000, 9.11, 0, 12, 1.50, 30000, 9.09, 0, 13.5, 0.50, 30000, 9.07, 0, 14, \
                      3.00, 30000, 9.04, 0, 17, 0.50, 30000, 9.07, 0, 17.5, 3.50, 30000, 9.06, 0, 23.5, 2.50, 30000, \
                      9.04, 0, 26, 6.00, 30000, 9.05, 0, 32, 0.25, 30000, 8.05, -1, 32, -1, -1, -1, -1, -1, -1, -1, -1

itab36    ftgen     136, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, \
                      30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1

itab37    ftgen     137, 0, -30, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab38    ftgen     138, 0, -36, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      0, 0.75, 0.25, 30000, 8.05, -1, 0.75, -1, -1, -1, -1, -1, -1, -1, -1

itab39    ftgen     139, 0, -54, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 9.00, 0, 1.5, 0.25, \
                      30000, 8.11, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1

itab40    ftgen     140, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.11, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab41    ftgen     141, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab42    ftgen     142, 0, -42, -2, 0, 0, 4.00, 30000, 9.00, 0, 4, 4.00, 30000, 8.11, 0, 8, 4.00, 30000, 8.09, 0, 12, \
                      4.00, 30000, 9.00, 0, 16, 4.00, 30000, 9.00, -1, 16, -1, -1, -1, -1, -1, -1, -1, -1

itab43    ftgen     143, 0, -72, -2, 0, 0, 0.25, 30000, 9.05, 0, 0.25, 0.25, 30000, 9.04, 0, 0.5, 0.25, 30000, 9.05, \
                      0, 0.75, 0.25, 30000, 9.04, 0, 1, 0.50, 30000, 9.04, 0, 1.5, 0.50, 30000, 9.04, 0, 2, 0.50, \
                      30000, 9.04, 0, 2.5, 0.25, 30000, 9.05, 0, 2.75, 0.25, 30000, 9.04, 0, 3, 0.25, 30000, 9.05, -1, \
                      3, -1, -1, -1, -1, -1, -1, -1, -1

itab44    ftgen     144, 0, -42, -2, 0, 0, 0.50, 30000, 9.05, 0, 0.5, 1.00, 30000, 9.04, 0, 1.5, 0.50, 30000, 9.04, 0, \
                      2, 1.00, 30000, 9.00, 0, 3, 0.50, 30000, 9.05, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1

itab45    ftgen     145, 0, -36, -2, 0, 0, 1.00, 30000, 9.02, 0, 1, 1.00, 30000, 9.02, 0, 2, 1.00, 30000, 8.07, 0, 3, \
                      1.00, 30000, 9.02, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1

itab46    ftgen     146, 0, -84, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 9.02, 0, 0.5, 0.25, 30000, 9.04, \
                      0, 0.75, 0.25, 30000, 9.02, 0, 1.5, 0.50, 30000, 8.07, 0, 2.5, 0.50, 30000, 8.07, 0, 3.5, 0.50, \
                      30000, 8.07, 0, 4, 0.25, 30000, 8.07, 0, 4.25, 0.25, 30000, 9.02, 0, 4.5, 0.25, 30000, 9.04, 0, \
                      4.75, 0.25, 30000, 9.02, 0, 5, 0.25, 30000, 8.07, -1, 5, -1, -1, -1, -1, -1, -1, -1, -1

itab47    ftgen     147, 0, -36, -2, 0, 0, 0.25, 30000, 9.02, 0, 0.25, 0.25, 30000, 9.04, 0, 0.5, 0.50, 30000, 9.02, \
                      0, 1, 0.25, 30000, 9.02, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1

itab48    ftgen     148, 0, -36, -2, 0, 0, 6.00, 30000, 8.07, 0, 6, 4.00, 30000, 8.07, 0, 10, 5.00, 30000, 8.05, 0, \
                      15, 6.00, 30000, 8.07, -1, 15, -1, -1, -1, -1, -1, -1, -1, -1

itab49    ftgen     149, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, \
                      0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.10, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, \
                      30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1

itab50    ftgen     150, 0, -30, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab51    ftgen     151, 0, -36, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, \
                      0, 0.75, 0.25, 30000, 8.05, -1, 0.75, -1, -1, -1, -1, -1, -1, -1, -1

itab52    ftgen     152, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.10, 0, 0.5, 0.25, 30000, 8.07, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

itab53    ftgen     153, 0, -30, -2, 0, 0, 0.25, 30000, 8.10, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, \
                      -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1

; MACROS

          instr     1                                           ; the knobs
gkBPM     init      130                                         ; Tempo (eighth notes are twice this), 60 to 200
gkSec     init      14                                          ; Seconds on each pattern, 4 to 60
gkmetrovol init      0.43                                       ; The pulse, 0 to 0.86
gkvol1    init      1                                           ; Player 1: Voice, oo, 0 to 1
gkvol2    init      1                                           ; Player 2: Bell FM, 0 to 1
gkvol3    init      0.818182                                    ; Player 3: Sawtooth FM, 0 to 1
gkvol4    init      1                                           ; Player 4: Plucked string, 0 to 1
gkvol5    init      1                                           ; Player 5: Soft reed, 0 to 1
gkvol6    init      1                                           ; Player 6: Voice, ah, 0 to 1
gkvol7    init      1                                           ; Player 7: Bright FM, 0 to 1
gkvol8    init      1                                           ; Player 8: Slow reed, 0 to 1
gkvol9    init      1                                           ; Player 9: Bright string, 0 to 1
gktimi    init      0.01                                        ; Loose timing, 0 to 0.5
gkinte    init      0.01                                        ; Uneven loudness, 0 to 1
gkpppfff  init      1                                           ; Volume of all players, 0.01 to 2
gkwet     init      0.4                                         ; Reverb: dry to wet, 0 to 1
gkfblvl   init      0.6                                         ; Reverb: size of the room, 0 to 0.95
gkfcoff   init      12000                                       ; Reverb: brightness, 200 to 18000
gkpan1    init      0.010101
gkpan2    init      0.79798
gkpan3    init      0.070707
gkpan4    init      0.777778
gkpan5    init      0
gkpan6    init      0.79798
gkpan7    init      0.060606
gkpan8    init      0.79798
gkpan9    init      0.10101
gkc1      init      0
gkc2      init      0
gkc3      init      1                                           ; the pulse in octave 7: 1 = on
gkc4      init      1                                           ; the pulse in octave 8: 1 = on
gkc5      init      0
gkc6      init      1                                           ; the pulse in octave 10: 1 = on
gkc7      init      1                                           ; the pulse in octave 11: 1 = on
gkc8      init      0                                           ; the pulse in octave 12: 1 = on
          endin

          instr     3                                           ; the conductor
ksec      =         limit(gkSec, 1, 600)
kpos1     init      0.00                                        ; player 1: the place in the piece, in patterns
kpos1     =         kpos1 + 1/(ksec*kr)
gkpatt_index1 =         limit(int(kpos1), 0, 52)
gkOnOff1  =         (kpos1 > 0 && kpos1 < 53 ? 1 : 0)
kpos2     init      0.15                                        ; player 2: the place in the piece, in patterns
kpos2     =         kpos2 + 1/(ksec*kr)
gkpatt_index2 =         limit(int(kpos2), 0, 52)
gkOnOff2  =         (kpos2 > 0 && kpos2 < 53 ? 1 : 0)
kpos3     init      -0.40                                       ; player 3: the place in the piece, in patterns
kpos3     =         kpos3 + 1/(ksec*kr)
gkpatt_index3 =         limit(int(kpos3), 0, 52)
gkOnOff3  =         (kpos3 > 0 && kpos3 < 53 ? 1 : 0)
kpos4     init      -0.20                                       ; player 4: the place in the piece, in patterns
kpos4     =         kpos4 + 1/(ksec*kr)
gkpatt_index4 =         limit(int(kpos4), 0, 52)
gkOnOff4  =         (kpos4 > 0 && kpos4 < 53 ? 1 : 0)
kpos5     init      -1.10                                       ; player 5: the place in the piece, in patterns
kpos5     =         kpos5 + 1/(ksec*kr)
gkpatt_index5 =         limit(int(kpos5), 0, 52)
gkOnOff5  =         (kpos5 > 0 && kpos5 < 53 ? 1 : 0)
kpos6     init      -0.95                                       ; player 6: the place in the piece, in patterns
kpos6     =         kpos6 + 1/(ksec*kr)
gkpatt_index6 =         limit(int(kpos6), 0, 52)
gkOnOff6  =         (kpos6 > 0 && kpos6 < 53 ? 1 : 0)
kpos7     init      -1.45                                       ; player 7: the place in the piece, in patterns
kpos7     =         kpos7 + 1/(ksec*kr)
gkpatt_index7 =         limit(int(kpos7), 0, 52)
gkOnOff7  =         (kpos7 > 0 && kpos7 < 53 ? 1 : 0)
kpos8     init      -1.30                                       ; player 8: the place in the piece, in patterns
kpos8     =         kpos8 + 1/(ksec*kr)
gkpatt_index8 =         limit(int(kpos8), 0, 52)
gkOnOff8  =         (kpos8 > 0 && kpos8 < 53 ? 1 : 0)
kpos9     init      -2.15                                       ; player 9: the place in the piece, in patterns
kpos9     =         kpos9 + 1/(ksec*kr)
gkpatt_index9 =         limit(int(kpos9), 0, 52)
gkOnOff9  =         (kpos9 > 0 && kpos9 < 53 ? 1 : 0)
          endin

; Tab readers
          instr     2                                           ; Tab reader
; find duration of patterns stored into tables
; read the table pattern length to find the value of the loop
; lenght of Patterns are analized then stored into a ftable 1
; Do not use values of -1 in the external file unless used for repeat section

          if p4 == 0 goto calcul                                ; Just in case...
iipattdur init      0
ipointpattern init      0
back:
iipattdur table     ipointpattern, 100 + p4
          if (iipattdur == -1) igoto calcul
ipointpattern =         ipointpattern+1
          igoto back
calcul:
iipattdur table     ipointpattern+1, 100 + p4
          tableiw   iipattdur, p4, 100
          turnoff
          endin

; Control
          instr     98                                          ; initialize some variables

gkpatt_index1 init      0
gkpatt_duration01 table     gkpatt_index1+1, gipattdur
gkpatt_duration_new01 =         gkpatt_duration01
gkpatt_index2 init      0
gkpatt_duration02 table     gkpatt_index2+1, gipattdur
gkpatt_duration_new02 =         gkpatt_duration02
gkpatt_index3 init      0
gkpatt_duration03 table     gkpatt_index3+1, gipattdur
gkpatt_duration_new03 =         gkpatt_duration03
gkpatt_index4 init      0
gkpatt_duration04 table     gkpatt_index4+1, gipattdur
gkpatt_duration_new04 =         gkpatt_duration04
gkpatt_index5 init      0
gkpatt_duration05 table     gkpatt_index5+1, gipattdur
gkpatt_duration_new05 =         gkpatt_duration05
gkpatt_index6 init      0
gkpatt_duration06 table     gkpatt_index6+1, gipattdur
gkpatt_duration_new06 =         gkpatt_duration06
gkpatt_index7 init      0
gkpatt_duration07 table     gkpatt_index7+1, gipattdur
gkpatt_duration_new07 =         gkpatt_duration07
gkpatt_index8 init      0
gkpatt_duration08 table     gkpatt_index8+1, gipattdur
gkpatt_duration_new08 =         gkpatt_duration08
gkpatt_index9 init      0
gkpatt_duration09 table     gkpatt_index9+1, gipattdur
gkpatt_duration_new09 =         gkpatt_duration09
          turnoff
          endin

          instr     99                                          ; Control

kPulse    metro     (2*gkBPM/60)
kpulse_quantize metro     (2*gkBPM/60)

          if (gkc1 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 5.00
          endif
          if (gkc2 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 6.00
          endif
          if (gkc3 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 7.00
          endif
          if (gkc4 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 8.00
          endif
          if (gkc5 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 9.00
          endif
          if (gkc6 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 10.00
          endif
          if (gkc7 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 11.00
          endif
          if (gkc8 == 1) then
          schedkwhen kPulse, -1, -1, 300, 0, 15/gkBPM, gkmetrovol*.1, 12.00
          endif

          if (kpulse_quantize = 1) then
ktrigOn1  trigger   gkOnOff1, 0.5, 0
          schedkwhen ktrigOn1, 0, 0, 101, 0, -1
          endif

ktrigOff1 trigger   gkOnOff1, 0.5, 1
          schedkwhen ktrigOff1, 0, 0, -101, 0, 1
          schedkwhen ktrigOff1, 0, 0, -201, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn2  trigger   gkOnOff2, 0.5, 0
          schedkwhen ktrigOn2, 0, 0, 102, 0, -1
          endif

ktrigOff2 trigger   gkOnOff2, 0.5, 1
          schedkwhen ktrigOff2, 0, 0, -102, 0, 1
          schedkwhen ktrigOff2, 0, 0, -202, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn3  trigger   gkOnOff3, 0.5, 0
          schedkwhen ktrigOn3, 0, 0, 103, 0, -1
          endif

ktrigOff3 trigger   gkOnOff3, 0.5, 1
          schedkwhen ktrigOff3, 0, 0, -103, 0, 1
          schedkwhen ktrigOff3, 0, 0, -203, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn4  trigger   gkOnOff4, 0.5, 0
          schedkwhen ktrigOn4, 0, 0, 104, 0, -1
          endif

ktrigOff4 trigger   gkOnOff4, 0.5, 1
          schedkwhen ktrigOff4, 0, 0, -104, 0, 1
          schedkwhen ktrigOff4, 0, 0, -204, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn5  trigger   gkOnOff5, 0.5, 0
          schedkwhen ktrigOn5, 0, 0, 105, 0, -1
          endif

ktrigOff5 trigger   gkOnOff5, 0.5, 1
          schedkwhen ktrigOff5, 0, 0, -105, 0, 1
          schedkwhen ktrigOff5, 0, 0, -205, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn6  trigger   gkOnOff6, 0.5, 0
          schedkwhen ktrigOn6, 0, 0, 106, 0, -1
          endif

ktrigOff6 trigger   gkOnOff6, 0.5, 1
          schedkwhen ktrigOff6, 0, 0, -106, 0, 1
          schedkwhen ktrigOff6, 0, 0, -206, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn7  trigger   gkOnOff7, 0.5, 0
          schedkwhen ktrigOn7, 0, 0, 107, 0, -1
          endif

ktrigOff7 trigger   gkOnOff7, 0.5, 1
          schedkwhen ktrigOff7, 0, 0, -107, 0, 1
          schedkwhen ktrigOff7, 0, 0, -207, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn8  trigger   gkOnOff8, 0.5, 0
          schedkwhen ktrigOn8, 0, 0, 108, 0, -1
          endif

ktrigOff8 trigger   gkOnOff8, 0.5, 1
          schedkwhen ktrigOff8, 0, 0, -108, 0, 1
          schedkwhen ktrigOff8, 0, 0, -208, 0, 1
          if (kpulse_quantize = 1) then
ktrigOn9  trigger   gkOnOff9, 0.5, 0
          schedkwhen ktrigOn9, 0, 0, 109, 0, -1
          endif

ktrigOff9 trigger   gkOnOff9, 0.5, 1
          schedkwhen ktrigOff9, 0, 0, -109, 0, 1
          schedkwhen ktrigOff9, 0, 0, -209, 0, 1

          endin

          instr     101
gkp101    init      0
gkp201    init      0
gkp301    init      0
gkp401    init      0
gkp501    init      0
gkp601    init      0
gkphs01   init      1
kcambio   metro     gkBPM / (gkpatt_duration01 * 60)

gkpatt_duration_new01 table     gkpatt_index1+1, gipattdur

gktablepatt01 =         gkpatt_index1 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  201, 0, 0
          schedkwhen 1, 0, -1, 201, 0, -3, gktablepatt01, gkpatt_duration_new01
gkpatt_duration01 =         gkpatt_duration_new01
nothing:
          endin

          instr     102
gkp102    init      0
gkp202    init      0
gkp302    init      0
gkp402    init      0
gkp502    init      0
gkp602    init      0
gkphs02   init      1
kcambio   metro     gkBPM / (gkpatt_duration02 * 60)

gkpatt_duration_new02 table     gkpatt_index2+1, gipattdur

gktablepatt02 =         gkpatt_index2 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  202, 0, 0
          schedkwhen 1, 0, -1, 202, 0, -3, gktablepatt02, gkpatt_duration_new02
gkpatt_duration02 =         gkpatt_duration_new02
nothing:
          endin

          instr     103
gkp103    init      0
gkp203    init      0
gkp303    init      0
gkp403    init      0
gkp503    init      0
gkp603    init      0
gkphs03   init      1
kcambio   metro     gkBPM / (gkpatt_duration03 * 60)

gkpatt_duration_new03 table     gkpatt_index3+1, gipattdur

gktablepatt03 =         gkpatt_index3 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  203, 0, 0
          schedkwhen 1, 0, -1, 203, 0, -3, gktablepatt03, gkpatt_duration_new03
gkpatt_duration03 =         gkpatt_duration_new03
nothing:
          endin

          instr     104
gkp104    init      0
gkp204    init      0
gkp304    init      0
gkp404    init      0
gkp504    init      0
gkp604    init      0
gkphs04   init      1
kcambio   metro     gkBPM / (gkpatt_duration04 * 60)

gkpatt_duration_new04 table     gkpatt_index4+1, gipattdur

gktablepatt04 =         gkpatt_index4 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  204, 0, 0
          schedkwhen 1, 0, -1, 204, 0, -3, gktablepatt04, gkpatt_duration_new04
gkpatt_duration04 =         gkpatt_duration_new04
nothing:
          endin

          instr     105
gkp105    init      0
gkp205    init      0
gkp305    init      0
gkp405    init      0
gkp505    init      0
gkp605    init      0
gkphs05   init      1
kcambio   metro     gkBPM / (gkpatt_duration05 * 60)

gkpatt_duration_new05 table     gkpatt_index5+1, gipattdur

gktablepatt05 =         gkpatt_index5 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  205, 0, 0
          schedkwhen 1, 0, -1, 205, 0, -3, gktablepatt05, gkpatt_duration_new05
gkpatt_duration05 =         gkpatt_duration_new05
nothing:
          endin

          instr     106
gkp106    init      0
gkp206    init      0
gkp306    init      0
gkp406    init      0
gkp506    init      0
gkp606    init      0
gkphs06   init      1
kcambio   metro     gkBPM / (gkpatt_duration06 * 60)

gkpatt_duration_new06 table     gkpatt_index6+1, gipattdur

gktablepatt06 =         gkpatt_index6 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  206, 0, 0
          schedkwhen 1, 0, -1, 206, 0, -3, gktablepatt06, gkpatt_duration_new06
gkpatt_duration06 =         gkpatt_duration_new06
nothing:
          endin

          instr     107
gkp107    init      0
gkp207    init      0
gkp307    init      0
gkp407    init      0
gkp507    init      0
gkp607    init      0
gkphs07   init      1
kcambio   metro     gkBPM / (gkpatt_duration07 * 60)

gkpatt_duration_new07 table     gkpatt_index7+1, gipattdur

gktablepatt07 =         gkpatt_index7 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  207, 0, 0
          schedkwhen 1, 0, -1, 207, 0, -3, gktablepatt07, gkpatt_duration_new07
gkpatt_duration07 =         gkpatt_duration_new07
nothing:
          endin

          instr     108
gkp108    init      0
gkp208    init      0
gkp308    init      0
gkp408    init      0
gkp508    init      0
gkp608    init      0
gkphs08   init      1
kcambio   metro     gkBPM / (gkpatt_duration08 * 60)

gkpatt_duration_new08 table     gkpatt_index8+1, gipattdur

gktablepatt08 =         gkpatt_index8 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  208, 0, 0
          schedkwhen 1, 0, -1, 208, 0, -3, gktablepatt08, gkpatt_duration_new08
gkpatt_duration08 =         gkpatt_duration_new08
nothing:
          endin

          instr     109
gkp109    init      0
gkp209    init      0
gkp309    init      0
gkp409    init      0
gkp509    init      0
gkp609    init      0
gkphs09   init      1
kcambio   metro     gkBPM / (gkpatt_duration09 * 60)

gkpatt_duration_new09 table     gkpatt_index9+1, gipattdur

gktablepatt09 =         gkpatt_index9 + 101

          if (kcambio = 1) then
          kgoto stopstart
          else
          kgoto nothing
          endif
stopstart:

          turnoff2  209, 0, 0
          schedkwhen 1, 0, -1, 209, 0, -3, gktablepatt09, gkpatt_duration_new09
gkpatt_duration09 =         gkpatt_duration_new09
nothing:
          endin

          instr     201
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs01   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs01 * k(p5)
ktrig     timedseq  kphs, p4, gkp101, gkp201, gkp301, gkp401, gkp501
gkdur01   =         (60/gkBPM) * gkp301
          schedkwhen ktrig, -1, -1, 301 + .001 * ktiming, ktiming, gkdur01, gkp401/32768 * gkvol1 * gkpppfff * kvolvar, gkp501
          endin

          instr     202
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs02   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs02 * k(p5)
ktrig     timedseq  kphs, p4, gkp102, gkp202, gkp302, gkp402, gkp502
gkdur02   =         (60/gkBPM) * gkp302
          schedkwhen ktrig, -1, -1, 302 + .001 * ktiming, ktiming, gkdur02, gkp402/32768 * gkvol2 * gkpppfff * kvolvar, gkp502
          endin

          instr     203
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs03   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs03 * k(p5)
ktrig     timedseq  kphs, p4, gkp103, gkp203, gkp303, gkp403, gkp503
gkdur03   =         (60/gkBPM) * gkp303
          schedkwhen ktrig, -1, -1, 303 + .001 * ktiming, ktiming, gkdur03, gkp403/32768 * gkvol3 * gkpppfff * kvolvar, gkp503
          endin

          instr     204
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs04   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs04 * k(p5)
ktrig     timedseq  kphs, p4, gkp104, gkp204, gkp304, gkp404, gkp504
gkdur04   =         (60/gkBPM) * gkp304
          schedkwhen ktrig, -1, -1, 304 + .001 * ktiming, ktiming, gkdur04, gkp404/32768 * gkvol4 * gkpppfff * kvolvar, gkp504
          endin

          instr     205
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs05   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs05 * k(p5)
ktrig     timedseq  kphs, p4, gkp105, gkp205, gkp305, gkp405, gkp505
gkdur05   =         (60/gkBPM) * gkp305
          schedkwhen ktrig, -1, -1, 305 + .001 * ktiming, ktiming, gkdur05, gkp405/32768 * gkvol5 * gkpppfff * kvolvar, gkp505
          endin

          instr     206
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs06   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs06 * k(p5)
ktrig     timedseq  kphs, p4, gkp106, gkp206, gkp306, gkp406, gkp506
gkdur06   =         (60/gkBPM) * gkp306
          schedkwhen ktrig, -1, -1, 306 + .001 * ktiming, ktiming, gkdur06, gkp406/32768 * gkvol6 * gkpppfff * kvolvar, gkp506
          endin

          instr     207
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs07   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs07 * k(p5)
ktrig     timedseq  kphs, p4, gkp107, gkp207, gkp307, gkp407, gkp507
gkdur07   =         (60/gkBPM) * gkp307
          schedkwhen ktrig, -1, -1, 307 + .001 * ktiming, ktiming, gkdur07, gkp407/32768 * gkvol7 * gkpppfff * kvolvar, gkp507
          endin

          instr     208
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs08   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs08 * k(p5)
ktrig     timedseq  kphs, p4, gkp108, gkp208, gkp308, gkp408, gkp508
gkdur08   =         (60/gkBPM) * gkp308
          schedkwhen ktrig, -1, -1, 308 + .001 * ktiming, ktiming, gkdur08, gkp408/32768 * gkvol8 * gkpppfff * kvolvar, gkp508
          endin

          instr     209
ktiming   linrand   (30 / gkBPM) * gktimi
kinte     linrand   gkinte
kvolvar   =         (1 - gkinte) + kinte * 2
kphs      init      1

gkphs09   phasor    gkBPM / (k(p5)* 60)
kphs      =         gkphs09 * k(p5)
ktrig     timedseq  kphs, p4, gkp109, gkp209, gkp309, gkp409, gkp509
gkdur09   =         (60/gkBPM) * gkp309
          schedkwhen ktrig, -1, -1, 309 + .001 * ktiming, ktiming, gkdur09, gkp409/32768 * gkvol9 * gkpppfff * kvolvar, gkp509
          endin

; Audio Generators
          instr     300                                         ; Pulse Sound
inote     =         cpspch(p5)
kres      linseg    0, .005, p4, .01, p4*.8, p3-.1, p4*.67, .05, 0
kston     linseg    1.3, .01, .99, p3, 1

a1        oscil     kres, inote, 3, .5
a2        oscil     kres*.3, inote*2*kston, 3
a3        oscil     kres*.2, inote*.5*kston, 3
aenv      =         a1 + a2 + a3
          zawm      aenv, 0
          endin

          instr     301                                         ; Player 1
ktot      linseg    0, .01, 1, p3-.03, 1, .015, 0
inote     =         cpspch(p5)
ivol      =         p4 *.5

ares      fmvoice   ivol, inote, 1, 0, .002, 4, 3, 1, 1, 1, 3

kpanl     =         sqrt(1-gkpan1)
kpanr     =         sqrt(gkpan1)
          zaw       ares*kpanl*ktot, 1
          zaw       ares*kpanr*ktot, 2
          endin

          instr     302                                         ; Player 2
ktot      linseg    0, .01, 1, p3-.03, 1, .015, 0
inote     =         cpspch(p5)
ivol      =         p4 *.1
kmoden    expseg    inote*4.5, .1, inote *2.1, p3 - .1, inote *1.9
kenvelope linseg    0, .05, 1, .05, .95, p3-.20, .67, .05, 0
kmod      oscil     kmoden, inote*.5, 1

acarr     oscil     ivol, inote+kmod, 1
acarr     =         acarr * kenvelope

kpanl     =         sqrt(1-gkpan2)
kpanr     =         sqrt(gkpan2)
          zaw       acarr*kpanl*ktot, 3
          zaw       acarr*kpanr*ktot, 4
          endin

          instr     303                                         ; Player 3
ktot      linseg    0, .01, 1, p3-.03, 1, .015, 0
inote     =         cpspch(p5)
ivol      =         p4 *.3
kenvelope linseg    0, .08, 1, .05, .95, p3-.20, .67, .05, 0
kpw       expseg    .001, p3, .6

ares      vco       inote*.25, inote, 3, kpw
acarr     oscil     ivol, inote+ares, 3
acarr     =         acarr * kenvelope

kpanl     =         sqrt(1-gkpan3)
kpanr     =         sqrt(gkpan3)
          zaw       acarr*kpanl*ktot, 5
          zaw       acarr*kpanr*ktot, 6
          endin

          instr     304                                         ; Player 4
iplk1     =         .27
iplk2     =         .2
ivel      =         p4 *.25
kamp      linseg    ivel*.1, .01, ivel, p3-.05, ivel*.5, .01, 0 ; envelope
kamp1     linseg    ivel*.05, .008, ivel*.15, p3-.05, ivel*.01, .01, ivel*.01 ; envelope
icps      =         cpspch(p5)
kpick1    =         .70
kpick3    =         .88
krefl     =         .4

apickup1  wgpluck2  iplk1, kamp*2, icps, kpick1, krefl
apickup3h wgpluck2  iplk2, kamp*.7, icps*2.01, kpick3, krefl
apickup3l wgpluck2  iplk2, kamp1*.7, icps*1.98, kpick3, krefl
aout      =         apickup1 +apickup3h + apickup3l
abass     butterlp  aout, 6000
amid      butterbp  aout, 3500, 200
amid      =         3*amid

kpanl     =         sqrt(1-gkpan4)
kpanr     =         sqrt(gkpan4)
          zaw       (abass+amid)*kpanl, 7
          zaw       (abass+amid)*kpanr, 8
          endin

          instr     305                                         ; Player 5
ktot      linseg    0, .09, 1, p3-.03, 1, .015, 0
inote     =         cpspch(p5)
ivol      =         p4 *.05
kenvelope linseg    0, .09, 1, p3-.15, .97, .05, 0
kbtt      line      1.2, p3, .6
kmod      oscil     kbtt, inote * .5, 3

acarr     oscil     (kmod*ivol), inote, 1

kpanl     =         sqrt(1-gkpan5)
kpanr     =         sqrt(gkpan5)
          zaw       acarr*kpanl*ktot, 9
          zaw       acarr*kpanr*ktot, 10
          endin

          instr     306                                         ; Player 6
ktot      linseg    0, .01, 1, p3-.03, 1, .015, 0
inote     =         cpspch(p5)
ivol      =         p4 *.6

ares      fmvoice   ivol, inote, 11, 0, .03, 4, 3, 1, 1, 1, 3

kpanl     =         sqrt(1-gkpan6)
kpanr     =         sqrt(gkpan6)
          zaw       ares*kpanl*ktot, 11
          zaw       ares*kpanr*ktot, 12
          endin

          instr     307                                         ; Player 7
ktot      linseg    0, .05, 1, p3-.7, 1, .02, 0
inote     =         cpspch(p5)
ivol      =         p4 *.5
kmoden    expseg    inote*4.2, .1, inote *2.15, p3 - .1, inote *1.87
kenvelope linseg    0, .1, 1, .02, .91, p3-.20, .87, .08, 0
kmod      oscil     kmoden, inote*.51, 1

acarr     oscil     ivol, inote+kmod, 1
acarr     =         acarr * kenvelope

kpanl     =         sqrt(1-gkpan7)
kpanr     =         sqrt(gkpan7)
          zaw       acarr*kpanl*ktot, 13
          zaw       acarr*kpanr*ktot, 14
          endin

          instr     308                                         ; Player 8
ktot      linseg    0, .2, 1, p3-.3, 1, .1, 0
inote     =         cpspch(p5)
ivol      =         p4 *.1
kenvelope linseg    0, .096, 1, p3-.15, .97, .1, 0
kbtt      line      .7, p3, 1.1
kmod      oscil     kbtt, inote *2, 3

acarr     oscil     (kmod*ivol), inote, 1

kpanl     =         sqrt(1-gkpan8)
kpanr     =         sqrt(gkpan8)
          zaw       acarr*kpanl*ktot, 15
          zaw       acarr*kpanr*ktot, 16
          endin

          instr     309                                         ; Player 9
iplk1     =         .37
iplk2     =         .15
ivel      =         p4 *.25
kamp      linseg    ivel*.1, .01, ivel, p3-.05, ivel*.5, .01, 0 ; envelope
kamp1     linseg    ivel*.05, .008, ivel*.15, p3-.05, ivel*.01, .01, ivel*.01 ; envelope
icps      =         cpspch(p5)
kpick1    =         .50
kpick3    =         .99
krefl     =         .4

apickup1  wgpluck2  iplk1, kamp*2, icps, kpick1, krefl
apickup3h wgpluck2  iplk2, kamp*.4, icps*2.3, kpick3, krefl
apickup3l wgpluck2  iplk2, kamp1*.9, icps*1.97, kpick3, krefl
aout      =         apickup1 +apickup3h + apickup3l
abass     butterlp  aout, 4000
amid      butterbp  aout, 1000, 100
amid      =         3*amid

kpanl     =         sqrt(1-gkpan9)
kpanr     =         sqrt(gkpan9)
          zaw       (abass+amid)*kpanl, 17
          zaw       (abass+amid)*kpanr, 18
          endin

          instr     400                                         ; mixer
apulse    zar       0
a1l       zar       1
a1r       zar       2
a2l       zar       3
a2r       zar       4
a3l       zar       5
a3r       zar       6
a4l       zar       7
a4r       zar       8
a5l       zar       9
a5r       zar       10
a6l       zar       11
a6r       zar       12
a7l       zar       13
a7r       zar       14
a8l       zar       15
a8r       zar       16
a9l       zar       17
a9r       zar       18

k1correction init      1
k2correction init      1
k3correction init      1
k4correction init      1
k5correction init      1
k6correction init      1
k7correction init      1
k8correction init      1
k9correction init      1

galeft    =         apulse + a1l * k1correction + a2l * k2correction + a3l * k2correction + a4l * k4correction + a5l * k5correction + a6l * k6correction + a7l * k1correction + a8l * k8correction + a9l * k9correction
garight   =         apulse + a1r * k1correction + a2r * k2correction + a3r * k2correction + a4r * k4correction + a5r * k5correction + a6r * k6correction + a7r * k7correction + a8r * k8correction + a9r * k9correction
          zacl      0, 19
          endin

          instr     401                                         ; Reverb
; room
ipitchm   =         1
gaoutL, gaoutR reverbsc  galeft, garight, gkfblvl, gkfcoff, sr, ipitchm
gaeffLH   =         (galeft * (1 -gkwet) + gaoutL * gkwet)
gaeffRH   =         (garight * (1 -gkwet) + gaoutR * gkwet)
          outs      gaeffLH, gaeffRH
          endin
</CsInstruments>
<CsScore>
; 53 patterns of 14 seconds; the players come in one by one and go out one by one

i 1 0 800  ; Interface

; inst sta dur Insnum
i 2    0   1   1
i 2    0   1   2
i 2    0   1   3
i 2    0   1   4
i 2    0   1   5
i 2    0   1   6
i 2    0   1   7
i 2    0   1   8
i 2    0   1   9
i 2    0   1   10
i 2    0   1   11
i 2    0   1   12
i 2    0   1   13
i 2    0   1   14
i 2    0   1   15
i 2    0   1   16
i 2    0   1   17
i 2    0   1   18
i 2    0   1   19
i 2    0   1   20
i 2    0   1   21
i 2    0   1   22
i 2    0   1   23
i 2    0   1   24
i 2    0   1   25
i 2    0   1   26
i 2    0   1   27
i 2    0   1   28
i 2    0   1   29
i 2    0   1   30
i 2    0   1   31
i 2    0   1   32
i 2    0   1   33
i 2    0   1   34
i 2    0   1   35
i 2    0   1   36
i 2    0   1   37
i 2    0   1   38
i 2    0   1   39
i 2    0   1   40
i 2    0   1   41
i 2    0   1   42
i 2    0   1   43
i 2    0   1   44
i 2    0   1   45
i 2    0   1   46
i 2    0   1   47
i 2    0   1   48
i 2    0   1   49
i 2    0   1   50
i 2    0   1   51
i 2    0   1   52
i 2    0   1   53

i 98  0 1
i 3   0 800  ; Conductor
i 99  0 800
i 400 0 800
i 401 0 800
</CsScore>
</CsoundSynthesizer>
