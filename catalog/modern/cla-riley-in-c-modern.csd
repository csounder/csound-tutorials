<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cla-riley-in-c-modern.csd: Terry Riley: In C (1964)
// Stefano Valli. From The Csound Catalog: Classic Works in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Terry Riley, In C (1964): 53 short patterns, played in order by any number of players,
// each repeating a pattern as often as he or she likes before going on.
// Csound realization by Stefano Valli (2009), released under the CC-by-sa license.
// Tables tested by Joachim Heintz, table reading by Andres Cabrera, CsoundQt version by Rene (2011).
// In CsoundQt the players were started and moved on by hand. Here instrument 3 is the
// conductor: it brings the nine players in one by one and moves each through the 53 patterns.

zakinit 20, 1

// initialization
gsin@global:i = ftgen(1, 0, 16384, 10, 1) // sine wave
gsqu@global:i = ftgen(2, 0, 16384, 10, 1, 0, 0.333, 0, 0.25, 0, 0.14285) // square wave
gtri@global:i = ftgen(3, 0, 16384, 10, 1, 0, 0.11111, 0, 0.04, 0, 0.0204) // triangle wave
gsaw@global:i = ftgen(4, 0, 16384, 10, 1, 0.5, 0.3333, 0.25, 0.2, 0.1666, 0.142857, 0.125, 0.111) // sawtooth

// table that store pattern length
gpattdur@global:i = ftgen(100, 0, 64, -2, 11, 22, 33, 44, 55, 66, 77, 88, 99, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
// pattern tables
// table dimension must be equal or higher of the table recorded numbers
// p6=legato 1 or 0
// middle C = 261.626 C4 Midi60 8.00
tab01:i = ftgen(101, 0, -54, -2, 0, 0, 0.1, 30000, 8.00, 0, 0.1, 0.9, 30000, 8.04, 0, 1, 0.1, 30000, 8.00, 0, 1.1, 0.9, 30000, 8.04, 0, 2, 0.1, 30000, 8.00, 0, 2.1, 0.9, 30000, 8.04, 0, 3, 0.1, 30000, 8.00, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab02:i = ftgen(102, 0, -42, -2, 0, 0, 0.1, 30000, 8.00, 0, 0.1, 0.4, 30000, 8.04, 0, 0.5, 0.5, 30000, 8.05, 0, 1, 1, 30000, 8.04, 0, 2, 0.1, 30000, 8.00, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab03:i = ftgen(103, 0, -36, -2, 0, 0.5, 0.5, 30000, 8.04, 0, 1, 0.5, 30000, 8.05, 0, 1.5, 0.5, 30000, 8.04, 0, 2, 0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab04:i = ftgen(104, 0, -36, -2, 0, 0.5, 0.5, 30000, 8.04, 0, 1, 0.5, 30000, 8.05, 0, 1.5, 0.5, 30000, 8.07, 0, 2, 0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab05:i = ftgen(105, 0, -36, -2, 0, 0, 0.5, 30000, 8.04, 0, 0.5, 0.5, 30000, 8.05, 0, 1, 0.5, 30000, 8.07, 0, 2, 0.5, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab06:i = ftgen(106, 0, -24, -2, 0, 0, 8, 30000, 9.00, 0, 8, 8, 30000, 9.00, -1, 8, -1, -1, -1, -1, -1, -1, -1, -1)

tab07:i = ftgen(107, 0, -30, -2, 0, 3.5, 0.25, 30000, 8.00, 0, 3.75, 0.25, 30000, 8.00, 0, 4, 0.50, 30000, 8.00, -1, 9, -1, -1, -1, -1, -1, -1, -1, -1)

tab08:i = ftgen(108, 0, -30, -2, 0, 0, 6.00, 30000, 8.07, 0, 6, 8.00, 30000, 8.05, 0, 14, 6.00, 30000, 8.07, -1, 14, -1, -1, -1, -1, -1, -1, -1, -1)

tab09:i = ftgen(109, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 4, 0.25, 30000, 8.11, -1, 4, -1, -1, -1, -1, -1, -1, -1, -1)

tab10:i = ftgen(110, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab11:i = ftgen(111, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab12:i = ftgen(112, 0, -42, -2, 0, 0, 0.50, 30000, 8.05, 0, 0.5, 0.50, 30000, 8.07, 0, 1, 4.00, 30000, 8.11, 0, 5, 1.00, 30000, 9.00, 0, 6, 0.50, 30000, 8.05, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1)

tab13:i = ftgen(113, 0, -54, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.75, 30000, 8.07, 0, 1, 0.25, 30000, 8.07, 0, 1.25, 0.25, 30000, 8.05, 0, 1.5, 0.50, 30000, 8.07, 0, 2.75, 3.25, 30000, 8.07, 0, 6, 0.25, 30000, 8.11, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1)

tab14:i = ftgen(114, 0, -42, -2, 0, 0, 4.00, 30000, 9.00, 0, 4, 4.00, 30000, 8.11, 0, 8, 4.00, 30000, 8.07, 0, 12, 4.00, 30000, 8.06, 0, 16, 4.00, 30000, 9.00, -1, 16, -1, -1, -1, -1, -1, -1, -1, -1)

tab15:i = ftgen(115, 0, -24, -2, 0, 0, 0.25, 30000, 8.07, 0, 4, 0.25, 30000, 8.07, -1, 4, -1, -1, -1, -1, -1, -1, -1, -1)

tab16:i = ftgen(116, 0, -42, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.11, 0, 0.5, 0.25, 30000, 9.00, 0, 0.75, 0.25, 30000, 8.11, 0, 1, 0.25, 30000, 8.07, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1)

tab17:i = ftgen(117, 0, -48, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 9.00, 0, 0.5, 0.25, 30000, 8.11, 0, 0.75, 0.25, 30000, 9.00, 0, 1, 0.25, 30000, 8.11, 0, 1.5, 0.25, 30000, 8.11, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab18:i = ftgen(118, 0, -54, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, 0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 8.04, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 0.25, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab19:i = ftgen(119, 0, -30, -2, 0, 0, 1.50, 0, 8.04, 0, 1.5, 1.50, 30000, 9.07, 0, 3, 1.50, 0, 8.04, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab20:i = ftgen(120, 0, -78, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, 0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 7.07, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 1.00, 30000, 8.06, 0, 3, 1.00, 30000, 8.04, 0, 4, 1.00, 30000, 8.06, 0, 5, 1.00, 30000, 8.04, 0, 6, 0.25, 30000, 8.04, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1)

tab21:i = ftgen(121, 0, -24, -2, 0, 0, 3.00, 30000, 8.06, 0, 3, 3.00, 30000, 8.06, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab22:i = ftgen(122, 0, -72, -2, 0, 0, 1.50, 30000, 8.04, 0, 1.5, 1.50, 30000, 8.04, 0, 3, 1.50, 30000, 8.04, 0, 4.5, 1.50, 30000, 8.04, 0, 6, 1.50, 30000, 8.04, 0, 7.5, 1.50, 30000, 8.06, 0, 9, 1.50, 30000, 8.07, 0, 10.5, 1.50, 30000, 8.09, 0, 12, 0.50, 30000, 8.11, 0, 12.5, 1.50, 30000, 8.04, -1, 12.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab23:i = ftgen(123, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 1.50, 30000, 8.06, 0, 2, 1.50, 30000, 8.06, 0, 3.5, 1.50, 30000, 8.06, 0, 5, 1.50, 30000, 8.06, 0, 6.5, 1.50, 30000, 8.06, 0, 8, 1.50, 30000, 8.07, 0, 9.5, 1.50, 30000, 8.09, 0, 11, 1.00, 30000, 8.11, 0, 12, 0.50, 30000, 8.04, -1, 12, -1, -1, -1, -1, -1, -1, -1, -1)

tab24:i = ftgen(124, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 1.50, 30000, 8.07, 0, 2.5, 1.50, 30000, 8.07, 0, 4, 1.50, 30000, 8.07, 0, 5.5, 1.50, 30000, 8.07, 0, 7, 1.50, 30000, 8.07, 0, 8.5, 1.50, 30000, 8.09, 0, 10, 1.00, 30000, 8.11, 0, 11, 0.50, 30000, 8.04, -1, 11, -1, -1, -1, -1, -1, -1, -1, -1)

tab25:i = ftgen(125, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, 1.5, 1.50, 30000, 8.09, 0, 3, 1.50, 30000, 8.09, 0, 4.5, 1.50, 30000, 8.09, 0, 6, 1.50, 30000, 8.09, 0, 7.5, 1.50, 30000, 8.09, 0, 9, 1.50, 30000, 8.11, 0, 10.5, 0.50, 30000, 8.04, -1, 10.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab26:i = ftgen(126, 0, -72, -2, 0, 0, 0.50, 30000, 8.04, 0, 0.5, 0.50, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, 1.5, 0.50, 30000, 8.09, 0, 2, 1.50, 30000, 8.11, 0, 3.5, 1.50, 30000, 8.11, 0, 5, 1.50, 30000, 8.11, 0, 6.5, 1.50, 30000, 8.11, 0, 8, 1.50, 30000, 8.11, 0, 9.5, 0.50, 30000, 8.04, -1, 9.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab27:i = ftgen(127, 0, -84, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, 0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.50, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.04, 0, 1.75, 0.25, 30000, 8.07, 0, 2, 0.25, 30000, 8.06, 0, 2.25, 0.25, 30000, 8.04, 0, 2.5, 0.25, 30000, 8.06, 0, 2.75, 0.25, 30000, 8.04, 0, 3, 0.25, 30000, 8.04, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab28:i = ftgen(128, 0, -54, -2, 0, 0, 0.25, 30000, 8.04, 0, 0.25, 0.25, 30000, 8.06, 0, 0.5, 0.25, 30000, 8.04, 0, 0.75, 0.25, 30000, 8.06, 0, 1, 0.75, 30000, 8.04, 0, 1.75, 0.25, 30000, 8.04, 0, 2, 0.25, 30000, 8.04, -1, 2, -1, -1, -1, -1, -1, -1, -1, -1)

tab29:i = ftgen(129, 0, -36, -2, 0, 0, 3.00, 30000, 8.04, 0, 3, 3.00, 30000, 8.07, 0, 6, 3.00, 30000, 9.00, 0, 9, 3.00, 30000, 8.04, -1, 9, -1, -1, -1, -1, -1, -1, -1, -1)

tab30:i = ftgen(130, 0, -24, -2, 0, 0, 6.00, 30000, 9.00, 0, 6, 6.00, 30000, 9.00, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1)

tab31:i = ftgen(131, 0, -54, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.07, 0, 0.75, 0.25, 30000, 8.11, 0, 1, 0.25, 30000, 8.07, 0, 1.25, 0.25, 30000, 8.11, 0, 1.5, 0.25, 30000, 8.07, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab32:i = ftgen(132, 0, -60, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 3.25, 30000, 8.05, 0, 4.5, 1.50, 30000, 8.07, 0, 6, 0.25, 30000, 8.05, -1, 6, -1, -1, -1, -1, -1, -1, -1, -1)

tab33:i = ftgen(133, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 1, 0.25, 30000, 8.07, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1)

tab34:i = ftgen(134, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.07, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab35:i = ftgen(135, 0, -150, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.11, 0, 1.75, 0.25, 30000, 8.07, 0, 2, 0.25, 30000, 8.11, 0, 2.25, 0.25, 30000, 8.07, 0, 6, 1.00, 30000, 8.10, 0, 7, 3.00, 30000, 9.07, 0, 10, 0.50, 30000, 9.09, 0, 10.5, 1.00, 30000, 9.07, 0, 11.5, 0.50, 30000, 9.11, 0, 12, 1.50, 30000, 9.09, 0, 13.5, 0.50, 30000, 9.07, 0, 14, 3.00, 30000, 9.04, 0, 17, 0.50, 30000, 9.07, 0, 17.5, 3.50, 30000, 9.06, 0, 23.5, 2.50, 30000, 9.04, 0, 26, 6.00, 30000, 9.05, 0, 32, 0.25, 30000, 8.05, -1, 32, -1, -1, -1, -1, -1, -1, -1, -1)

tab36:i = ftgen(136, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab37:i = ftgen(137, 0, -30, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab38:i = ftgen(138, 0, -36, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, 0, 0.75, 0.25, 30000, 8.05, -1, 0.75, -1, -1, -1, -1, -1, -1, -1, -1)

tab39:i = ftgen(139, 0, -54, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.11, 0, 1.25, 0.25, 30000, 9.00, 0, 1.5, 0.25, 30000, 8.11, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab40:i = ftgen(140, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.05, 0, 0.5, 0.25, 30000, 8.11, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab41:i = ftgen(141, 0, -30, -2, 0, 0, 0.25, 30000, 8.11, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.11, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab42:i = ftgen(142, 0, -42, -2, 0, 0, 4.00, 30000, 9.00, 0, 4, 4.00, 30000, 8.11, 0, 8, 4.00, 30000, 8.09, 0, 12, 4.00, 30000, 9.00, 0, 16, 4.00, 30000, 9.00, -1, 16, -1, -1, -1, -1, -1, -1, -1, -1)

tab43:i = ftgen(143, 0, -72, -2, 0, 0, 0.25, 30000, 9.05, 0, 0.25, 0.25, 30000, 9.04, 0, 0.5, 0.25, 30000, 9.05, 0, 0.75, 0.25, 30000, 9.04, 0, 1, 0.50, 30000, 9.04, 0, 1.5, 0.50, 30000, 9.04, 0, 2, 0.50, 30000, 9.04, 0, 2.5, 0.25, 30000, 9.05, 0, 2.75, 0.25, 30000, 9.04, 0, 3, 0.25, 30000, 9.05, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab44:i = ftgen(144, 0, -42, -2, 0, 0, 0.50, 30000, 9.05, 0, 0.5, 1.00, 30000, 9.04, 0, 1.5, 0.50, 30000, 9.04, 0, 2, 1.00, 30000, 9.00, 0, 3, 0.50, 30000, 9.05, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab45:i = ftgen(145, 0, -36, -2, 0, 0, 1.00, 30000, 9.02, 0, 1, 1.00, 30000, 9.02, 0, 2, 1.00, 30000, 8.07, 0, 3, 1.00, 30000, 9.02, -1, 3, -1, -1, -1, -1, -1, -1, -1, -1)

tab46:i = ftgen(146, 0, -84, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 9.02, 0, 0.5, 0.25, 30000, 9.04, 0, 0.75, 0.25, 30000, 9.02, 0, 1.5, 0.50, 30000, 8.07, 0, 2.5, 0.50, 30000, 8.07, 0, 3.5, 0.50, 30000, 8.07, 0, 4, 0.25, 30000, 8.07, 0, 4.25, 0.25, 30000, 9.02, 0, 4.5, 0.25, 30000, 9.04, 0, 4.75, 0.25, 30000, 9.02, 0, 5, 0.25, 30000, 8.07, -1, 5, -1, -1, -1, -1, -1, -1, -1, -1)

tab47:i = ftgen(147, 0, -36, -2, 0, 0, 0.25, 30000, 9.02, 0, 0.25, 0.25, 30000, 9.04, 0, 0.5, 0.50, 30000, 9.02, 0, 1, 0.25, 30000, 9.02, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1)

tab48:i = ftgen(148, 0, -36, -2, 0, 0, 6.00, 30000, 8.07, 0, 6, 4.00, 30000, 8.07, 0, 10, 5.00, 30000, 8.05, 0, 15, 6.00, 30000, 8.07, -1, 15, -1, -1, -1, -1, -1, -1, -1, -1)

tab49:i = ftgen(149, 0, -54, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, 0, 0.75, 0.25, 30000, 8.07, 0, 1, 0.25, 30000, 8.10, 0, 1.25, 0.25, 30000, 8.07, 0, 1.5, 0.25, 30000, 8.05, -1, 1.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab50:i = ftgen(150, 0, -30, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.05, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab51:i = ftgen(151, 0, -36, -2, 0, 0, 0.25, 30000, 8.05, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, 0, 0.75, 0.25, 30000, 8.05, -1, 0.75, -1, -1, -1, -1, -1, -1, -1, -1)

tab52:i = ftgen(152, 0, -30, -2, 0, 0, 0.25, 30000, 8.07, 0, 0.25, 0.25, 30000, 8.10, 0, 0.5, 0.25, 30000, 8.07, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

tab53:i = ftgen(153, 0, -30, -2, 0, 0, 0.25, 30000, 8.10, 0, 0.25, 0.25, 30000, 8.07, 0, 0.5, 0.25, 30000, 8.10, -1, 0.5, -1, -1, -1, -1, -1, -1, -1, -1)

// macros

instr 1                         // the knobs
  gBPM@global:k init 130        // Tempo (eighth notes are twice this), 60 to 200
  gSec@global:k init 14         // Seconds on each pattern, 4 to 60
  gmetrovol@global:k init 0.43  // The pulse, 0 to 0.86
  gvol1@global:k init 1         // Player 1: Voice, oo, 0 to 1
  gvol2@global:k init 1         // Player 2: Bell FM, 0 to 1
  gvol3@global:k init 0.818182  // Player 3: Sawtooth FM, 0 to 1
  gvol4@global:k init 1         // Player 4: Plucked string, 0 to 1
  gvol5@global:k init 1         // Player 5: Soft reed, 0 to 1
  gvol6@global:k init 1         // Player 6: Voice, ah, 0 to 1
  gvol7@global:k init 1         // Player 7: Bright FM, 0 to 1
  gvol8@global:k init 1         // Player 8: Slow reed, 0 to 1
  gvol9@global:k init 1         // Player 9: Bright string, 0 to 1
  gtimi@global:k init 0.01      // Loose timing, 0 to 0.5
  ginte@global:k init 0.01      // Uneven loudness, 0 to 1
  gpppfff@global:k init 1       // Volume of all players, 0.01 to 2
  gwet@global:k init 0.4        // Reverb: dry to wet, 0 to 1
  gfblvl@global:k init 0.6      // Reverb: size of the room, 0 to 0.95
  gfcoff@global:k init 12000    // Reverb: brightness, 200 to 18000
  gpan1@global:k init 0.010101
  gpan2@global:k init 0.79798
  gpan3@global:k init 0.070707
  gpan4@global:k init 0.777778
  gpan5@global:k init 0
  gpan6@global:k init 0.79798
  gpan7@global:k init 0.060606
  gpan8@global:k init 0.79798
  gpan9@global:k init 0.10101
  gkc1@global:k init 0
  gkc2@global:k init 0
  gkc3@global:k init 1          // the pulse in octave 7: 1 = on
  gkc4@global:k init 1          // the pulse in octave 8: 1 = on
  gkc5@global:k init 0
  gkc6@global:k init 1          // the pulse in octave 10: 1 = on
  gkc7@global:k init 1          // the pulse in octave 11: 1 = on
  gkc8@global:k init 0          // the pulse in octave 12: 1 = on
endin

instr 3                         // the conductor
  sec:k = limit(gSec, 1, 600)
  pos1:k init 0.00              // player 1: the place in the piece, in patterns
  pos1 = pos1 + 1 / (sec * kr)
  gpatt_index1@global:k = limit(int(pos1), 0, 52)
  gOnOff1@global:k = (pos1 > 0 && pos1 < 53 ? 1 : 0)
  pos2:k init 0.15              // player 2: the place in the piece, in patterns
  pos2 = pos2 + 1 / (sec * kr)
  gpatt_index2@global:k = limit(int(pos2), 0, 52)
  gOnOff2@global:k = (pos2 > 0 && pos2 < 53 ? 1 : 0)
  pos3:k init -0.40             // player 3: the place in the piece, in patterns
  pos3 = pos3 + 1 / (sec * kr)
  gpatt_index3@global:k = limit(int(pos3), 0, 52)
  gOnOff3@global:k = (pos3 > 0 && pos3 < 53 ? 1 : 0)
  pos4:k init -0.20             // player 4: the place in the piece, in patterns
  pos4 = pos4 + 1 / (sec * kr)
  gpatt_index4@global:k = limit(int(pos4), 0, 52)
  gOnOff4@global:k = (pos4 > 0 && pos4 < 53 ? 1 : 0)
  pos5:k init -1.10             // player 5: the place in the piece, in patterns
  pos5 = pos5 + 1 / (sec * kr)
  gpatt_index5@global:k = limit(int(pos5), 0, 52)
  gOnOff5@global:k = (pos5 > 0 && pos5 < 53 ? 1 : 0)
  pos6:k init -0.95             // player 6: the place in the piece, in patterns
  pos6 = pos6 + 1 / (sec * kr)
  gpatt_index6@global:k = limit(int(pos6), 0, 52)
  gOnOff6@global:k = (pos6 > 0 && pos6 < 53 ? 1 : 0)
  pos7:k init -1.45             // player 7: the place in the piece, in patterns
  pos7 = pos7 + 1 / (sec * kr)
  gpatt_index7@global:k = limit(int(pos7), 0, 52)
  gOnOff7@global:k = (pos7 > 0 && pos7 < 53 ? 1 : 0)
  pos8:k init -1.30             // player 8: the place in the piece, in patterns
  pos8 = pos8 + 1 / (sec * kr)
  gpatt_index8@global:k = limit(int(pos8), 0, 52)
  gOnOff8@global:k = (pos8 > 0 && pos8 < 53 ? 1 : 0)
  pos9:k init -2.15             // player 9: the place in the piece, in patterns
  pos9 = pos9 + 1 / (sec * kr)
  gpatt_index9@global:k = limit(int(pos9), 0, 52)
  gOnOff9@global:k = (pos9 > 0 && pos9 < 53 ? 1 : 0)
endin

// Tab readers
instr 2                         // Tab reader
  // find duration of patterns stored into tables
  // read the table pattern length to find the value of the loop
  // lenght of Patterns are analized then stored into a ftable 1
  // Do not use values of -1 in the external file unless used for repeat section

  if p4 == 0 goto calcul        // Just in case...
  ipattdur:i = 0
  pointpattern:i = 0
back:
  ipattdur = table:i(pointpattern, 100 + p4)
  if (ipattdur == -1) igoto calcul
  pointpattern = pointpattern + 1
  igoto back
calcul:
  ipattdur = table:i(pointpattern + 1, 100 + p4)
  tablew ipattdur, p4, 100
  turnoff
endin

// Control
instr 98                        // initialize some variables

  gpatt_index1 init 0
  gpatt_duration01@global:k = table:k(gpatt_index1 + 1, gpattdur)
  gpatt_duration_new01@global:k = gpatt_duration01
  gpatt_index2 init 0
  gpatt_duration02@global:k = table:k(gpatt_index2 + 1, gpattdur)
  gpatt_duration_new02@global:k = gpatt_duration02
  gpatt_index3 init 0
  gpatt_duration03@global:k = table:k(gpatt_index3 + 1, gpattdur)
  gpatt_duration_new03@global:k = gpatt_duration03
  gpatt_index4 init 0
  gpatt_duration04@global:k = table:k(gpatt_index4 + 1, gpattdur)
  gpatt_duration_new04@global:k = gpatt_duration04
  gpatt_index5 init 0
  gpatt_duration05@global:k = table:k(gpatt_index5 + 1, gpattdur)
  gpatt_duration_new05@global:k = gpatt_duration05
  gpatt_index6 init 0
  gpatt_duration06@global:k = table:k(gpatt_index6 + 1, gpattdur)
  gpatt_duration_new06@global:k = gpatt_duration06
  gpatt_index7 init 0
  gpatt_duration07@global:k = table:k(gpatt_index7 + 1, gpattdur)
  gpatt_duration_new07@global:k = gpatt_duration07
  gpatt_index8 init 0
  gpatt_duration08@global:k = table:k(gpatt_index8 + 1, gpattdur)
  gpatt_duration_new08@global:k = gpatt_duration08
  gpatt_index9 init 0
  gpatt_duration09@global:k = table:k(gpatt_index9 + 1, gpattdur)
  gpatt_duration_new09@global:k = gpatt_duration09
  turnoff
endin

instr 99                        // Control

  Pulse:k = metro((2 * gBPM / 60))
  pulse_quantize:k = metro((2 * gBPM / 60))

  if (gkc1 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 5.00
  endif
  if (gkc2 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 6.00
  endif
  if (gkc3 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 7.00
  endif
  if (gkc4 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 8.00
  endif
  if (gkc5 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 9.00
  endif
  if (gkc6 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 10.00
  endif
  if (gkc7 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 11.00
  endif
  if (gkc8 == 1) then
  schedkwhen Pulse, -1, -1, 300, 0, 15 / gBPM, gmetrovol * 0.1, 12.00
  endif

  if (pulse_quantize=1) then
  trigOn1:k = trigger(gOnOff1, 0.5, 0)
  schedkwhen trigOn1, 0, 0, 101, 0, -1
  endif

  trigOff1:k = trigger(gOnOff1, 0.5, 1)
  schedkwhen trigOff1, 0, 0, -101, 0, 1
  schedkwhen trigOff1, 0, 0, -201, 0, 1
  if (pulse_quantize=1) then
  trigOn2:k = trigger(gOnOff2, 0.5, 0)
  schedkwhen trigOn2, 0, 0, 102, 0, -1
  endif

  trigOff2:k = trigger(gOnOff2, 0.5, 1)
  schedkwhen trigOff2, 0, 0, -102, 0, 1
  schedkwhen trigOff2, 0, 0, -202, 0, 1
  if (pulse_quantize=1) then
  trigOn3:k = trigger(gOnOff3, 0.5, 0)
  schedkwhen trigOn3, 0, 0, 103, 0, -1
  endif

  trigOff3:k = trigger(gOnOff3, 0.5, 1)
  schedkwhen trigOff3, 0, 0, -103, 0, 1
  schedkwhen trigOff3, 0, 0, -203, 0, 1
  if (pulse_quantize=1) then
  trigOn4:k = trigger(gOnOff4, 0.5, 0)
  schedkwhen trigOn4, 0, 0, 104, 0, -1
  endif

  trigOff4:k = trigger(gOnOff4, 0.5, 1)
  schedkwhen trigOff4, 0, 0, -104, 0, 1
  schedkwhen trigOff4, 0, 0, -204, 0, 1
  if (pulse_quantize=1) then
  trigOn5:k = trigger(gOnOff5, 0.5, 0)
  schedkwhen trigOn5, 0, 0, 105, 0, -1
  endif

  trigOff5:k = trigger(gOnOff5, 0.5, 1)
  schedkwhen trigOff5, 0, 0, -105, 0, 1
  schedkwhen trigOff5, 0, 0, -205, 0, 1
  if (pulse_quantize=1) then
  trigOn6:k = trigger(gOnOff6, 0.5, 0)
  schedkwhen trigOn6, 0, 0, 106, 0, -1
  endif

  trigOff6:k = trigger(gOnOff6, 0.5, 1)
  schedkwhen trigOff6, 0, 0, -106, 0, 1
  schedkwhen trigOff6, 0, 0, -206, 0, 1
  if (pulse_quantize=1) then
  trigOn7:k = trigger(gOnOff7, 0.5, 0)
  schedkwhen trigOn7, 0, 0, 107, 0, -1
  endif

  trigOff7:k = trigger(gOnOff7, 0.5, 1)
  schedkwhen trigOff7, 0, 0, -107, 0, 1
  schedkwhen trigOff7, 0, 0, -207, 0, 1
  if (pulse_quantize=1) then
  trigOn8:k = trigger(gOnOff8, 0.5, 0)
  schedkwhen trigOn8, 0, 0, 108, 0, -1
  endif

  trigOff8:k = trigger(gOnOff8, 0.5, 1)
  schedkwhen trigOff8, 0, 0, -108, 0, 1
  schedkwhen trigOff8, 0, 0, -208, 0, 1
  if (pulse_quantize=1) then
  trigOn9:k = trigger(gOnOff9, 0.5, 0)
  schedkwhen trigOn9, 0, 0, 109, 0, -1
  endif

  trigOff9:k = trigger(gOnOff9, 0.5, 1)
  schedkwhen trigOff9, 0, 0, -109, 0, 1
  schedkwhen trigOff9, 0, 0, -209, 0, 1

endin

instr 101
  gp101@global:k init 0
  gp201@global:k init 0
  gp301@global:k init 0
  gp401@global:k init 0
  gp501@global:k init 0
  gp601@global:k init 0
  gphs01@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration01 * 60))

  gpatt_duration_new01 = table:k(gpatt_index1 + 1, gpattdur)

  gtablepatt01@global:k = gpatt_index1 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 201, 0, 0
  schedkwhen 1, 0, -1, 201, 0, -3, gtablepatt01, gpatt_duration_new01
  gpatt_duration01 = gpatt_duration_new01
nothing:
endin

instr 102
  gp102@global:k init 0
  gp202@global:k init 0
  gp302@global:k init 0
  gp402@global:k init 0
  gp502@global:k init 0
  gp602@global:k init 0
  gphs02@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration02 * 60))

  gpatt_duration_new02 = table:k(gpatt_index2 + 1, gpattdur)

  gtablepatt02@global:k = gpatt_index2 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 202, 0, 0
  schedkwhen 1, 0, -1, 202, 0, -3, gtablepatt02, gpatt_duration_new02
  gpatt_duration02 = gpatt_duration_new02
nothing:
endin

instr 103
  gp103@global:k init 0
  gp203@global:k init 0
  gp303@global:k init 0
  gp403@global:k init 0
  gp503@global:k init 0
  gp603@global:k init 0
  gphs03@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration03 * 60))

  gpatt_duration_new03 = table:k(gpatt_index3 + 1, gpattdur)

  gtablepatt03@global:k = gpatt_index3 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 203, 0, 0
  schedkwhen 1, 0, -1, 203, 0, -3, gtablepatt03, gpatt_duration_new03
  gpatt_duration03 = gpatt_duration_new03
nothing:
endin

instr 104
  gp104@global:k init 0
  gp204@global:k init 0
  gp304@global:k init 0
  gp404@global:k init 0
  gp504@global:k init 0
  gp604@global:k init 0
  gphs04@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration04 * 60))

  gpatt_duration_new04 = table:k(gpatt_index4 + 1, gpattdur)

  gtablepatt04@global:k = gpatt_index4 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 204, 0, 0
  schedkwhen 1, 0, -1, 204, 0, -3, gtablepatt04, gpatt_duration_new04
  gpatt_duration04 = gpatt_duration_new04
nothing:
endin

instr 105
  gp105@global:k init 0
  gp205@global:k init 0
  gp305@global:k init 0
  gp405@global:k init 0
  gp505@global:k init 0
  gp605@global:k init 0
  gphs05@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration05 * 60))

  gpatt_duration_new05 = table:k(gpatt_index5 + 1, gpattdur)

  gtablepatt05@global:k = gpatt_index5 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 205, 0, 0
  schedkwhen 1, 0, -1, 205, 0, -3, gtablepatt05, gpatt_duration_new05
  gpatt_duration05 = gpatt_duration_new05
nothing:
endin

instr 106
  gp106@global:k init 0
  gp206@global:k init 0
  gp306@global:k init 0
  gp406@global:k init 0
  gp506@global:k init 0
  gp606@global:k init 0
  gphs06@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration06 * 60))

  gpatt_duration_new06 = table:k(gpatt_index6 + 1, gpattdur)

  gtablepatt06@global:k = gpatt_index6 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 206, 0, 0
  schedkwhen 1, 0, -1, 206, 0, -3, gtablepatt06, gpatt_duration_new06
  gpatt_duration06 = gpatt_duration_new06
nothing:
endin

instr 107
  gp107@global:k init 0
  gp207@global:k init 0
  gp307@global:k init 0
  gp407@global:k init 0
  gp507@global:k init 0
  gp607@global:k init 0
  gphs07@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration07 * 60))

  gpatt_duration_new07 = table:k(gpatt_index7 + 1, gpattdur)

  gtablepatt07@global:k = gpatt_index7 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 207, 0, 0
  schedkwhen 1, 0, -1, 207, 0, -3, gtablepatt07, gpatt_duration_new07
  gpatt_duration07 = gpatt_duration_new07
nothing:
endin

instr 108
  gp108@global:k init 0
  gp208@global:k init 0
  gp308@global:k init 0
  gp408@global:k init 0
  gp508@global:k init 0
  gp608@global:k init 0
  gphs08@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration08 * 60))

  gpatt_duration_new08 = table:k(gpatt_index8 + 1, gpattdur)

  gtablepatt08@global:k = gpatt_index8 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 208, 0, 0
  schedkwhen 1, 0, -1, 208, 0, -3, gtablepatt08, gpatt_duration_new08
  gpatt_duration08 = gpatt_duration_new08
nothing:
endin

instr 109
  gp109@global:k init 0
  gp209@global:k init 0
  gp309@global:k init 0
  gp409@global:k init 0
  gp509@global:k init 0
  gp609@global:k init 0
  gphs09@global:k init 1
  cambio:k = metro(gBPM / (gpatt_duration09 * 60))

  gpatt_duration_new09 = table:k(gpatt_index9 + 1, gpattdur)

  gtablepatt09@global:k = gpatt_index9 + 101

  if (cambio=1) then
  kgoto stopstart
  else
  kgoto nothing
  endif
stopstart:

  turnoff2 209, 0, 0
  schedkwhen 1, 0, -1, 209, 0, -3, gtablepatt09, gpatt_duration_new09
  gpatt_duration09 = gpatt_duration_new09
nothing:
endin

instr 201
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs01 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs01 * k(p5)
  trig:k = timedseq(kphs, p4, gp101, gp201, gp301, gp401, gp501)
  gdur01@global:k = (60 / gBPM) * gp301
  schedkwhen trig, -1, -1, 301 + 0.001 * timing, timing, gdur01, gp401 / 32768 * gvol1 * gpppfff * volvar, gp501
endin

instr 202
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs02 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs02 * k(p5)
  trig:k = timedseq(kphs, p4, gp102, gp202, gp302, gp402, gp502)
  gdur02@global:k = (60 / gBPM) * gp302
  schedkwhen trig, -1, -1, 302 + 0.001 * timing, timing, gdur02, gp402 / 32768 * gvol2 * gpppfff * volvar, gp502
endin

instr 203
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs03 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs03 * k(p5)
  trig:k = timedseq(kphs, p4, gp103, gp203, gp303, gp403, gp503)
  gdur03@global:k = (60 / gBPM) * gp303
  schedkwhen trig, -1, -1, 303 + 0.001 * timing, timing, gdur03, gp403 / 32768 * gvol3 * gpppfff * volvar, gp503
endin

instr 204
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs04 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs04 * k(p5)
  trig:k = timedseq(kphs, p4, gp104, gp204, gp304, gp404, gp504)
  gdur04@global:k = (60 / gBPM) * gp304
  schedkwhen trig, -1, -1, 304 + 0.001 * timing, timing, gdur04, gp404 / 32768 * gvol4 * gpppfff * volvar, gp504
endin

instr 205
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs05 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs05 * k(p5)
  trig:k = timedseq(kphs, p4, gp105, gp205, gp305, gp405, gp505)
  gdur05@global:k = (60 / gBPM) * gp305
  schedkwhen trig, -1, -1, 305 + 0.001 * timing, timing, gdur05, gp405 / 32768 * gvol5 * gpppfff * volvar, gp505
endin

instr 206
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs06 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs06 * k(p5)
  trig:k = timedseq(kphs, p4, gp106, gp206, gp306, gp406, gp506)
  gdur06@global:k = (60 / gBPM) * gp306
  schedkwhen trig, -1, -1, 306 + 0.001 * timing, timing, gdur06, gp406 / 32768 * gvol6 * gpppfff * volvar, gp506
endin

instr 207
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs07 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs07 * k(p5)
  trig:k = timedseq(kphs, p4, gp107, gp207, gp307, gp407, gp507)
  gdur07@global:k = (60 / gBPM) * gp307
  schedkwhen trig, -1, -1, 307 + 0.001 * timing, timing, gdur07, gp407 / 32768 * gvol7 * gpppfff * volvar, gp507
endin

instr 208
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs08 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs08 * k(p5)
  trig:k = timedseq(kphs, p4, gp108, gp208, gp308, gp408, gp508)
  gdur08@global:k = (60 / gBPM) * gp308
  schedkwhen trig, -1, -1, 308 + 0.001 * timing, timing, gdur08, gp408 / 32768 * gvol8 * gpppfff * volvar, gp508
endin

instr 209
  timing:k = linrand:k((30 / gBPM) * gtimi)
  inte:k = linrand:k(ginte)
  volvar:k = (1 - ginte) + inte * 2
  kphs:k init 1

  gphs09 = phasor:k(gBPM / (k(p5) * 60))
  kphs = gphs09 * k(p5)
  trig:k = timedseq(kphs, p4, gp109, gp209, gp309, gp409, gp509)
  gdur09@global:k = (60 / gBPM) * gp309
  schedkwhen trig, -1, -1, 309 + 0.001 * timing, timing, gdur09, gp409 / 32768 * gvol9 * gpppfff * volvar, gp509
endin

// Audio Generators
instr 300                       // Pulse Sound
  note:i = cpspch(p5)
  res:k = linseg:k(0, 0.005, p4, 0.01, p4 * 0.8, p3 - 0.1, p4 * 0.67, 0.05, 0)
  ston:k = linseg:k(1.3, 0.01, 0.99, p3, 1)

  a1:a = oscil:a(res, note, 3, 0.5)
  a2:a = oscil:a(res * 0.3, note * 2 * ston, 3)
  a3:a = oscil:a(res * 0.2, note * 0.5 * ston, 3)
  env:a = a1 + a2 + a3
  zawm env, 0
endin

instr 301                       // Player 1
  tot:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.015, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.5

  res:a = fmvoice(vol, note, 1, 0, 0.002, 4, 3, 1, 1, 1, 3)

  panl:k = sqrt(1 - gpan1)
  panr:k = sqrt(gpan1)
  zaw res * panl * tot, 1
  zaw res * panr * tot, 2
endin

instr 302                       // Player 2
  tot:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.015, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.1
  moden:k = expseg:k(note * 4.5, 0.1, note * 2.1, p3 - 0.1, note * 1.9)
  envelope:k = linseg:k(0, 0.05, 1, 0.05, 0.95, p3 - 0.20, 0.67, 0.05, 0)
  mod:k = oscil:k(moden, note * 0.5, 1)

  carr:a = oscil:a(vol, note + mod, 1)
  carr = carr * envelope

  panl:k = sqrt(1 - gpan2)
  panr:k = sqrt(gpan2)
  zaw carr * panl * tot, 3
  zaw carr * panr * tot, 4
endin

instr 303                       // Player 3
  tot:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.015, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.3
  envelope:k = linseg:k(0, 0.08, 1, 0.05, 0.95, p3 - 0.20, 0.67, 0.05, 0)
  kpw:k = expseg:k(0.001, p3, 0.6)

  res:a = vco(note * 0.25, note, 3, kpw)
  carr:a = oscil:a(vol, note + res, 3)
  carr = carr * envelope

  panl:k = sqrt(1 - gpan3)
  panr:k = sqrt(gpan3)
  zaw carr * panl * tot, 5
  zaw carr * panr * tot, 6
endin

instr 304                       // Player 4
  plk1:i = 0.27
  plk2:i = 0.2
  vel:i = p4 * 0.25
  amp:k = linseg:k(vel * 0.1, 0.01, vel, p3 - 0.05, vel * 0.5, 0.01, 0) // envelope
  amp1:k = linseg:k(vel * 0.05, 0.008, vel * 0.15, p3 - 0.05, vel * 0.01, 0.01, vel * 0.01) // envelope
  cps:i = cpspch(p5)
  pick1:k = 0.70
  pick3:k = 0.88
  refl:k = 0.4

  pickup1:a = wgpluck2(plk1, amp * 2, cps, pick1, refl)
  pickup3h:a = wgpluck2(plk2, amp * 0.7, cps * 2.01, pick3, refl)
  pickup3l:a = wgpluck2(plk2, amp1 * 0.7, cps * 1.98, pick3, refl)
  aout:a = pickup1 + pickup3h + pickup3l
  bass:a = butterlp(aout, 6000)
  mid:a = butterbp(aout, 3500, 200)
  mid = 3 * mid

  panl:k = sqrt(1 - gpan4)
  panr:k = sqrt(gpan4)
  zaw (bass + mid) * panl, 7
  zaw (bass + mid) * panr, 8
endin

instr 305                       // Player 5
  tot:k = linseg:k(0, 0.09, 1, p3 - 0.03, 1, 0.015, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.05
  envelope:k = linseg:k(0, 0.09, 1, p3 - 0.15, 0.97, 0.05, 0)
  btt:k = line:k(1.2, p3, 0.6)
  mod:k = oscil:k(btt, note * 0.5, 3)

  carr:a = oscil:a((mod * vol), note, 1)

  panl:k = sqrt(1 - gpan5)
  panr:k = sqrt(gpan5)
  zaw carr * panl * tot, 9
  zaw carr * panr * tot, 10
endin

instr 306                       // Player 6
  tot:k = linseg:k(0, 0.01, 1, p3 - 0.03, 1, 0.015, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.6

  res:a = fmvoice(vol, note, 11, 0, 0.03, 4, 3, 1, 1, 1, 3)

  panl:k = sqrt(1 - gpan6)
  panr:k = sqrt(gpan6)
  zaw res * panl * tot, 11
  zaw res * panr * tot, 12
endin

instr 307                       // Player 7
  tot:k = linseg:k(0, 0.05, 1, p3 - 0.7, 1, 0.02, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.5
  moden:k = expseg:k(note * 4.2, 0.1, note * 2.15, p3 - 0.1, note * 1.87)
  envelope:k = linseg:k(0, 0.1, 1, 0.02, 0.91, p3 - 0.20, 0.87, 0.08, 0)
  mod:k = oscil:k(moden, note * 0.51, 1)

  carr:a = oscil:a(vol, note + mod, 1)
  carr = carr * envelope

  panl:k = sqrt(1 - gpan7)
  panr:k = sqrt(gpan7)
  zaw carr * panl * tot, 13
  zaw carr * panr * tot, 14
endin

instr 308                       // Player 8
  tot:k = linseg:k(0, 0.2, 1, p3 - 0.3, 1, 0.1, 0)
  note:i = cpspch(p5)
  vol:i = p4 * 0.1
  envelope:k = linseg:k(0, 0.096, 1, p3 - 0.15, 0.97, 0.1, 0)
  btt:k = line:k(0.7, p3, 1.1)
  mod:k = oscil:k(btt, note * 2, 3)

  carr:a = oscil:a((mod * vol), note, 1)

  panl:k = sqrt(1 - gpan8)
  panr:k = sqrt(gpan8)
  zaw carr * panl * tot, 15
  zaw carr * panr * tot, 16
endin

instr 309                       // Player 9
  plk1:i = 0.37
  plk2:i = 0.15
  vel:i = p4 * 0.25
  amp:k = linseg:k(vel * 0.1, 0.01, vel, p3 - 0.05, vel * 0.5, 0.01, 0) // envelope
  amp1:k = linseg:k(vel * 0.05, 0.008, vel * 0.15, p3 - 0.05, vel * 0.01, 0.01, vel * 0.01) // envelope
  cps:i = cpspch(p5)
  pick1:k = 0.50
  pick3:k = 0.99
  refl:k = 0.4

  pickup1:a = wgpluck2(plk1, amp * 2, cps, pick1, refl)
  pickup3h:a = wgpluck2(plk2, amp * 0.4, cps * 2.3, pick3, refl)
  pickup3l:a = wgpluck2(plk2, amp1 * 0.9, cps * 1.97, pick3, refl)
  aout:a = pickup1 + pickup3h + pickup3l
  bass:a = butterlp(aout, 4000)
  mid:a = butterbp(aout, 1000, 100)
  mid = 3 * mid

  panl:k = sqrt(1 - gpan9)
  panr:k = sqrt(gpan9)
  zaw (bass + mid) * panl, 17
  zaw (bass + mid) * panr, 18
endin

instr 400                       // mixer
  pulse:a = zar(0)
  a1l:a = zar(1)
  a1r:a = zar(2)
  a2l:a = zar(3)
  a2r:a = zar(4)
  a3l:a = zar(5)
  a3r:a = zar(6)
  a4l:a = zar(7)
  a4r:a = zar(8)
  a5l:a = zar(9)
  a5r:a = zar(10)
  a6l:a = zar(11)
  a6r:a = zar(12)
  a7l:a = zar(13)
  a7r:a = zar(14)
  a8l:a = zar(15)
  a8r:a = zar(16)
  a9l:a = zar(17)
  a9r:a = zar(18)

  k1correction:k init 1
  k2correction:k init 1
  k3correction:k init 1
  k4correction:k init 1
  k5correction:k init 1
  k6correction:k init 1
  k7correction:k init 1
  k8correction:k init 1
  k9correction:k init 1

  gleft@global:a = pulse + a1l * k1correction + a2l * k2correction + a3l * k2correction + a4l * k4correction + a5l * k5correction + a6l * k6correction + a7l * k1correction + a8l * k8correction + a9l * k9correction
  gright@global:a = pulse + a1r * k1correction + a2r * k2correction + a3r * k2correction + a4r * k4correction + a5r * k5correction + a6r * k6correction + a7r * k7correction + a8r * k8correction + a9r * k9correction
  zacl 0, 19
endin

instr 401                       // Reverb
  // room
  pitchm:i = 1
  goutL@global:a, goutR@global:a reverbsc gleft, gright, gfblvl, gfcoff, sr, pitchm
  geffLH@global:a = (gleft * (1 - gwet) + goutL * gwet)
  geffRH@global:a = (gright * (1 - gwet) + goutR * gwet)
  outs geffLH, geffRH
endin
</CsInstruments>
<CsScore>
// 53 patterns of 14 seconds; the players come in one by one and go out one by one

i 1 0 800  // Interface

//inst sta dur Insnum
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
i 3   0 800  // Conductor
i 99  0 800
i 400 0 800
i 401 0 800
</CsScore>
</CsoundSynthesizer>
