<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-seven-gliding-bells-modern.csd: Seven Voices for Heine
// Joachim Heintz. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 8, -2, 12, 13, 15, 14, 13, 11, 11, 11)  // weg durch die ftables/ spektralen masken (11=sehr tief bis 15=sehr hoch)

// aufstieg exponentiell, abstieg linear (sonst zu plï¿½tzlich am anfang)

seed 0
gSin@global:i = ftgen(0, 0, 4096, 10, 1)
gpartmod1@global:i = ftgen(1, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // wird durch ftmorf ï¿½berschrieben
gpartmod2@global:i = ftgen(13, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1) // normales spektrum
gpartmod3@global:i = ftgen(12, 0, 16, -2, 2, 1.7, 1.3, 1, 1, 0.8, 0.6, 0.4, 0.2, 0) // tief
gpartmod4@global:i = ftgen(14, 0, 16, -2, 0, 0.2, 0.4, 0.6, 0.8, 1, 1.5, 2, 2.5, 3) // hoch
gpartmod5@global:i = ftgen(11, 0, 16, -5, 3, 10, 0.001)   // sehr tief
gpartmod6@global:i = ftgen(15, 0, 16, -5, 0.001, 10, 3)   // sehr hoch

opcode jh_glocksin10(freq:k, amp:k, abwdb:k, abwfreq:k, ifn:i, iphs:i, fnpartmod:i, vib:k):a

  // kfreq  = freq in hz
  // kamp  = amp in db (die resultierenden db sind hï¿½her wegen der additionen der 10 teiltï¿½ne)
  // kabwdb  = maximal mï¿½gliche abweichung in db (nach unten und oben)
  // kfreqabw = frequenz der verï¿½nderung fï¿½r randomi
  // ifn  = ftable nummer fï¿½r sinus
  // iphs  = phase. wenn negativ, keine initialisierung
  // ifnpartmod = ftable mit faktoren in den indices 0-9 zur verï¿½nderung der gewichtung der teiltï¿½ne
  // kvib  = frequenzmodulation fï¿½r vibrato oder zittern.
  // den eingegeben wert stellt man sich fï¿½r die mitte des klanges (zwischen den teiltï¿½nen 5 und 6) vor
  // er wird dann je nach tonhï¿½he der teiltï¿½ne modifiziert

  // amplituden
  ampfac1:i = 0.05
  ampfac2:i = 0.1
  ampfac3:i = 0.23
  ampfac4:i = 0.3                                         // 1
  ampfac5:i = 0.2
  ampfac6:i = 0.18
  ampfac7:i = 0.1
  ampfac8:i = 0.067
  ampfac9:i = 0.05
  ampfac10:i = 0.04                                       // .3

  // verï¿½nderung durch ifnpartmod
  partmod1:k = table:k(0, fnpartmod)
  partmod2:k = table:k(1, fnpartmod)
  partmod3:k = table:k(2, fnpartmod)
  partmod4:k = table:k(3, fnpartmod)
  partmod5:k = table:k(4, fnpartmod)
  partmod6:k = table:k(5, fnpartmod)
  partmod7:k = table:k(6, fnpartmod)
  partmod8:k = table:k(7, fnpartmod)
  partmod9:k = table:k(8, fnpartmod)
  partmod10:k = table:k(9, fnpartmod)

  ampa:k = ampdb(amp)                                     // absolute amplituden
  amp1:k = ampa * ampfac1 * partmod1
  amp2:k = ampa * ampfac2 * partmod2
  amp3:k = ampa * ampfac3 * partmod3
  amp4:k = ampa * ampfac4 * partmod4
  amp5:k = ampa * ampfac5 * partmod5
  amp6:k = ampa * ampfac6 * partmod6
  amp7:k = ampa * ampfac7 * partmod7
  amp8:k = ampa * ampfac8 * partmod8
  amp9:k = ampa * ampfac9 * partmod9
  amp10:k = ampa * ampfac10 * partmod10

  // tatsï¿½chliche db-werte ohne abweichung
  amp1db:k = dbamp(amp1)
  amp2db:k = dbamp(amp2)
  amp3db:k = dbamp(amp3)
  amp4db:k = dbamp(amp4)
  amp5db:k = dbamp(amp5)
  amp6db:k = dbamp(amp6)
  amp7db:k = dbamp(amp7)
  amp8db:k = dbamp(amp8)
  amp9db:k = dbamp(amp9)
  amp10db:k = dbamp(amp10)

  // db-werte mit zufallsabweichung
  amp1db = randomi:k(amp1db - abwdb, amp1db + abwdb, abwfreq)
  amp2db = randomi:k(amp2db - abwdb, amp2db + abwdb, abwfreq)
  amp3db = randomi:k(amp3db - abwdb, amp3db + abwdb, abwfreq)
  amp4db = randomi:k(amp4db - abwdb, amp4db + abwdb, abwfreq)
  amp5db = randomi:k(amp5db - abwdb, amp5db + abwdb, abwfreq)
  amp6db = randomi:k(amp6db - abwdb, amp6db + abwdb, abwfreq)
  amp7db = randomi:k(amp7db - abwdb, amp7db + abwdb, abwfreq)
  amp8db = randomi:k(amp8db - abwdb, amp8db + abwdb, abwfreq)
  amp9db = randomi:k(amp9db - abwdb, amp9db + abwdb, abwfreq)
  amp10db = randomi:k(amp10db - abwdb, amp10db + abwdb, abwfreq)

  // frequenzen/verhï¿½ltnisse
  freqfac1:i = 272 / 437
  freqfac2:i = 538 / 437
  freqfac3:i = 874 / 437
  freqfac4:i = 1281 / 437
  freqfac5:i = 1755 / 437
  freqfac6:i = 2264 / 437
  freqfac7:i = 2813 / 437
  freqfac8:i = 3389 / 437
  freqfac9:i = 4822 / 437
  freqfac10:i = 5255 / 437

  // verhï¿½ltnisse fï¿½r das aufmodulierte signal
  mittel:i = 2000 / 437
  modfac1:i = freqfac1 / mittel
  modfac2:i = freqfac2 / mittel
  modfac3:i = freqfac3 / mittel
  modfac4:i = freqfac4 / mittel
  modfac5:i = freqfac5 / mittel
  modfac6:i = freqfac6 / mittel
  modfac7:i = freqfac7 / mittel
  modfac8:i = freqfac8 / mittel
  modfac9:i = freqfac9 / mittel
  modfac10:i = freqfac10 / mittel

  sin1:a = oscili:a(ampdb(amp1db), freq * freqfac1 + vib * modfac1, ifn, iphs)
  sin2:a = oscili:a(ampdb(amp2db), freq * freqfac2 + vib * modfac2, ifn, iphs)
  sin3:a = oscili:a(ampdb(amp3db), freq * freqfac3 + vib * modfac3, ifn, iphs)
  sin4:a = oscili:a(ampdb(amp4db), freq * freqfac4 + vib * modfac4, ifn, iphs)
  sin5:a = oscili:a(ampdb(amp5db), freq * freqfac5 + vib * modfac5, ifn, iphs)
  sin6:a = oscili:a(ampdb(amp6db), freq * freqfac6 + vib * modfac6, ifn, iphs)
  sin7:a = oscili:a(ampdb(amp7db), freq * freqfac7 + vib * modfac7, ifn, iphs)
  sin8:a = oscili:a(ampdb(amp8db), freq * freqfac8 + vib * modfac8, ifn, iphs)
  sin9:a = oscili:a(ampdb(amp9db), freq * freqfac9 + vib * modfac9, ifn, iphs)
  sin10:a = oscili:a(ampdb(amp10db), freq * freqfac10 + vib * modfac10, ifn, iphs)

  lle:a = sum:a(sin1, sin2, sin3, sin4, sin5, sin6, sin7, sin8, sin9, sin10)
  xout lle
endop

instr 1
  dur1:i = p4
  dur2:i = p5
  dur3:i = p6
  dur4:i = p7
  dur5:i = p8
  freq1:i = p9
  freq2:i = p10
  freq3:i = p11
  freq4:i = p12
  freq5:i = p13
  freq6:i = p14
  abwdb1:i = p15                                          // maximum der db-abweichung der 10 teiltï¿½ne nach oben und unten
  abwdb2:i = p16
  abwdb3:i = p17
  abwdb4:i = p18
  abwdb5:i = p19
  abwdb6:i = p20
  abwfq1:i = p21                                          // freq der neuen abw-werte
  abwfq2:i = p22
  abwfq3:i = p23
  abwfq4:i = p24
  abwfq5:i = p25
  abwfq6:i = p26
  fm1:i = p27                                             // modulator-tiefe
  fm2:i = p28
  fm3:i = p29
  fm4:i = p30
  fm5:i = p31
  fm6:i = p32
  laut:i = p33                                            // in db und abhï¿½ngig von abwdb
  fdout:i = p34

  freq:k = transeg:k(freq1, dur1, 3, freq2, dur2, 0, freq3, dur3, 0, freq4, dur4, -1, freq5, dur5, 0, freq6)
  abwdb:k = linseg:k(abwdb1, dur1, abwdb2, dur2, abwdb3, dur3, abwdb4, dur4, abwdb5, dur5, abwdb6)
  abwfq:k = linseg:k(abwfq1, dur1, abwfq2, dur2, abwfq3, dur3, abwfq4, dur4, abwfq5, dur5, abwfq6)

  // spektrale masken
  fnbas:i = 1                                             // tab nummer fï¿½r den output von ftmorf
  fnweg:i = 10                                            // tab nummer mit den tabellen durch die gegangen wird
  ndx:k = linseg:k(0, dur1, 1, dur2, 2, dur3, 3, dur4, 4, dur5, 5) // weg durch ftable 10
  ftmorf ndx, fnweg, fnbas

  // fm
  zittfq:k = randomi:k(10, 20, 1)
  zittief:k = linseg:k(fm1, dur1, fm2, dur2, fm3, dur3, fm4, dur4, fm5, dur5, fm6)
  zitt:k = oscili:k(zittief, zittfq, gSin)

  asin:a = jh_glocksin10(freq, laut, abwdb, abwfq, gSin, 0, fnweg, zitt)
  hul:a = linen:a(asin, 0, p3, fdout)
  ipan:i = (p34 - 4) / 6                                  // the seven voices from left to right
  aL:a, aR:a pan2 hul, ipan
  outs aL / 32768, aR / 32768

endin
</CsInstruments>
<CsScore>
// the seven files of the piece in one score. All durations are a third of the original.
i 1 0 55.333 21.000 9.333 9.333 10.000 5.667 136 205 205 205 81.5  81.5  9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 10
i 1 0 55.333 21.333 8.667 8.667 11.333 5.333 151 272 272 272 97    97    9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 9
i 1 0 55.333 21.667 8.333 8.000 12.333 5.000 186 302 302 302 108.5 108.5 9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 8
i 1 0 55.333 22.000 8.000 7.667 13.000 4.667 217 326 326 326 136   136   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 7
i 1 0 55.333 22.333 8.000 8.000 12.667 4.333 326 372 372 372 151   151   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 6
i 1 0 55.333 22.667 8.333 8.000 12.333 4.000 388 388 388 388 186   186   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 5
i 1 0 55.333 23.000 8.333 8.333 12.000 3.667 410 434 434 434 205   205   9 6 0 6 9 12 1 1 1 1 2 5 0 0 0
    0 0 8 55 4
e
</CsScore>
</CsoundSynthesizer>
