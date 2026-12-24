<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-harmonicsweep-modern.csd: From One Harmonic to Another
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 13, 1, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 1025, 13, 1, 1, 0, 1, 1)
Tab3@global:i = ftgen(3, 0, 1025, 13, 1, 1, 0, 1, 0, 1)
Tab4@global:i = ftgen(4, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 1)
Tab5@global:i = ftgen(5, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 1)
Tab6@global:i = ftgen(6, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 1)
Tab7@global:i = ftgen(7, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1)
Tab8@global:i = ftgen(8, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 1)
Tab9@global:i = ftgen(9, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1)
Tab10@global:i = ftgen(10, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab11@global:i = ftgen(11, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab12@global:i = ftgen(12, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab13@global:i = ftgen(13, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab14@global:i = ftgen(14, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab15@global:i = ftgen(15, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab16@global:i = ftgen(16, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab17@global:i = ftgen(17, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab18@global:i = ftgen(18, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab19@global:i = ftgen(19, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab20@global:i = ftgen(20, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab21@global:i = ftgen(21, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab22@global:i = ftgen(22, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab23@global:i = ftgen(23, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab24@global:i = ftgen(24, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab25@global:i = ftgen(25, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab26@global:i = ftgen(26, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab27@global:i = ftgen(27, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab28@global:i = ftgen(28, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab29@global:i = ftgen(29, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab30@global:i = ftgen(30, 0, 1025, 13, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
Tab50@global:i = ftgen(50, 0, 1025, 10, 1)  // Sine

instr 1                  // Harmonic sweep generator.

  levl:i = p4            // Output level
  ipitch:i = cpspch(p5)  // Pitch
  tabl1:i = p6           // Start harmonic
  tabl2:i = p7           // End harmonic
  det:i = p8             // Detune

  k1:k = line:k(1, p3, 0)
  a1:a = oscili:a(0.5, ipitch + det, 50, -1)
  a2:a = tablei:a(a1, tabl1, 1, 0.5)
  a3:a = tablei:a(a1, tabl2, 1, 0.5)
  aout:a = a2 * k1 + a3 * (1 - k1)
  outall aout * levl

endin
</CsInstruments>
<CsScore>
t 0 120

//  Strt Leng Levl Pitch Tabl1 Tabl2 Detune
i 1 0.00 1.00 1.00 06.00 1     2     0.00
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     <     .
i 1 +    .    .    .     <     30    .
i 1 +    .    .    .     30    1     .
e
</CsScore>
</CsoundSynthesizer>
