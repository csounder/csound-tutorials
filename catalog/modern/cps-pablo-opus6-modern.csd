<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-pablo-opus6-modern.csd: Opus 6
// Frank Pablo. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096., 10., 1.)
Tab2@global:i = ftgen(2, 0, 8192., 7., 0., 8192., 1.)
Tab3@global:i = ftgen(3, 0, 8192., 9., 1., 1., 90)

// sr =44100
// kr = 4410
// ksmps = 10

grvb@global:a init 0
grvb2@global:a init 0
ga1@global:a init 0                                       // for instr4
ga2@global:a init 0                                       // for instr4

instr 1

  // rand envelope
  randamp:k = linseg:k(p82, p3 * p83, p84, p3 * p85, p86, p3 * 87, p88)

  // original line
  vol:k = linseg:k(0, 0.01, 0, p3 * p14, p15, p3 * p16, p15, p3 * p17, 0, 0.01, 0)
  rand1:k = randi:k(randamp, 1, 0.001)
  a1:a = oscil:a(vol, p5 + rand1, 1)
  // first 2 branches
  vol2:k = linseg:k(0, 0.01, 0, p3 * p18, p19, p3 * p20, p21, p3 * p22, p21, p3 * p23, 0, 0.01, 0)
  freq2:k = linseg:k(1, p3 * p66, 1, p3 * p67 * 2, p6 * 0.7, p3 * p67 * 0.5, p6, 0.01, p6)
  // UP
  rand2:k = randi:k(randamp, 1, 0.002)
  a11:a = oscil:a(vol2, p5 + freq2 + rand2, 1)
  // down
  rand3:k = randi:k(randamp, 1, 0.003)
  a10:a = oscil:a(vol2, p5 - freq2 + rand3, 1)

  // second 4 branches
  vol4:k = linseg:k(0, 0.01, 0, p3 * p24, p25, p3 * p26, p27, p3 * p28, p27, p3 * p29, 0, 0.01, 0)
  freq4:k = linseg:k(0, p3 * p68, 0, p3 * p69, p7, 1, p7)

  // from a11
  rand4:k = randi:k(randamp, 1, 0.004)
  a111:a = oscil:a(vol4, p5 + freq2 + freq4, 1)
  rand5:k = randi:k(randamp, 1, 0.005)
  a110:a = oscil:a(vol4, p5 + freq2 - freq4, 1)

  // from a10
  rand6:k = randi:k(randamp, 1, 0.006)
  a101:a = oscil:a(vol4, p5 - freq2 + freq4, 1)
  rand7:k = randi:k(randamp, 1, 0.007)
  a100:a = oscil:a(vol4, p5 - freq2 - freq4, 1)

  // third 8 branches
  vol8:k = linseg:k(0, 0.01, 0, p3 * p30, p31, p3 * p32, p33, p3 * p34, p33, p3 * p35, 0, 0.01, 0)
  freq8:k = linseg:k(0, p3 * p70, 0, p3 * p71, p8, 1, p8)

  // from a111
  rand8:k = randi:k(randamp, 1, 0.007)
  a1111:a = oscil:a(vol8, p5 + freq2 + freq4 + freq8 + rand8, 1)
  rand9:k = randi:k(randamp, 1, 0.008)
  a1110:a = oscil:a(vol8, p5 + freq2 + freq4 - freq8 + rand9, 1)
  // from a110
  rand10:k = randi:k(randamp, 1, 0.009)
  a1101:a = oscil:a(vol8, p5 + freq2 - freq4 + freq8 + rand10, 1)
  rand11:k = randi:k(randamp, 1, 0.010)
  a1100:a = oscil:a(vol8, p5 + freq2 - freq4 - freq8 + rand11, 1)
  // from a101
  rand12:k = randi:k(randamp, 1, 0.011)
  a1011:a = oscil:a(vol8, p5 - freq2 + freq4 + freq8 + rand12, 1)
  rand13:k = randi:k(randamp, 1, 0.012)
  a1010:a = oscil:a(vol8, p5 - freq2 + freq4 - freq8 + rand13, 1)
  // from a100
  rand14:k = randi:k(randamp, 1, 0.013)
  a1001:a = oscil:a(vol8, p5 - freq2 - freq4 + freq8 + rand14, 1)
  rand15:k = randi:k(randamp, 1, 0.014)
  a1000:a = oscil:a(vol8, p5 - freq2 - freq4 - freq8 + rand15, 1)

  // fourth 16 branches
  vol16:k = linseg:k(0, 0.1, 0, p3 * p36, p37, p3 * p38, p39, p3 * p40, p39, p3 * p41, 0, 0.01, 0)
  freq16:k = linseg:k(0, p3 * p72, 0, p3 * p73, p9, 1, p9)
  // from a1111
  rand16:k = randi:k(randamp, 1, 0.016)
  a11111:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 + freq16 + rand16, 1)
  rand17:k = randi:k(randamp, 1, 0.017)
  a11110:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 - freq16 + rand17, 1)

  // from a1110
  rand18:k = randi:k(randamp, 1, 0.018)
  a11101:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 + freq16 + rand18, 1)
  rand19:k = randi:k(randamp, 1, 0.019)
  a11100:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 - freq16 + rand19, 1)

  // from a1101
  rand20:k = randi:k(randamp, 1, 0.020)
  a11011:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 + freq16 + rand20, 1)
  rand21:k = randi:k(randamp, 1, 0.021)
  a11010:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 - freq16 + rand20, 1)

  // from a1100
  rand22:k = randi:k(randamp, 1, 0.022)
  a11001:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 + freq16 + rand22, 1)
  rand23:k = randi:k(randamp, 1, 0.023)
  a11000:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 - freq16 + rand23, 1)

  // from a1011
  rand24:k = randi:k(randamp, 1, 0.024)
  a10111:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 + freq16 + rand24, 1)
  rand25:k = randi:k(randamp, 1, 0.025)
  a10110:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 - freq16 + rand25, 1)
  // from a1010
  rand26:k = randi:k(randamp, 1, 0.026)
  a10101:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 + freq16 + rand26, 1)
  rand27:k = randi:k(randamp, 1, 0.027)
  a10100:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 - freq16 + rand27, 1)

  // from a1001
  rand28:k = randi:k(randamp, 1, 0.028)
  a10011:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 + freq16 + rand28, 1) // 13
  rand29:k = randi:k(randamp, 1, 0.029)
  a10010:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 - freq16 + rand29, 1)
  // from a1000
  rand30:k = randi:k(randamp, 1, 0.030)
  a10001:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 + freq16 + rand30, 1)
  rand31:k = randi:k(randamp, 1, 0.031)
  a10000:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 - freq16 + rand31, 1)

  // fifth 32 branches
  vol32:k = linseg:k(0, 0.01, 0, p3 * p42, p43, p3 * p44, p45, p3 * p46, p45, p3 * p47, 0, 0.01, 0)
  freq32:k = linseg:k(0, p3 * p74, 0, p3 * p75, p10, 1, p10)

  // from a11111
  rand32:k = randi:k(randamp, 1, 0.032)
  a111111:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + rand32, 1)
  rand33:k = randi:k(randamp, 1, 0.033)
  a111110:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + rand33, 1)

  // from a11110
  rand34:k = randi:k(randamp, 1, 0.034)
  a111101:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + rand34, 1)
  rand35:k = randi:k(randamp, 1, 0.035)
  a111100:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + rand35, 1)

  // from a11101
  rand36:k = randi:k(randamp, 1, 0.036)
  a111011:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + rand36, 1) // 5
  rand37:k = randi:k(randamp, 1, 0.037)
  a111010:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + rand37, 1)

  // from a11100
  rand38:k = randi:k(randamp, 1, 0.038)
  a111001:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + rand38, 1)
  rand39:k = randi:k(randamp, 1, 0.039)
  a111000:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + rand39, 1)

  a32a:a = a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

  // from a11011
  rand40:k = randi:k(randamp, 1, 0.040)
  a110111:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + rand40, 1) // 9
  rand41:k = randi:k(randamp, 1, 0.041)
  a110110:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + rand41, 1)

  // from a11010
  rand42:k = randi:k(randamp, 1, 0.042)
  a110101:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + rand42, 1)
  rand43:k = randi:k(randamp, 1, 0.043)
  a110100:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + rand43, 1)

  // from a11001
  rand44:k = randi:k(randamp, 1, 0.044)
  a110011:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + rand44, 1) // 13
  rand45:k = randi:k(randamp, 1, 0.045)
  a110010:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + rand45, 1)

  // from a11000
  rand46:k = randi:k(randamp, 1, 0.046)
  a110001:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + rand46, 1) // 15
  rand47:k = randi:k(randamp, 1, 0.047)
  a110000:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + rand47, 1)

  a32b:a = a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

  // from a10111
  rand48:k = randi:k(randamp, 1, 0.048)
  a101111:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + rand48, 1)
  rand49:k = randi:k(randamp, 1, 0.049)
  a101110:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + rand49, 1)

  // from a10110
  rand49 = randi:k(randamp, 1, 0.049)
  a101101:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + rand49, 1) // 19
  rand50:k = randi:k(randamp, 1, 0.050)
  a101100:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + rand50, 1)

  // from a10101
  rand50 = randi:k(randamp, 1, 0.050)
  a101011:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + rand50, 1) // 21
  rand51:k = randi:k(randamp, 1, 0.051)
  a101010:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + rand51, 1)

  // from a10100
  rand52:k = randi:k(randamp, 1, 0.052)
  a101001:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + rand52, 1) // 23
  rand53:k = randi:k(randamp, 1, 0.053)
  a101000:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + rand53, 1)

  a32c:a = a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

  // from a10011
  rand54:k = randi:k(randamp, 1, 0.054)
  a100111:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + rand54, 1)
  rand55:k = randi:k(randamp, 1, 0.055)
  a100110:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + rand55, 1)

  // from a10010
  rand56:k = randi:k(randamp, 1, 0.056)
  a100101:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + rand56, 1) // 27
  rand57:k = randi:k(randamp, 1, 0.057)
  a100100:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + rand57, 1)

  // from a10001
  rand58:k = randi:k(randamp, 1, 0.058)
  a100011:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + rand58, 1)
  rand59:k = randi:k(randamp, 1, 0.059)
  a100010:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + rand59, 1)

  // from a10000
  rand60:k = randi:k(randamp, 1, 0.060)
  a100001:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + rand60, 1)
  rand61:k = randi:k(randamp, 1, 0.061)
  a100000:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + rand61, 1)

  a32d:a = a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

  // sixth 64 branches
  vol64:k = linseg:k(0, 0.01, 0, p3 * p48, p49, p3 * p50, p51, p3 * p52, p51, p3 * p53, 0, 0.01, 0)
  freq64:k = linseg:k(0, p3 * p76, 0, p3 * p77, p11, 1, p11)

  // from a111111
  rand62:k = randi:k(randamp, 1, 0.062)
  a1111111:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand62, 1)
  rand63:k = randi:k(randamp, 1, 0.063)
  a1111110:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand63, 1) // 2

  // from a111110
  rand64:k = randi:k(randamp, 1, 0.064)
  a1111101:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand64, 1)
  rand65:k = randi:k(randamp, 1, 0.065)
  a1111100:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand65, 1) // 4

  // from a111101
  rand66:k = randi:k(randamp, 1, 0.066)
  a1111011:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand66, 1)
  rand67:k = randi:k(randamp, 1, 0.067)
  a1111010:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand67, 1) // 6

  // from a111100
  rand68:k = randi:k(randamp, 1, 0.068)
  a1111001:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand68, 1)
  rand69:k = randi:k(randamp, 1, 0.069)
  a1111000:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand69, 1) // 8

  a64a:a = a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

  // from a111011
  rand70:k = randi:k(randamp, 1, 0.070)
  a1110111:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand70, 1)
  rand71:k = randi:k(randamp, 1, 0.071)
  a1110110:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand71, 1)

  // from a111010
  rand72:k = randi:k(randamp, 1, 0.072)
  a1110101:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand72, 1) // 12
  rand73:k = randi:k(randamp, 1, 0.073)
  a1110100:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand73, 1)

  // from a111001
  rand74:k = randi:k(randamp, 1, 0.074)
  a1110011:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand74, 1)
  rand75:k = randi:k(randamp, 1, 0.075)
  a1110010:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand75, 1)

  // from a111000
  rand76:k = randi:k(randamp, 1, 0.076)
  a1110001:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand76, 1) // 16
  rand77:k = randi:k(randamp, 1, 0.077)
  a1110000:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand77, 1)

  a64b:a = a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

  // from a110111
  rand78:k = randi:k(randamp, 1, 0.078)
  a1101111:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand78, 1)
  rand79:k = randi:k(randamp, 1, 0.079)
  a1101110:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand79, 1)

  // from a110110
  rand80:k = randi:k(randamp, 1, 0.080)
  a1101101:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand80, 1) // 20
  rand81:k = randi:k(randamp, 1, 0.081)
  a1101100:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand81, 1)

  // from a110101
  rand82:k = randi:k(randamp, 1, 0.082)
  a1101011:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand82, 1)
  rand83:k = randi:k(randamp, 1, 0.083)
  a1101010:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand83, 1)

  // from a110100
  rand84:k = randi:k(randamp, 1, 0.084)
  a1101001:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand84, 1) // 24
  rand85:k = randi:k(randamp, 1, 0.085)
  a1101000:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand85, 1)

  a64c:a = a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

  // from a110011
  rand86:k = randi:k(randamp, 1, 0.086)
  a1100111:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand86, 1)
  rand87:k = randi:k(randamp, 1, 0.087)
  a1100110:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand87, 1) // 26

  // from a110010
  rand88:k = randi:k(randamp, 1, 0.088)
  a1100101:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand88, 1)
  rand89:k = randi:k(randamp, 1, 0.089)
  a1100100:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand89, 1) // 28

  // from a110001
  rand90:k = randi:k(randamp, 1, 0.090)
  a1100011:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand90, 1)
  rand91:k = randi:k(randamp, 1, 0.091)
  a1100010:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand91, 1) // 30

  // from a110000
  rand92:k = randi:k(randamp, 1, 0.092)
  a1100001:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand92, 1)
  rand93:k = randi:k(randamp, 1, 0.093)
  a1100000:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand93, 1) // 32

  a64d:a = a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

  // from a101111
  rand94:k = randi:k(randamp, 1, 0.094)
  a1011111:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand94, 1)
  rand95:k = randi:k(randamp, 1, 0.095)
  a1011110:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand95, 1)

  // from a101110
  rand96:k = randi:k(randamp, 1, 0.096)
  a1011101:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand96, 1)
  rand97:k = randi:k(randamp, 1, 0.097)
  a1011100:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand97, 1) // 36

  // from a101101
  rand98:k = randi:k(randamp, 1, 0.098)
  a1011011:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand98, 1)
  rand99:k = randi:k(randamp, 1, 0.099)
  a1011010:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand99, 1)

  // from a101100
  rand100:k = randi:k(randamp, 1, 0.100)
  a1011001:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand100, 1)
  rand101:k = randi:k(randamp, 1, 0.101)
  a1011000:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand101, 1) // 40

  a64e:a = a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

  // from a101011
  rand102:k = randi:k(randamp, 1, 0.103)
  a1010111:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand102, 1)
  rand103:k = randi:k(randamp, 1, 0.103)
  a1010110:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand103, 1)

  // from a101010
  rand104:k = randi:k(randamp, 1, 0.104)
  a1010101:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand104, 1)
  rand105:k = randi:k(randamp, 1, 0.105)
  a1010100:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand105, 1) // 44

  // from a101001
  rand106:k = randi:k(randamp, 1, 0.106)
  a1010011:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand106, 1)
  rand107:k = randi:k(randamp, 1, 0.107)
  a1010010:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand107, 1)

  // from a101000
  rand108:k = randi:k(randamp, 1, 0.108)
  a1010001:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand108, 1)
  rand109:k = randi:k(randamp, 1, 0.109)
  a1010000:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand109, 1) // 48

  a64f:a = a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

  // from a100111
  rand110:k = randi:k(randamp, 1, 0.110)
  a1001111:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand110, 1)
  rand111:k = randi:k(randamp, 1, 0.111)
  a1001110:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand111, 1)

  // from a100110
  rand111 = randi:k(randamp, 1, 0.111)
  a1001101:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand111, 1)
  rand112:k = randi:k(randamp, 1, 0.112)
  a1001100:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand112, 1) // 52

  // from a100101
  rand113:k = randi:k(randamp, 1, 0.113)
  a1001011:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand113, 1)
  rand114:k = randi:k(randamp, 1, 0.114)
  a1001010:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand114, 1)

  // from a100100
  rand115:k = randi:k(randamp, 1, 0.115)
  a1001001:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand115, 1)
  rand116:k = randi:k(randamp, 1, 0.116)
  a1001000:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand115, 1) // 56

  a64g:a = a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

  // from a100011
  rand117:k = randi:k(randamp, 1, 0.117)
  a1000111:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand117, 1)
  rand118:k = randi:k(randamp, 1, 0.118)
  a1000110:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand118, 1)

  // from a100010
  rand119:k = randi:k(randamp, 1, 0.119)
  a1000101:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand119, 1)
  rand120:k = randi:k(randamp, 1, 0.120)
  a1000100:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand120, 1) // 60

  // from a100001
  rand1200:k = randi:k(randamp, 1, 0.120)
  a1000011:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand1200, 1)
  rand121:k = randi:k(randamp, 1, 0.121)
  a1000010:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand121, 1)

  // from a100000
  rand122:k = randi:k(randamp, 1, 0.122)
  a1000001:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand122, 1)
  rand123:k = randi:k(randamp, 1, 0.123)
  a1000000:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand123, 1) // 64

  a64h:a = a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

  // seventh 128 branches

  vol128:k = linseg:k(0, 0.01, 0, p3 * p54, p55, p3 * p56, p57, p3 * p58, p57, p3 * p59, 0, 0.01, 0)
  freq128:k = linseg:k(0, p3 * p78, 0, p3 * p79, p12, 1, p12)

  // from a1111111
  rand124:k = randi:k(randamp, 1, 0.124)
  a11111111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand124, 1)
  rand125:k = randi:k(randamp, 1, 0.125)
  a11111110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand125, 1) // 2

  // from a1111110
  rand126:k = randi:k(randamp, 1, 0.126)
  a11111101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand126, 1)
  rand127:k = randi:k(randamp, 1, 0.127)
  a11111100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand127, 1) // 4

  // from a1111101
  rand128:k = randi:k(randamp, 1, 0.128)
  a11111011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand128, 1)
  rand129:k = randi:k(randamp, 1, 0.129)
  a11111010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand129, 1) // 6

  // from a1111100
  rand130:k = randi:k(randamp, 1, 0.130)
  a11111001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand130, 1)
  rand131:k = randi:k(randamp, 1, 0.131)
  a11111000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand131, 1) // 8

  a128a:a = a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

  // from a1111011
  rand132:k = randi:k(randamp, 1, 0.132)
  a11110111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand132, 1)
  rand133:k = randi:k(randamp, 1, 0.133)
  a11110110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand133, 1) // 10

  // from a1111010
  rand134:k = randi:k(randamp, 1, 0.134)
  a11110101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand134, 1)
  rand135:k = randi:k(randamp, 1, 0.135)
  a11110100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand135, 1) // 12

  // from a1111001
  rand136:k = randi:k(randamp, 1, 0.136)
  a11110011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand136, 1)
  rand137:k = randi:k(randamp, 1, 0.137)
  a11110010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand137, 1) // 14

  // from a1111000
  rand138:k = randi:k(randamp, 1, 0.138)
  a11110001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand138, 1)
  rand139:k = randi:k(randamp, 1, 0.139)
  a11110000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand139, 1) // 16

  a128b:a = a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

  // from a1110111
  rand140:k = randi:k(randamp, 1, 0.140)
  a11101111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand140, 1)
  rand141:k = randi:k(randamp, 1, 0.141)
  a11101110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand141, 1) // 18

  // from a1110110
  rand142:k = randi:k(randamp, 1, 0.142)
  a11101101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand142, 1)
  rand143:k = randi:k(randamp, 1, 0.143)
  a11101100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand143, 1) // 20

  // from a1110101
  rand144:k = randi:k(randamp, 1, 0.144)
  a11101011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand144, 1)
  rand145:k = randi:k(randamp, 1, 0.145)
  a11101010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand145, 1) // 22

  // from a1110100
  rand146:k = randi:k(randamp, 1, 0.146)
  a11101001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand146, 1)
  rand147:k = randi:k(randamp, 1, 0.147)
  a11101000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand147, 1) // 24

  a128c:a = a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

  // from a1110011
  rand148:k = randi:k(randamp, 1, 0.148)
  a11100111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand148, 1)
  rand149:k = randi:k(randamp, 1, 0.149)
  a11100110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand149, 1) // 26

  // from a1110010
  rand150:k = randi:k(randamp, 1, 0.150)
  a11100101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand150, 1)
  rand151:k = randi:k(randamp, 1, 0.151)
  a11100100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand151, 1) // 28

  // from a1110001
  rand152:k = randi:k(randamp, 1, 0.152)
  a11100011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand152, 1)
  rand153:k = randi:k(randamp, 1, 0.153)
  a11100010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand153, 1) // 30

  // from a1110000
  rand154:k = randi:k(randamp, 1, 0.154)
  a11100001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand154, 1)
  rand155:k = randi:k(randamp, 1, 0.155)
  a11100000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand155, 1) // 32

  a128d:a = a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

  // from a1101111
  rand156:k = randi:k(randamp, 1, 0.156)
  a11011111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand156, 1)
  rand157:k = randi:k(randamp, 1, 0.157)
  a11011110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand157, 1) // 34

  // from a1101110
  rand158:k = randi:k(randamp, 1, 0.158)
  a11011101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand158, 1)
  rand159:k = randi:k(randamp, 1, 0.159)
  a11011100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand159, 1) // 36

  // from a1101101
  rand160:k = randi:k(randamp, 1, 0.160)
  a11011011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 + freq128 + rand160, 1)
  rand161:k = randi:k(randamp, 1, 0.161)
  a11011010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 - freq128 + rand161, 1) // 38

  // from a1101100
  rand162:k = randi:k(randamp, 1, 0.162)
  a11011001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand162, 1)
  rand163:k = randi:k(randamp, 1, 0.163)
  a11011000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand163, 1) // 40

  a128e:a = a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

  // from a1101011
  rand164:k = randi:k(randamp, 1, 0.164)
  a11010111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand164, 1)
  rand165:k = randi:k(randamp, 1, 0.165)
  a11010110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand165, 1) // 42

  // from a1101010
  rand166:k = randi:k(randamp, 1, 0.166)
  a11010101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand166, 1)
  rand167:k = randi:k(randamp, 1, 0.167)
  a11010100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand167, 1) // 44

  // from a1101001
  rand168:k = randi:k(randamp, 1, 0.168)
  a11010011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand168, 1)
  rand169:k = randi:k(randamp, 1, 0.169)
  a11010010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand169, 1) // 46

  // from a1101000
  rand170:k = randi:k(randamp, 1, 0.170)
  a11010001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand170, 1)
  rand171:k = randi:k(randamp, 1, 0.171)
  a11010000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand171, 1) // 48

  a128f:a = a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

  // from a1100111
  rand172:k = randi:k(randamp, 1, 0.172)
  a11001111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand172, 1)
  rand173:k = randi:k(randamp, 1, 0.173)
  a11001110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand173, 1) // 50

  // from a1100110
  rand174:k = randi:k(randamp, 1, 0.174)
  a11001101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand174, 1)
  rand175:k = randi:k(randamp, 1, 0.175)
  a11001100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand175, 1) // 52

  // from a1100101
  rand176:k = randi:k(randamp, 1, 0.176)
  a11001011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand176, 1)
  rand177:k = randi:k(randamp, 1, 0.177)
  a11001010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand177, 1) // 54

  // from a1100100
  rand178:k = randi:k(randamp, 1, 0.178)
  a11001001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand178, 1)
  rand179:k = randi:k(randamp, 1, 0.179)
  a11001000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand179, 1) // 56

  a128g:a = a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

  // from a1100011
  rand180:k = randi:k(randamp, 1, 0.180)
  a11000111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand180, 1)
  rand181:k = randi:k(randamp, 1, 0.181)
  a11000110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand181, 1) // 58

  // from a1100010
  rand182:k = randi:k(randamp, 1, 0.182)
  a11000101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand182, 1)
  rand183:k = randi:k(randamp, 1, 0.183)
  a11000100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand183, 1) // 60

  // from a1100001
  rand184:k = randi:k(randamp, 1, 0.184)
  a11000011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand184, 1)
  rand185:k = randi:k(randamp, 1, 0.185)
  a11000010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand185, 1) // 62

  // from a1100000
  rand186:k = randi:k(randamp, 1, 0.186)
  a11000001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand186, 1)
  rand187:k = randi:k(randamp, 1, 0.187)
  a11000000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand187, 1) // 64

  a128h:a = a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

  // from a1011111
  rand188:k = randi:k(randamp, 1, 0.188)
  a10111111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand188, 1)
  rand189:k = randi:k(randamp, 1, 0.189)
  a10111110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand189, 1) // 66

  // from a1011110
  rand190:k = randi:k(randamp, 1, 0.190)
  a10111101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand190, 1)
  rand191:k = randi:k(randamp, 1, 0.191)
  a10111100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand191, 1) // 68

  // from a1011101
  rand192:k = randi:k(randamp, 1, 0.192)
  a10111011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand192, 1)
  rand193:k = randi:k(randamp, 1, 0.193)
  a10111010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand193, 1) // 70

  // from a1011100
  rand194:k = randi:k(randamp, 1, 0.194)
  a10111001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand194, 1)
  rand195:k = randi:k(randamp, 1, 0.195)
  a10111000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand195, 1) // 72

  a128i:a = a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

  // from a1011011
  rand196:k = randi:k(randamp, 1, 0.196)
  a10110111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand196, 1)
  rand197:k = randi:k(randamp, 1, 0.197)
  a10110110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand197, 1) // 74

  // from a1011010
  rand198:k = randi:k(randamp, 1, 0.198)
  a10110101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand198, 1)
  rand199:k = randi:k(randamp, 1, 0.199)
  a10110100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand199, 1) // 76

  // from a1011001
  rand200:k = randi:k(randamp, 1, 0.200)
  a10110011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand200, 1)
  rand201:k = randi:k(randamp, 1, 0.201)
  a10110010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand201, 1) // 78

  // from a1011000
  rand202:k = randi:k(randamp, 1, 0.202)
  a10110001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand202, 1)
  rand203:k = randi:k(randamp, 1, 0.203)
  a10110000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand203, 1) // 80

  a128j:a = a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

  // from a1010111
  rand204:k = randi:k(randamp, 1, 0.204)
  a10101111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand204, 1)
  rand205:k = randi:k(randamp, 1, 0.205)
  a10101110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand205, 1) // 82

  // from a1010110
  rand206:k = randi:k(randamp, 1, 0.206)
  a10101101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand206, 1)
  rand207:k = randi:k(randamp, 1, 0.207)
  a10101100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand207, 1) // 84

  // from a1010101
  rand207 = randi:k(randamp, 1, 0.207)
  a10101011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand207, 1)
  rand208:k = randi:k(randamp, 1, 0.208)
  a10101010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand208, 1) // 86

  // from a1010100
  rand209:k = randi:k(randamp, 1, 0.209)
  a10101001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand209, 1)
  rand210:k = randi:k(randamp, 1, 0.210)
  a10101000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand210, 1) // 88

  a128k:a = a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

  // from a1010011
  rand211:k = randi:k(randamp, 1, 0.211)
  a10100111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand211, 1)
  rand212:k = randi:k(randamp, 1, 0.212)
  a10100110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand212, 1) // 90

  // from a1010010
  rand213:k = randi:k(randamp, 1, 0.213)
  a10100101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand213, 1)
  rand214:k = randi:k(randamp, 1, 0.214)
  a10100100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand214, 1) // 92

  // from a1010001
  rand215:k = randi:k(randamp, 1, 0.215)
  a10100011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand215, 1)
  rand216:k = randi:k(randamp, 1, 0.216)
  a10100010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand216, 1) // 94

  // from a1010000
  rand217:k = randi:k(randamp, 1, 0.217)
  a10100001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand217, 1)
  rand218:k = randi:k(randamp, 1, 0.218)
  a10100000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand218, 1) // 96

  a128l:a = a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

  // from a1001111
  rand219:k = randi:k(randamp, 1, 0.219)
  a10011111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand219, 1)
  rand220:k = randi:k(randamp, 1, 0.221)
  a10011110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand220, 1) // 98

  // from a1001110
  rand221:k = randi:k(randamp, 1, 0.221)
  a10011101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand221, 1)
  rand222:k = randi:k(randamp, 1, 0.222)
  a10011100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand222, 1) // 100

  // from a1001101
  rand223:k = randi:k(randamp, 1, 0.223)
  a10011011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand223, 1)
  rand224:k = randi:k(randamp, 1, 0.224)
  a10011010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand224, 1) // 102

  // from a1001100
  rand224 = randi:k(randamp, 1, 0.224)
  a10011001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand224, 1)
  rand225:k = randi:k(randamp, 1, 0.225)
  a10011000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand225, 1) // 104

  a128m:a = a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

  // from a1001011
  rand226:k = randi:k(randamp, 1, 0.226)
  a10010111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand226, 1)
  rand227:k = randi:k(randamp, 1, 0.227)
  a10010110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand227, 1) // 106

  // from a1001010
  rand228:k = randi:k(randamp, 1, 0.228)
  a10010101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand228, 1)
  rand229:k = randi:k(randamp, 1, 0.229)
  a10010100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand229, 1) // 108

  // from a1001001
  rand230:k = randi:k(randamp, 1, 0.230)
  a10010011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand230, 1)
  rand231:k = randi:k(randamp, 1, 0.231)
  a10010010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand231, 1) // 110

  // from a1001000
  rand232:k = randi:k(randamp, 1, 0.232)
  a10010001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand232, 1)
  rand233:k = randi:k(randamp, 1, 0.233)
  a10010000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand233, 1) // 112

  a128n:a = a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

  // from a1000111
  rand234:k = randi:k(randamp, 1, 0.234)
  a10001111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand234, 1)
  rand235:k = randi:k(randamp, 1, 0.235)
  a10001110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand235, 1) // 114

  // from a1000110
  rand236:k = randi:k(randamp, 1, 0.236)
  a10001101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand236, 1)
  rand237:k = randi:k(randamp, 1, 0.237)
  a10001100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand237, 1) // 116

  // from a1000101
  rand238:k = randi:k(randamp, 1, 0.238)
  a10001011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand238, 1)
  rand239:k = randi:k(randamp, 1, 0.239)
  a10001010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand239, 1) // 118

  // from a1000100
  rand240:k = randi:k(randamp, 1, 0.240)
  a10001001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand240, 1)
  rand241:k = randi:k(randamp, 1, 0.241)
  a10001000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand241, 1) // 120

  a128o:a = a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

  // from a1000011
  rand242:k = randi:k(randamp, 1, 0.242)
  a10000111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand242, 1)
  rand243:k = randi:k(randamp, 1, 0.243)
  a10000110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand243, 1) // 122

  // from a1000010
  rand244:k = randi:k(randamp, 1, 0.244)
  a10000101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand244, 1)
  rand245:k = randi:k(randamp, 1, 0.245)
  a10000100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand245, 1) // 124

  // from a1000001
  rand246:k = randi:k(randamp, 1, 0.246)
  a10000011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand246, 1)
  rand247:k = randi:k(randamp, 1, 0.247)
  a10000010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand247, 1) // 126

  // from a1000000
  rand247 = randi:k(randamp, 1, 0.247)
  a10000001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand247, 1)
  rand248:k = randi:k(randamp, 1, 0.248)
  a10000000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand248, 1) // 128

  a128p:a = a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000
  // eight 256 branches

  vol256:k = linseg:k(0, 0.01, 0, p3 * p60, p61, p3 * p62, p63, p3 * p64, p63, p3 * p65, 0, 0.01, 0)
  freq256:k = linseg:k(0, p3 * p80, 0, p3 * p81, p13, 1, p13)

  // from a11111111
  rand249:k = randi:k(randamp, 1, 0.249)
  a111111111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand249, 1)
  rand2490:k = randi:k(randamp, 1, 0.2491)
  a111111110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand2490, 1) // 2

  // from a11111110
  rand250:k = randi:k(randamp, 1, 0.250)
  a111111101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand250, 1)
  rand251:k = randi:k(randamp, 1, 0.251)
  a111111100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand251, 1) // 4

  // from a11111101
  rand252:k = randi:k(randamp, 1, 0.252)
  a111111011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand252, 1)
  rand253:k = randi:k(randamp, 1, 0.253)
  a111111010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand253, 1) // 6

  // from a11111100
  rand254:k = randi:k(randamp, 1, 0.254)
  a111111001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand254, 1)
  rand255:k = randi:k(randamp, 1, 0.255)
  a111111000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand255, 1) // 8

  a256a:a = a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

  // from a11111011
  rand256:k = randi:k(randamp, 1, 0.256)
  a111110111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand256, 1)
  rand257:k = randi:k(randamp, 1, 0.257)
  a111110110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand257, 1) // 10

  // from a11111010
  rand258:k = randi:k(randamp, 1, 0.258)
  a111110101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand258, 1)
  rand259:k = randi:k(randamp, 1, 0.259)
  a111110100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand259, 1) // 12

  // from a11111001
  rand260:k = randi:k(randamp, 1, 0.260)
  a111110011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand260, 1)
  rand261:k = randi:k(randamp, 1, 0.261)
  a111110010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand261, 1) // 14

  // from a11111000
  rand262:k = randi:k(randamp, 1, 0.262)
  a111110001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand262, 1)
  rand263:k = randi:k(randamp, 1, 0.263)
  a111110000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand263, 1) // 16

  a256b:a = a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

  // from a11110111
  rand264:k = randi:k(randamp, 1, 0.264)
  a111101111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand264, 1)
  rand265:k = randi:k(randamp, 1, 0.265)
  a111101110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand265, 1) // 18

  // from a11110110
  rand266:k = randi:k(randamp, 1, 0.266)
  a111101101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand266, 1)
  rand267:k = randi:k(randamp, 1, 0.267)
  a111101100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand267, 1) // 20

  // from a11110101
  rand268:k = randi:k(randamp, 1, 0.268)
  a111101011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand268, 1)
  rand269:k = randi:k(randamp, 1, 0.269)
  a111101010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand269, 1) // 22

  // from a11110100
  rand270:k = randi:k(randamp, 1, 0.270)
  a111101001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand270, 1)
  rand271:k = randi:k(randamp, 1, 0.271)
  a111101000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand271, 1) // 24

  a256c:a = a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

  // from a11110011
  rand272:k = randi:k(randamp, 1, 0.272)
  a111100111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand272, 1)
  rand273:k = randi:k(randamp, 1, 0.273)
  a111100110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand273, 1) // 26

  // from a11110010
  rand274:k = randi:k(randamp, 1, 0.274)
  a111100101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand274, 1)
  rand275:k = randi:k(randamp, 1, 0.275)
  a111100100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand275, 1) // 28

  // from a11110001
  rand276:k = randi:k(randamp, 1, 0.276)
  a111100011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand276, 1)
  rand2760:k = randi:k(randamp, 1, 0.2760)
  a111100010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand2760, 1) // 30

  // from a11110000
  rand277:k = randi:k(randamp, 1, 0.277)
  a111100001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand277, 1)
  rand278:k = randi:k(randamp, 1, 0.278)
  a111100000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand278, 1) // 32

  a256d:a = a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

  // from a11101111
  rand279:k = randi:k(randamp, 1, 0.279)
  a111011111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand279, 1)
  rand280:k = randi:k(randamp, 1, 0.280)
  a111011110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand280, 1) // 34

  // from a11101110
  rand281:k = randi:k(randamp, 1, 0.281)
  a111011101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand281, 1)
  rand282:k = randi:k(randamp, 1, 0.282)
  a111011100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand282, 1) // 36

  // from a11101101
  rand283:k = randi:k(randamp, 1, 0.283)
  a111011011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand283, 1)
  rand284:k = randi:k(randamp, 1, 0.284)
  a111011010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand284, 1) // 38

  // from a11101100
  rand285:k = randi:k(randamp, 1, 0.285)
  a111011001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand285, 1)
  rand286:k = randi:k(randamp, 1, 0.286)
  a111011000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand286, 1) // 40

  a256e:a = a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

  // from a11101011
  rand287:k = randi:k(randamp, 1, 0.287)
  a111010111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand287, 1)
  rand288:k = randi:k(randamp, 1, 0.288)
  a111010110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand288, 1) // 42

  // from a11101010
  rand289:k = randi:k(randamp, 1, 0.289)
  a111010101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand289, 1)
  rand290:k = randi:k(randamp, 1, 0.290)
  a111010100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand290, 1) // 44

  // from a11101001
  rand291:k = randi:k(randamp, 1, 0.291)
  a111010011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand291, 1)
  rand292:k = randi:k(randamp, 1, 0.292)
  a111010010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand292, 1) // 46

  // from a11101000
  rand293:k = randi:k(randamp, 1, 0.293)
  a111010001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand293, 1)
  rand294:k = randi:k(randamp, 1, 0.294)
  a111010000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand294, 1) // 48

  a256f:a = a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

  // from a11100111
  rand295:k = randi:k(randamp, 1, 0.295)
  a111001111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand295, 1)
  rand296:k = randi:k(randamp, 1, 0.296)
  a111001110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand296, 1) // 50

  // from a11100110
  rand297:k = randi:k(randamp, 1, 0.297)
  a111001101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand297, 1)
  rand298:k = randi:k(randamp, 1, 0.298)
  a111001100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand298, 1) // 52

  // from a11100101
  rand299:k = randi:k(randamp, 1, 0.299)
  a111001011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand299, 1)
  rand300:k = randi:k(randamp, 1, 0.300)
  a111001010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand300, 1) // 54

  // from a11100100
  rand301:k = randi:k(randamp, 1, 0.301)
  a111001001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand301, 1)
  rand302:k = randi:k(randamp, 1, 0.302)
  a111001000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand302, 1) // 56

  a256g:a = a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

  // from a11100011
  rand303:k = randi:k(randamp, 1, 0.303)
  a111000111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand303, 1)
  rand304:k = randi:k(randamp, 1, 0.305)
  a111000110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand304, 1) // 58

  // from a11100010
  rand305:k = randi:k(randamp, 1, 0.305)
  a111000101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand305, 1)
  rand306:k = randi:k(randamp, 1, 0.306)
  a111000100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand306, 1) // 60

  // from a11100001
  rand307:k = randi:k(randamp, 1, 0.307)
  a111000011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand307, 1)
  rand308:k = randi:k(randamp, 1, 0.308)
  a111000010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand308, 1) // 62

  // from a11100000
  rand309:k = randi:k(randamp, 1, 0.309)
  a111000001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand309, 1)
  rand310:k = randi:k(randamp, 1, 0.310)
  a111000000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand310, 1) // 64

  a256h:a = a111000111 + a111000110 + a111000101 + a111000100 + a111000011 + a111000010 + a111000001 + a111000000

  // from a11011111
  rand311:k = randi:k(randamp, 1, 0.311)
  a110111111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand311, 1)
  rand312:k = randi:k(randamp, 1, 0.312)
  a110111110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand312, 1) // 66

  // from a11011110
  rand313:k = randi:k(randamp, 1, 0.313)
  a110111101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand313, 1)
  rand314:k = randi:k(randamp, 1, 0.314)
  a110111100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand314, 1) // 68

  // from a11011101
  rand315:k = randi:k(randamp, 1, 0.315)
  a110111011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand315, 1)
  rand316:k = randi:k(randamp, 1, 0.316)
  a110111010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand316, 1) // 70

  // from a11011100
  rand317:k = randi:k(randamp, 1, 0.317)
  a110111001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand317, 1)
  rand318:k = randi:k(randamp, 1, 0.318)
  a110111000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand318, 1) // 72

  a256i:a = a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

  // from a11011011
  rand319:k = randi:k(randamp, 1, 0.319)
  a110110111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand319, 1)
  rand320:k = randi:k(randamp, 1, 0.320)
  a110110110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand320, 1) // 74

  // from a11011010
  rand321:k = randi:k(randamp, 1, 0.321)
  a110110101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand321, 1)
  rand322:k = randi:k(randamp, 1, 0.322)
  a110110100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand322, 1) // 76

  // from a11011001
  rand323:k = randi:k(randamp, 1, 0.323)
  a110110011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand323, 1)
  rand324:k = randi:k(randamp, 1, 0.324)
  a110110010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand324, 1) // 78

  // from a11011000
  rand325:k = randi:k(randamp, 1, 0.325)
  a110110001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand325, 1)
  rand326:k = randi:k(randamp, 1, 0.326)
  a110110000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand326, 1) // 80

  a256j:a = a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

  // from a11010111
  rand327:k = randi:k(randamp, 1, 0.327)
  a110101111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand327, 1)
  rand328:k = randi:k(randamp, 1, 0.328)
  a110101110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand328, 1) // 82

  // from a11010110
  rand329:k = randi:k(randamp, 1, 0.329)
  a110101101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand329, 1)
  rand330:k = randi:k(randamp, 1, 0.330)
  a110101100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand330, 1) // 84

  a256k:a = a110101111 + a110101110 + a110101101 + a110101100

  // from a11010101
  rand331:k = randi:k(randamp, 1, 0.331)
  a110101011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand331, 1)
  rand332:k = randi:k(randamp, 1, 0.332)
  a110101010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand332, 1) // 86

  // from a11010100
  rand333:k = randi:k(randamp, 1, 0.333)
  a110101001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand333, 1)
  rand334:k = randi:k(randamp, 1, 0.334)
  a110101000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand334, 1) // 88

  // from a11010011
  rand335:k = randi:k(randamp, 1, 0.335)
  a110100111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand335, 1)
  rand336:k = randi:k(randamp, 1, 0.336)
  a110100110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand336, 1) // 90

  // from a11010010
  rand337:k = randi:k(randamp, 1, 0.337)
  a110100101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand337, 1)
  rand338:k = randi:k(randamp, 1, 0.338)
  a110100100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand338, 1) // 92

  a256l:a = a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

  // from a11010001
  rand339:k = randi:k(randamp, 1, 0.339)
  a110100011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand339, 1)
  rand341:k = randi:k(randamp, 1, 0.341)
  a110100010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand341, 1) // 94

  // from a11010000
  rand342:k = randi:k(randamp, 1, 0.342)
  a110100001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand342, 1)
  rand343:k = randi:k(randamp, 1, 0.343)
  a110100000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand343, 1) // 96

  // from a11001111
  rand344:k = randi:k(randamp, 1, 0.344)
  a110011111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand344, 1)
  rand345:k = randi:k(randamp, 1, 0.345)
  a110011110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand345, 1) // 98

  // from a11001110
  rand346:k = randi:k(randamp, 1, 0.346)
  a110011101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand346, 1)
  rand347:k = randi:k(randamp, 1, 0.347)
  a110011100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand347, 1) // 100

  a256m:a = a110100011 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

  // from a11001101
  rand348:k = randi:k(randamp, 1, 0.348)
  a110011011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand348, 1)
  rand349:k = randi:k(randamp, 1, 0.349)
  a110011010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand349, 1) // 102

  // from a11001100
  rand350:k = randi:k(randamp, 1, 0.350)
  a110011001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand350, 1)
  rand351:k = randi:k(randamp, 1, 0.351)
  a110011000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand351, 1) // 104

  // from a11001011
  rand352:k = randi:k(randamp, 1, 0.352)
  a110010111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand352, 1)
  rand353:k = randi:k(randamp, 1, 0.353)
  a110010110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand353, 1) // 106

  // from a11001010
  rand354:k = randi:k(randamp, 1, 0.354)
  a110010101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand354, 1)
  rand355:k = randi:k(randamp, 1, 0.355)
  a110010100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand355, 1) // 108

  a256n:a = a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

  // from a11001001
  rand356:k = randi:k(randamp, 1, 0.356)
  a110010011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand356, 1)
  rand357:k = randi:k(randamp, 1, 0.357)
  a110010010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand357, 1) // 110

  // from a11001000
  rand358:k = randi:k(randamp, 1, 0.358)
  a110010001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand358, 1)
  rand359:k = randi:k(randamp, 1, 0.359)
  a110010000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand359, 1) // 112

  // from a11000111
  rand360:k = randi:k(randamp, 1, 0.360)
  a110001111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand360, 1)
  rand361:k = randi:k(randamp, 1, 0.361)
  a110001110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand361, 1) // 114

  // from a11000110
  rand362:k = randi:k(randamp, 1, 0.362)
  a110001101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand362, 1)
  rand3633:k = randi:k(randamp, 1, 0.3633)
  a110001100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand3633, 1) // 116

  a256o:a = a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

  // from a11000101
  rand363:k = randi:k(randamp, 1, 0.363)
  a110001011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand363, 1)
  rand364:k = randi:k(randamp, 1, 0.364)
  a110001010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand364, 1) // 118

  // from a11000100
  rand365:k = randi:k(randamp, 1, 0.365)
  a110001001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand365, 1)
  rand366:k = randi:k(randamp, 1, 0.366)
  a110001000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand366, 1) // 120

  // from a11000011
  rand367:k = randi:k(randamp, 1, 0.367)
  a110000111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand367, 1)
  rand368:k = randi:k(randamp, 1, 0.368)
  a110000110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand368, 1) // 122

  // from a11000010
  rand369:k = randi:k(randamp, 1, 0.369)
  a110000101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand369, 1)
  rand370:k = randi:k(randamp, 1, 0.370)
  a110000100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand370, 1) // 124

  a256p:a = a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

  // from a11000001
  rand371:k = randi:k(randamp, 1, 0.371)
  a110000011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand371, 1)
  rand372:k = randi:k(randamp, 1, 0.372)
  a110000010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand372, 1) // 126

  // from a11000000
  rand373:k = randi:k(randamp, 1, 0.373)
  a110000001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand373, 1)
  rand374:k = randi:k(randamp, 1, 0.374)
  a110000000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand374, 1) // 128

  // from a10111111
  rand375:k = randi:k(randamp, 1, 0.375)
  a101111111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand375, 1)
  rand376:k = randi:k(randamp, 1, 0.376)
  a101111110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand376, 1) // 130

  // from a10111110
  rand377:k = randi:k(randamp, 1, 0.377)
  a101111101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand377, 1)
  rand378:k = randi:k(randamp, 1, 0.378)
  a101111100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand378, 1) // 132

  a256q:a = a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

  // from a10111101
  rand379:k = randi:k(randamp, 1, 0.379)
  a101111011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand379, 1)
  rand380:k = randi:k(randamp, 1, 0.380)
  a101111010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand380, 1) // 134

  // from a10111100
  rand381:k = randi:k(randamp, 1, 0.381)
  a101111001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand381, 1)
  rand382:k = randi:k(randamp, 1, 0.382)
  a101111000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand382, 1) // 136

  // from a10111011
  rand383:k = randi:k(randamp, 1, 0.383)
  a101110111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand383, 1)
  rand384:k = randi:k(randamp, 1, 0.384)
  a101110110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand384, 1) // 138

  // from a10111010
  rand385:k = randi:k(randamp, 1, 0.385)
  a101110101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand385, 1)
  rand386:k = randi:k(randamp, 1, 0.386)
  a101110100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand386, 1) // 140

  a256r:a = a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

  // from a10111001
  rand387:k = randi:k(randamp, 1, 0.387)
  a101110011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand387, 1)
  rand388:k = randi:k(randamp, 1, 0.388)
  a101110010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand388, 1) // 142

  // from a10111000
  rand389:k = randi:k(randamp, 1, 0.389)
  a101110001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand389, 1)
  rand390:k = randi:k(randamp, 1, 0.390)
  a101110000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand390, 1) // 144

  // from a10110111
  rand391:k = randi:k(randamp, 1, 0.391)
  a101101111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand391, 1)
  rand392:k = randi:k(randamp, 1, 0.392)
  a101101110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand392, 1) // 146

  // from a10110110
  rand393:k = randi:k(randamp, 1, 0.393)
  a101101101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand393, 1)
  rand394:k = randi:k(randamp, 1, 0.394)
  a101101100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand394, 1) // 148

  a256s:a = a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

  // from a10110101
  rand395:k = randi:k(randamp, 1, 0.395)
  a101101011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand395, 1)
  rand396:k = randi:k(randamp, 1, 0.396)
  a101101010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand396, 1) // 150

  // from a10110100
  rand397:k = randi:k(randamp, 1, 0.397)
  a101101001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand397, 1)
  rand398:k = randi:k(randamp, 1, 0.398)
  a101101000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand398, 1) // 152

  // from a10110011
  rand399:k = randi:k(randamp, 1, 0.399)
  a101100111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand399, 1)
  rand400:k = randi:k(randamp, 1, 0.400)
  a101100110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand400, 1) // 154

  // from a10110010
  rand401:k = randi:k(randamp, 1, 0.401)
  a101100101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand401, 1)
  rand402:k = randi:k(randamp, 1, 0.402)
  a101100100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand402, 1) // 156

  a256t:a = a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

  // from a10110001
  rand403:k = randi:k(randamp, 1, 0.403)
  a101100011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand403, 1)
  rand404:k = randi:k(randamp, 1, 0.404)
  a101100010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand404, 1) // 158

  // from a10110000
  rand405:k = randi:k(randamp, 1, 0.405)
  a101100001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand405, 1)
  rand406:k = randi:k(randamp, 1, 0.406)
  a101100000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand406, 1) // 160

  // from a10101111
  rand407:k = randi:k(randamp, 1, 0.407)
  a101011111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand407, 1)
  rand408:k = randi:k(randamp, 1, 0.408)
  a101011110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand408, 1) // 162

  // from a10101110
  rand409:k = randi:k(randamp, 1, 0.409)
  a101011101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand409, 1)
  rand410:k = randi:k(randamp, 1, 0.410)
  a101011100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand410, 1) // 164

  a256u:a = a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

  // from a10101101
  rand411:k = randi:k(randamp, 1, 0.411)
  a101011011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand411, 1)
  rand412:k = randi:k(randamp, 1, 0.412)
  a101011010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand412, 1) // 166

  // from a10101100
  rand413:k = randi:k(randamp, 1, 0.413)
  a101011001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand413, 1)
  rand414:k = randi:k(randamp, 1, 0.414)
  a101011000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand414, 1) // 168

  // from a10101011
  rand415:k = randi:k(randamp, 1, 0.415)
  a101010111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand415, 1)
  rand416:k = randi:k(randamp, 1, 0.416)
  a101010110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand416, 1) // 170

  // from a10101010
  rand417:k = randi:k(randamp, 1, 0.417)
  a101010101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand417, 1)
  rand418:k = randi:k(randamp, 1, 0.418)
  a101010100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand418, 1) // 172

  a256v:a = a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

  // from a10101001
  rand419:k = randi:k(randamp, 1, 0.419)
  a101010011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand419, 1)
  rand420:k = randi:k(randamp, 1, 0.420)
  a101010010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand420, 1) // 174

  // from a10101000
  rand421:k = randi:k(randamp, 1, 0.421)
  a101010001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand421, 1)
  rand423:k = randi:k(randamp, 1, 0.423)
  a101010000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand423, 1) // 176

  // from a10100111
  rand424:k = randi:k(randamp, 1, 0.424)
  a101001111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand424, 1)
  rand425:k = randi:k(randamp, 1, 0.425)
  a101001110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand425, 1) // 178

  // from a10100110
  rand426:k = randi:k(randamp, 1, 0.426)
  a101001101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand426, 1)
  rand427:k = randi:k(randamp, 1, 0.427)
  a101001100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand427, 1) // 180

  a256w:a = a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

  // from a10100101
  rand428:k = randi:k(randamp, 1, 0.428)
  a101001011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand428, 1)
  rand429:k = randi:k(randamp, 1, 0.429)
  a101001010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand429, 1) // 182

  // from a10100100
  rand430:k = randi:k(randamp, 1, 0.430)
  a101001001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand430, 1)
  rand431:k = randi:k(randamp, 1, 0.431)
  a101001000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand431, 1) // 184

  // from a10100011
  rand432:k = randi:k(randamp, 1, 0.432)
  a101000111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand432, 1)
  rand433:k = randi:k(randamp, 1, 0.433)
  a101000110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand433, 1) // 186

  // from a10100010
  rand434:k = randi:k(randamp, 1, 0.434)
  a101000101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand434, 1)
  rand435:k = randi:k(randamp, 1, 0.435)
  a101000100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand435, 1) // 188

  a256x:a = a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

  // from a10100001
  rand436:k = randi:k(randamp, 1, 0.436)
  a101000011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand436, 1)
  rand437:k = randi:k(randamp, 1, 0.437)
  a101000010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand437, 1) // 190

  // from a10100000
  rand438:k = randi:k(randamp, 1, 0.438)
  a101000001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand438, 1)
  rand439:k = randi:k(randamp, 1, 0.439)
  a101000000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand439, 1) // 192

  // from a10011111
  rand440:k = randi:k(randamp, 1, 0.440)
  a100111111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand440, 1)
  rand441:k = randi:k(randamp, 1, 0.441)
  a100111110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand441, 1) // 194

  // from a10011110
  rand442:k = randi:k(randamp, 1, 0.442)
  a100111101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand442, 1)
  rand443:k = randi:k(randamp, 1, 0.443)
  a100111100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand443, 1) // 196

  a256y:a = a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

  // from a10011101
  rand444:k = randi:k(randamp, 1, 0.444)
  a100111011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand444, 1)
  rand4444:k = randi:k(randamp, 1, 0.4444)
  a100111010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand4444, 1) // 198

  // from a10011100
  rand445:k = randi:k(randamp, 1, 0.445)
  a100111001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand445, 1)
  rand446:k = randi:k(randamp, 1, 0.446)
  a100111000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand446, 1) // 200

  // from a10011011
  rand447:k = randi:k(randamp, 1, 0.447)
  a100110111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand447, 1)
  rand448:k = randi:k(randamp, 1, 0.448)
  a100110110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand448, 1) // 202

  // from a10011010
  rand449:k = randi:k(randamp, 1, 0.449)
  a100110101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand449, 1)
  rand450:k = randi:k(randamp, 1, 0.450)
  a100110100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand450, 1) // 204

  a256z:a = a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

  // from a10011001
  rand451:k = randi:k(randamp, 1, 0.451)
  a100110011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand451, 1)
  rand452:k = randi:k(randamp, 1, 0.452)
  a100110010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand452, 1) // 206

  // from a10011000
  rand453:k = randi:k(randamp, 1, 0.453)
  a100110001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand453, 1)
  rand454:k = randi:k(randamp, 1, 0.454)
  a100110000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand454, 1) // 208

  // from a10010111
  rand455:k = randi:k(randamp, 1, 0.455)
  a100101111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand455, 1)
  rand456:k = randi:k(randamp, 1, 0.456)
  a100101110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand456, 1) // 210

  // from a10010110
  rand457:k = randi:k(randamp, 1, 0.457)
  a100101101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand457, 1)
  rand458:k = randi:k(randamp, 1, 0.458)
  a100101100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand458, 1) // 212

  a256a2:a = a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

  // from a10010101
  rand459:k = randi:k(randamp, 1, 0.459)
  a100101011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand459, 1)
  rand460:k = randi:k(randamp, 1, 0.460)
  a100101010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand460, 1) // 214

  // from a10010100
  rand461:k = randi:k(randamp, 1, 0.461)
  a100101001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand461, 1)
  rand462:k = randi:k(randamp, 1, 0.462)
  a100101000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand462, 1) // 216

  // from a10010011
  rand463:k = randi:k(randamp, 1, 0.463)
  a100100111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand463, 1)
  rand464:k = randi:k(randamp, 1, 0.464)
  a100100110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand464, 1) // 218

  // from a10010010
  rand465:k = randi:k(randamp, 1, 0.465)
  a100100101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand465, 1)
  rand466:k = randi:k(randamp, 1, 0.466)
  a100100100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand466, 1) // 220

  a256b2:a = a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

  // from a10010001
  rand467:k = randi:k(randamp, 1, 0.467)
  a100100011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand467, 1)
  rand468:k = randi:k(randamp, 1, 0.468)
  a100100010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand468, 1) // 222

  // from a10010000
  rand469:k = randi:k(randamp, 1, 0.469)
  a100100001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand469, 1)
  rand470:k = randi:k(randamp, 1, 0.470)
  a100100000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand470, 1) // 224

  // from a10001111
  rand471:k = randi:k(randamp, 1, 0.471)
  a100011111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand471, 1)
  rand472:k = randi:k(randamp, 1, 0.472)
  a100011110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand472, 1) // 226

  // from a10001110
  rand473:k = randi:k(randamp, 1, 0.473)
  a100011101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand473, 1)
  rand474:k = randi:k(randamp, 1, 0.474)
  a100011100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand474, 1) // 228

  a256c2:a = a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

  // from a10001101
  rand475:k = randi:k(randamp, 1, 0.475)
  a100011011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand475, 1)
  rand476:k = randi:k(randamp, 1, 0.476)
  a100011010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand476, 1) // 230

  // from a10001100
  rand477:k = randi:k(randamp, 1, 0.477)
  a100011001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand477, 1)
  rand478:k = randi:k(randamp, 1, 0.478)
  a100011000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand478, 1) // 232

  // from a10001011
  rand479:k = randi:k(randamp, 1, 0.479)
  a100010111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand479, 1)
  rand480:k = randi:k(randamp, 1, 0.480)
  a100010110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand480, 1) // 234

  // from a10001010
  rand481:k = randi:k(randamp, 1, 0.481)
  a100010101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand481, 1)
  rand482:k = randi:k(randamp, 1, 0.482)
  a100010100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand482, 1) // 236

  a256d2:a = a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

  // from a10001001
  rand483:k = randi:k(randamp, 1, 0.483)
  a100010011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand483, 1)
  rand484:k = randi:k(randamp, 1, 0.484)
  a100010010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand484, 1) // 238

  // from a10001000
  rand485:k = randi:k(randamp, 1, 0.485)
  a100010001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand485, 1)
  rand486:k = randi:k(randamp, 1, 0.486)
  a100010000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand486, 1) // 240

  // from a10000111
  rand487:k = randi:k(randamp, 1, 0.487)
  a100001111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand487, 1)
  rand488:k = randi:k(randamp, 1, 0.488)
  a100001110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand488, 1) // 242

  // from a10000110
  rand489:k = randi:k(randamp, 1, 0.489)
  a100001101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand489, 1)
  rand490:k = randi:k(randamp, 1, 0.490)
  a100001100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand490, 1) // 244

  a256e2:a = a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

  // from a10000101
  rand491:k = randi:k(randamp, 1, 0.491)
  a100001011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand491, 1)
  rand492:k = randi:k(randamp, 1, 0.492)
  a100001010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand492, 1) // 246

  // from a10000100
  rand493:k = randi:k(randamp, 1, 0.493)
  a100001001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand493, 1)
  rand494:k = randi:k(randamp, 1, 0.494)
  a100001000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand494, 1) // 248

  // from a10000011
  rand495:k = randi:k(randamp, 1, 0.495)
  a100000111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand495, 1)
  rand496:k = randi:k(randamp, 1, 0.496)
  a100000110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand496, 1) // 250

  // from a10000010
  rand497:k = randi:k(randamp, 1, 0.497)
  a100000101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand497, 1)
  rand498:k = randi:k(randamp, 1, 0.498)
  a100000100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand498, 1) // 252

  a256f2:a = a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

  // from a10000001
  rand499:k = randi:k(randamp, 1, 0.499)
  a100000011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand499, 1)
  rand500:k = randi:k(randamp, 1, 0.500)
  a100000010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand500, 1) // 254

  // from a10000000
  rand501:k = randi:k(randamp, 1, 0.501)
  a100000001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand501, 1)
  rand502:k = randi:k(randamp, 1, 0.502)
  a100000000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand502, 1) // 256

  a256g2:a = a100000011 + a100000010 + a100000001 + a100000000

  // panning

  // panning 2

  vol2p:k = linseg:k(p138, p3 * p66, p138, p3 * p67, p139, p3 * p67, p139, 0.01, p139)

  left:a = a11 * vol2p + a10                              // down
  right:a = a10 * vol2p + a11                             // up

  // panning 4
  vol4pl:k = linseg:k(1, p3 * p68, 1, p3 * p69, 0, 1, 0)
  vol4pr:k = linseg:k(0, p3 * p68, 0, p3 * p69, 1, 1, 1)

  left4:a = a100 + a101
  right4:a = a111 + a110

  // panning 8

  left8:a = a1001 + a1000 + a1011 + a1010
  right8:a = a1111 + a1110 + a1101 + a1100

  // panning 16

  left16:a = a10011 + a10010 + a10001 + a10000 + a10111 + a10110 + a10101 + a10100
  right16:a = a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000

  // panning 32

  left32a:a = a100111 + a100101 + a100011 + a100001 + a101111 + a101101 + a101011 + a101001
  left32b:a = a100110 + a100100 + a100010 + a100000 + a101110 + a101100 + a101010 + a101000

  right32a:a = a111111 + a111101 + a111011 + a111001 + a110111 + a110101 + a110011 + a110001
  right32b:a = a111110 + a111100 + a111010 + a111000 + a110110 + a110100 + a110010 + a110000

  // panning 64

  left64a:a = a1001111 + a1001011 + a1000111 + a1000011 + a1011111 + a1011011 + a1010111 + a1010011
  left64b:a = a1001110 + a1001010 + a1000110 + a1000010 + a1011110 + a1011010 + a1010110 + a1010010

  left64c:a = a1001101 + a1001001 + a1000101 + a1000001 + a1011101 + a1011001 + a1010101 + a1010001
  left64d:a = a1001100 + a1001000 + a1000100 + a1000000 + a1011100 + a1011000 + a1010100 + a1010000

  right64e:a = a1111111 + a1111011 + a1110111 + a1110011 + a1101111 + a1101011 + a1100111 + a1100011
  right64f:a = a1111110 + a1111010 + a1110110 + a1110010 + a1101110 + a1101010 + a1100110 + a1100010

  right64g:a = a1111101 + a1111001 + a1110101 + a1110001 + a1101101 + a1101001 + a1100101 + a1100001
  right64h:a = a1111100 + a1111000 + a1110100 + a1110000 + a1101100 + a1101000 + a1100100 + a1100000

  // panning 128

  left128a:a = a10011111 + a10010111 + a10001111 + a10000111 + a10111111 + a10110111 + a10101111 + a10100111
  left128b:a = a10011110 + a10010110 + a10001110 + a10000110 + a10111110 + a10110110 + a10101110 + a10100110

  left128c:a = a10011101 + a10010101 + a10001101 + a10000101 + a10111101 + a10110101 + a10101101 + a10100101
  left128d:a = a10011100 + a10010100 + a10001100 + a10000100 + a10111100 + a10110100 + a10101100 + a10100100

  left128e:a = a10011011 + a10010011 + a10001011 + a10000011 + a10111011 + a10110011 + a10101011 + a10100011
  left128f:a = a10011010 + a10010010 + a10001010 + a10000010 + a10111010 + a10110010 + a10101010 + a10100010

  left128g:a = a10011001 + a10010001 + a10001001 + a10000001 + a10111001 + a10110001 + a10101001 + a10100001
  left128h:a = a10011000 + a10010000 + a10001000 + a10000000 + a10111000 + a10110000 + a10101000 + a10100000

  right128i:a = a11111111 + a11110111 + a11101111 + a11100111 + a11011111 + a11010111 + a11001111 + a11000111
  right128j:a = a11111110 + a11110110 + a11101110 + a11100110 + a11011110 + a11010110 + a11001110 + a11000110

  right128k:a = a11111101 + a11110101 + a11101101 + a11100101 + a11011101 + a11010101 + a11001101 + a11000101
  right128l:a = a11111100 + a11110100 + a11101100 + a11100100 + a11011100 + a11010100 + a11001100 + a11000100

  right128m:a = a11111011 + a11110011 + a11101011 + a11100011 + a11011011 + a11010011 + a11001011 + a11000011
  right128n:a = a11111010 + a11110010 + a11101010 + a11100010 + a11011010 + a11010010 + a11001010 + a11000010

  right128o:a = a11111001 + a11110001 + a11101001 + a11100001 + a11011001 + a11010001 + a11001001 + a11000001
  right128p:a = a11111000 + a11110000 + a11101000 + a11100000 + a11011000 + a11010000 + a11001000 + a11000000

  // panning 256

  left256a:a = a100111111 + a100101111 + a100011111 + a100001111 + a101111111 + a101101111 + a101011111 + a101001111
  left256b:a = a100111110 + a100101110 + a100011110 + a100001110 + a101111110 + a101101110 + a101011110 + a101001110

  left256c:a = a100111101 + a100101101 + a100011101 + a100001101 + a101111101 + a101101101 + a101011101 + a101001101
  left256d:a = a100111100 + a100101100 + a100011100 + a100001100 + a101111100 + a101101100 + a101011100 + a101001100

  left256e:a = a100111011 + a100101011 + a100011011 + a100001011 + a101111011 + a101101011 + a101011011 + a101001011
  left256f:a = a100111010 + a100101010 + a100011010 + a100001010 + a101111010 + a101101010 + a101011010 + a101001010

  left256g:a = a100111001 + a100101001 + a100011001 + a100001001 + a101111001 + a101101001 + a101011001 + a101001001
  left256h:a = a100111000 + a100101000 + a100011000 + a100001000 + a101111000 + a101101000 + a101011000 + a101001000

  left256i:a = a100110111 + a100100111 + a100010111 + a100000111 + a101110111 + a101100111 + a101010111 + a101000111
  left256j:a = a100110110 + a100100110 + a100010110 + a100000110 + a101110110 + a101100110 + a101010110 + a101000110

  left256l:a = a100110101 + a100100101 + a100010101 + a100000101 + a101110101 + a101100101 + a101010101 + a101000101
  left256m:a = a100110100 + a100100100 + a100010100 + a100000100 + a101110100 + a101100100 + a101010100 + a101000100

  left256n:a = a100110011 + a100100011 + a100010011 + a100000011 + a101110011 + a101100011 + a101010011 + a101000011
  left256o:a = a100110010 + a100100010 + a100010010 + a100000010 + a101110010 + a101100010 + a101010010 + a101000010

  left256p:a = a100110001 + a100100001 + a100010001 + a100000001 + a101110001 + a101100001 + a101010001 + a101000001
  left256q:a = a100110000 + a100100000 + a100010000 + a100000000 + a101110000 + a101100000 + a101010000 + a101000000

  right256r:a = a111111111 + a111101111 + a111011111 + a111001111 + a110111111 + a110101111 + a110011111 + a110001111
  right256s:a = a111111110 + a111101110 + a111011110 + a111001110 + a110111110 + a110101110 + a110011110 + a110001110

  right256t:a = a111111101 + a111101101 + a111011101 + a111001101 + a110111101 + a110101101 + a110011101 + a110001101
  right256u:a = a111111100 + a111101100 + a111011100 + a111001100 + a110111100 + a110101000 + a110011100 + a110001100

  right256v:a = a111111011 + a111101011 + a111011011 + a111001011 + a110111011 + a110101011 + a110011011 + a110001011
  right256w:a = a111111010 + a111101010 + a111011010 + a111001010 + a110111010 + a110101010 + a110011010 + a110001010

  right256x:a = a111111001 + a111101001 + a111011001 + a111001001 + a110111001 + a110101001 + a110011001 + a110001001
  right256y:a = a111111000 + a111101000 + a111011000 + a111001000 + a110111000 + a110101000 + a110011000 + a110001000

  right256z:a = a111110111 + a111100111 + a111010111 + a111000111 + a110110111 + a110100111 + a110010111 + a110000111
  right256za:a = a111110110 + a111100110 + a111010110 + a111000110 + a110110110 + a110100110 + a110010110 + a110000110

  right256zb:a = a111110101 + a111100101 + a111010101 + a111000101 + a110110101 + a110100101 + a110010101 + a110000101
  right256zc:a = a111110100 + a111100100 + a111010100 + a111000100 + a110110100 + a110100100 + a110010100 + a110000100

  right256zd:a = a111110011 + a111100011 + a111010011 + a111000011 + a110110011 + a110100011 + a110010011 + a110000011
  right256ze:a = a111110010 + a111100010 + a111010010 + a111000010 + a110110010 + a110100010 + a110010010 + a110000010

  right256zf:a = a111110001 + a111100001 + a111010001 + a111000001 + a110110001 + a110100001 + a110010001 + a110000001
  right256zg:a = a111110000 + a111100000 + a111010000 + a111000000 + a110110000 + a110100000 + a110010000 + a110000000

  afl:a = a1 + left + left4 + left8 + left16 + left32a + left32b + left64a + left64b + left64c + left64d
  fl128:a = left128a + left128b + left128c + left128d + left128e + left128f + left128g + left128h
  fl256a:a = left256a + left256b + left256c + left256d + left256e + left256f + left256g + left256h + left256i + left256j
  fl256b:a = left256l + left256m + left256n + left256o + left256p + left256q

  afr:a = a1 + right + right4 + right8 + right16 + right32a + right32b + right64e + right64f + right64g + right64h
  fr128:a = right128i + right128j + right128k + right128l + right128m + right128n + right128o + right128p
  fr256a:a = right256r + right256s + right256t + right256u + right256v + right256x + right256y
  fr256b:a = right256z + right256za + right256zb + right256zc + right256zd + right256ze + right256zf + right256zg

  outs ((afl + fl128 + fl256a + fl256b) / 6425)*0.06, ((afr + fr128 + fr256a + fr256b) / 6425)*0.06

endin

instr 2

  // rand envelope
  randamp:k = linseg:k(p82, p3 * p83, p84, p3 * p85, p86, p3 * 87, p88)

  // original line
  vol:k = linseg:k(0, 0.01, 0, p3 * p14, p15, p3 * p16, p15, p3 * p17, 0, 0.01, 0)
  rand1:k = randi:k(randamp, 1, 0.001)
  a1:a = oscil:a(vol, p5 + rand1, 1)
  // first 2 branches
  vol2:k = linseg:k(0, 0.01, 0, p3 * p18, p19, p3 * p20, p21, p3 * p22, p21, p3 * p23, 0, 0.01, 0)
  freq2:k = linseg:k(1, p3 * p66, 1, p3 * p67, p6, p3 * p67, p6, 0.01, p6)
  // UP
  rand2:k = randi:k(randamp, 1, 0.002)
  a11:a = oscil:a(vol2, p5 + freq2 + rand2, 1)
  // down
  rand3:k = randi:k(randamp, 1, 0.003)
  a10:a = oscil:a(vol2, p5 - freq2 + rand3, 1)

  // second 4 branches
  vol4:k = linseg:k(0, 0.01, 0, p3 * p24, p25, p3 * p26, p27, p3 * p28, p27, p3 * p29, 0, 0.01, 0)
  freq4:k = linseg:k(0, p3 * p68, 0, p3 * p69, p7, 1, p7)

  // from a11
  rand4:k = randi:k(randamp, 1, 0.004)
  a111:a = oscil:a(vol4, p5 + freq2 + freq4, 1)
  rand5:k = randi:k(randamp, 1, 0.005)
  a110:a = oscil:a(vol4, p5 + freq2 - freq4, 1)

  // from a10
  rand6:k = randi:k(randamp, 1, 0.006)
  a101:a = oscil:a(vol4, p5 - freq2 + freq4, 1)
  rand7:k = randi:k(randamp, 1, 0.007)
  a100:a = oscil:a(vol4, p5 - freq2 - freq4, 1)

  // third 8 branches
  vol8:k = linseg:k(0, 0.01, 0, p3 * p30, p31, p3 * p32, p33, p3 * p34, p33, p3 * p35, 0, 0.01, 0)
  freq8:k = linseg:k(0, p3 * p70, 0, p3 * p71, p8, 1, p8)

  // from a111
  rand8:k = randi:k(randamp, 1, 0.007)
  a1111:a = oscil:a(vol8, p5 + freq2 + freq4 + freq8 + rand8, 1)
  rand9:k = randi:k(randamp, 1, 0.008)
  a1110:a = oscil:a(vol8, p5 + freq2 + freq4 - freq8 + rand9, 1)
  // from a110
  rand10:k = randi:k(randamp, 1, 0.009)
  a1101:a = oscil:a(vol8, p5 + freq2 - freq4 + freq8 + rand10, 1)
  rand11:k = randi:k(randamp, 1, 0.010)
  a1100:a = oscil:a(vol8, p5 + freq2 - freq4 - freq8 + rand11, 1)
  // from a101
  rand12:k = randi:k(randamp, 1, 0.011)
  a1011:a = oscil:a(vol8, p5 - freq2 + freq4 + freq8 + rand12, 1)
  rand13:k = randi:k(randamp, 1, 0.012)
  a1010:a = oscil:a(vol8, p5 - freq2 + freq4 - freq8 + rand13, 1)
  // from a100
  rand14:k = randi:k(randamp, 1, 0.013)
  a1001:a = oscil:a(vol8, p5 - freq2 - freq4 + freq8 + rand14, 1)
  rand15:k = randi:k(randamp, 1, 0.014)
  a1000:a = oscil:a(vol8, p5 - freq2 - freq4 - freq8 + rand15, 1)

  // fourth 16 branches
  vol16:k = linseg:k(0, 0.1, 0, p3 * p36, p37, p3 * p38, p39, p3 * p40, p39, p3 * p41, 0, 0.01, 0)
  freq16:k = linseg:k(0, p3 * p72, 0, p3 * p73, p9, 1, p9)
  // from a1111
  rand16:k = randi:k(randamp, 1, 0.016)
  a11111:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 + freq16 + rand16, 1)
  rand17:k = randi:k(randamp, 1, 0.017)
  a11110:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 - freq16 + rand17, 1)

  // from a1110
  rand18:k = randi:k(randamp, 1, 0.018)
  a11101:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 + freq16 + rand18, 1)
  rand19:k = randi:k(randamp, 1, 0.019)
  a11100:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 - freq16 + rand19, 1)

  // from a1101
  rand20:k = randi:k(randamp, 1, 0.020)
  a11011:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 + freq16 + rand20, 1)
  rand21:k = randi:k(randamp, 1, 0.021)
  a11010:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 - freq16 + rand20, 1)

  // from a1100
  rand22:k = randi:k(randamp, 1, 0.022)
  a11001:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 + freq16 + rand22, 1)
  rand23:k = randi:k(randamp, 1, 0.023)
  a11000:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 - freq16 + rand23, 1)

  // from a1011
  rand24:k = randi:k(randamp, 1, 0.024)
  a10111:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 + freq16 + rand24, 1)
  rand25:k = randi:k(randamp, 1, 0.025)
  a10110:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 - freq16 + rand25, 1)
  // from a1010
  rand26:k = randi:k(randamp, 1, 0.026)
  a10101:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 + freq16 + rand26, 1)
  rand27:k = randi:k(randamp, 1, 0.027)
  a10100:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 - freq16 + rand27, 1)

  // from a1001
  rand28:k = randi:k(randamp, 1, 0.028)
  a10011:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 + freq16 + rand28, 1) // 13
  rand29:k = randi:k(randamp, 1, 0.029)
  a10010:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 - freq16 + rand29, 1)
  // from a1000
  rand30:k = randi:k(randamp, 1, 0.030)
  a10001:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 + freq16 + rand30, 1)
  rand31:k = randi:k(randamp, 1, 0.031)
  a10000:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 - freq16 + rand31, 1)

  // fifth 32 branches
  vol32:k = linseg:k(0, 0.01, 0, p3 * p42, p43, p3 * p44, p45, p3 * p46, p45, p3 * p47, 0, 0.01, 0)
  freq32:k = linseg:k(0, p3 * p74, 0, p3 * p75, p10, 1, p10)

  // from a11111
  rand32:k = randi:k(randamp, 1, 0.032)
  a111111:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + rand32, 1)
  rand33:k = randi:k(randamp, 1, 0.033)
  a111110:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + rand33, 1)

  // from a11110
  rand34:k = randi:k(randamp, 1, 0.034)
  a111101:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + rand34, 1)
  rand35:k = randi:k(randamp, 1, 0.035)
  a111100:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + rand35, 1)

  // from a11101
  rand36:k = randi:k(randamp, 1, 0.036)
  a111011:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + rand36, 1) // 5
  rand37:k = randi:k(randamp, 1, 0.037)
  a111010:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + rand37, 1)

  // from a11100
  rand38:k = randi:k(randamp, 1, 0.038)
  a111001:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + rand38, 1)
  rand39:k = randi:k(randamp, 1, 0.039)
  a111000:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + rand39, 1)

  a32a:a = a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

  // from a11011
  rand40:k = randi:k(randamp, 1, 0.040)
  a110111:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + rand40, 1) // 9
  rand41:k = randi:k(randamp, 1, 0.041)
  a110110:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + rand41, 1)

  // from a11010
  rand42:k = randi:k(randamp, 1, 0.042)
  a110101:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + rand42, 1)
  rand43:k = randi:k(randamp, 1, 0.043)
  a110100:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + rand43, 1)

  // from a11001
  rand44:k = randi:k(randamp, 1, 0.044)
  a110011:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + rand44, 1) // 13
  rand45:k = randi:k(randamp, 1, 0.045)
  a110010:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + rand45, 1)

  // from a11000
  rand46:k = randi:k(randamp, 1, 0.046)
  a110001:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + rand46, 1) // 15
  rand47:k = randi:k(randamp, 1, 0.047)
  a110000:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + rand47, 1)

  a32b:a = a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

  // from a10111
  rand48:k = randi:k(randamp, 1, 0.048)
  a101111:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + rand48, 1)
  rand49:k = randi:k(randamp, 1, 0.049)
  a101110:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + rand49, 1)

  // from a10110
  rand49 = randi:k(randamp, 1, 0.049)
  a101101:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + rand49, 1) // 19
  rand50:k = randi:k(randamp, 1, 0.050)
  a101100:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + rand50, 1)

  // from a10101
  rand50 = randi:k(randamp, 1, 0.050)
  a101011:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + rand50, 1) // 21
  rand51:k = randi:k(randamp, 1, 0.051)
  a101010:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + rand51, 1)

  // from a10100
  rand52:k = randi:k(randamp, 1, 0.052)
  a101001:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + rand52, 1) // 23
  rand53:k = randi:k(randamp, 1, 0.053)
  a101000:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + rand53, 1)

  a32c:a = a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

  // from a10011
  rand54:k = randi:k(randamp, 1, 0.054)
  a100111:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + rand54, 1)
  rand55:k = randi:k(randamp, 1, 0.055)
  a100110:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + rand55, 1)

  // from a10010
  rand56:k = randi:k(randamp, 1, 0.056)
  a100101:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + rand56, 1) // 27
  rand57:k = randi:k(randamp, 1, 0.057)
  a100100:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + rand57, 1)

  // from a10001
  rand58:k = randi:k(randamp, 1, 0.058)
  a100011:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + rand58, 1)
  rand59:k = randi:k(randamp, 1, 0.059)
  a100010:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + rand59, 1)

  // from a10000
  rand60:k = randi:k(randamp, 1, 0.060)
  a100001:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + rand60, 1)
  rand61:k = randi:k(randamp, 1, 0.061)
  a100000:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + rand61, 1)

  a32d:a = a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

  // sixth 64 branches
  vol64:k = linseg:k(0, 0.01, 0, p3 * p48, p49, p3 * p50, p51, p3 * p52, p51, p3 * p53, 0, 0.01, 0)
  freq64:k = linseg:k(0, p3 * p76, 0, p3 * p77, p11, 1, p11)

  // from a111111
  rand62:k = randi:k(randamp, 1, 0.062)
  a1111111:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand62, 1)
  rand63:k = randi:k(randamp, 1, 0.063)
  a1111110:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand63, 1) // 2

  // from a111110
  rand64:k = randi:k(randamp, 1, 0.064)
  a1111101:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand64, 1)
  rand65:k = randi:k(randamp, 1, 0.065)
  a1111100:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand65, 1) // 4

  // from a111101
  rand66:k = randi:k(randamp, 1, 0.066)
  a1111011:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand66, 1)
  rand67:k = randi:k(randamp, 1, 0.067)
  a1111010:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand67, 1) // 6

  // from a111100
  rand68:k = randi:k(randamp, 1, 0.068)
  a1111001:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand68, 1)
  rand69:k = randi:k(randamp, 1, 0.069)
  a1111000:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand69, 1) // 8

  a64a:a = a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

  // from a111011
  rand70:k = randi:k(randamp, 1, 0.070)
  a1110111:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand70, 1)
  rand71:k = randi:k(randamp, 1, 0.071)
  a1110110:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand71, 1)

  // from a111010
  rand72:k = randi:k(randamp, 1, 0.072)
  a1110101:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand72, 1) // 12
  rand73:k = randi:k(randamp, 1, 0.073)
  a1110100:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand73, 1)

  // from a111001
  rand74:k = randi:k(randamp, 1, 0.074)
  a1110011:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand74, 1)
  rand75:k = randi:k(randamp, 1, 0.075)
  a1110010:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand75, 1)

  // from a111000
  rand76:k = randi:k(randamp, 1, 0.076)
  a1110001:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand76, 1) // 16
  rand77:k = randi:k(randamp, 1, 0.077)
  a1110000:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand77, 1)

  a64b:a = a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

  // from a110111
  rand78:k = randi:k(randamp, 1, 0.078)
  a1101111:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand78, 1)
  rand79:k = randi:k(randamp, 1, 0.079)
  a1101110:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand79, 1)

  // from a110110
  rand80:k = randi:k(randamp, 1, 0.080)
  a1101101:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand80, 1) // 20
  rand81:k = randi:k(randamp, 1, 0.081)
  a1101100:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand81, 1)

  // from a110101
  rand82:k = randi:k(randamp, 1, 0.082)
  a1101011:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand82, 1)
  rand83:k = randi:k(randamp, 1, 0.083)
  a1101010:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand83, 1)

  // from a110100
  rand84:k = randi:k(randamp, 1, 0.084)
  a1101001:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand84, 1) // 24
  rand85:k = randi:k(randamp, 1, 0.085)
  a1101000:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand85, 1)

  a64c:a = a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

  // from a110011
  rand86:k = randi:k(randamp, 1, 0.086)
  a1100111:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand86, 1)
  rand87:k = randi:k(randamp, 1, 0.087)
  a1100110:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand87, 1) // 26

  // from a110010
  rand88:k = randi:k(randamp, 1, 0.088)
  a1100101:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand88, 1)
  rand89:k = randi:k(randamp, 1, 0.089)
  a1100100:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand89, 1) // 28

  // from a110001
  rand90:k = randi:k(randamp, 1, 0.090)
  a1100011:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand90, 1)
  rand91:k = randi:k(randamp, 1, 0.091)
  a1100010:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand91, 1) // 30

  // from a110000
  rand92:k = randi:k(randamp, 1, 0.092)
  a1100001:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand92, 1)
  rand93:k = randi:k(randamp, 1, 0.093)
  a1100000:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand93, 1) // 32

  a64d:a = a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

  // from a101111
  rand94:k = randi:k(randamp, 1, 0.094)
  a1011111:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand94, 1)
  rand95:k = randi:k(randamp, 1, 0.095)
  a1011110:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand95, 1)

  // from a101110
  rand96:k = randi:k(randamp, 1, 0.096)
  a1011101:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand96, 1)
  rand97:k = randi:k(randamp, 1, 0.097)
  a1011100:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand97, 1) // 36

  // from a101101
  rand98:k = randi:k(randamp, 1, 0.098)
  a1011011:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand98, 1)
  rand99:k = randi:k(randamp, 1, 0.099)
  a1011010:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand99, 1)

  // from a101100
  rand100:k = randi:k(randamp, 1, 0.100)
  a1011001:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand100, 1)
  rand101:k = randi:k(randamp, 1, 0.101)
  a1011000:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand101, 1) // 40

  a64e:a = a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

  // from a101011
  rand102:k = randi:k(randamp, 1, 0.103)
  a1010111:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand102, 1)
  rand103:k = randi:k(randamp, 1, 0.103)
  a1010110:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand103, 1)

  // from a101010
  rand104:k = randi:k(randamp, 1, 0.104)
  a1010101:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand104, 1)
  rand105:k = randi:k(randamp, 1, 0.105)
  a1010100:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand105, 1) // 44

  // from a101001
  rand106:k = randi:k(randamp, 1, 0.106)
  a1010011:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand106, 1)
  rand107:k = randi:k(randamp, 1, 0.107)
  a1010010:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand107, 1)

  // from a101000
  rand108:k = randi:k(randamp, 1, 0.108)
  a1010001:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand108, 1)
  rand109:k = randi:k(randamp, 1, 0.109)
  a1010000:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand109, 1) // 48

  a64f:a = a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

  // from a100111
  rand110:k = randi:k(randamp, 1, 0.110)
  a1001111:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand110, 1)
  rand111:k = randi:k(randamp, 1, 0.111)
  a1001110:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand111, 1)

  // from a100110
  rand111 = randi:k(randamp, 1, 0.111)
  a1001101:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand111, 1)
  rand112:k = randi:k(randamp, 1, 0.112)
  a1001100:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand112, 1) // 52

  // from a100101
  rand113:k = randi:k(randamp, 1, 0.113)
  a1001011:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand113, 1)
  rand114:k = randi:k(randamp, 1, 0.114)
  a1001010:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand114, 1)

  // from a100100
  rand115:k = randi:k(randamp, 1, 0.115)
  a1001001:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand115, 1)
  rand116:k = randi:k(randamp, 1, 0.116)
  a1001000:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand115, 1) // 56

  a64g:a = a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

  // from a100011
  rand117:k = randi:k(randamp, 1, 0.117)
  a1000111:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand117, 1)
  rand118:k = randi:k(randamp, 1, 0.118)
  a1000110:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand118, 1)

  // from a100010
  rand119:k = randi:k(randamp, 1, 0.119)
  a1000101:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand119, 1)
  rand120:k = randi:k(randamp, 1, 0.120)
  a1000100:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand120, 1) // 60

  // from a100001
  rand1200:k = randi:k(randamp, 1, 0.120)
  a1000011:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand1200, 1)
  rand121:k = randi:k(randamp, 1, 0.121)
  a1000010:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand121, 1)

  // from a100000
  rand122:k = randi:k(randamp, 1, 0.122)
  a1000001:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand122, 1)
  rand123:k = randi:k(randamp, 1, 0.123)
  a1000000:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand123, 1) // 64

  a64h:a = a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

  // seventh 128 branches

  vol128:k = linseg:k(0, 0.01, 0, p3 * p54, p55, p3 * p56, p57, p3 * p58, p57, p3 * p59, 0, 0.01, 0)
  freq128:k = linseg:k(0, p3 * p78, 0, p3 * p79, p12, 1, p12)

  // from a1111111
  rand124:k = randi:k(randamp, 1, 0.124)
  a11111111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand124, 1)
  rand125:k = randi:k(randamp, 1, 0.125)
  a11111110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand125, 1) // 2

  // from a1111110
  rand126:k = randi:k(randamp, 1, 0.126)
  a11111101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand126, 1)
  rand127:k = randi:k(randamp, 1, 0.127)
  a11111100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand127, 1) // 4

  // from a1111101
  rand128:k = randi:k(randamp, 1, 0.128)
  a11111011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand128, 1)
  rand129:k = randi:k(randamp, 1, 0.129)
  a11111010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand129, 1) // 6

  // from a1111100
  rand130:k = randi:k(randamp, 1, 0.130)
  a11111001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand130, 1)
  rand131:k = randi:k(randamp, 1, 0.131)
  a11111000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand131, 1) // 8

  a128a:a = a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

  // from a1111011
  rand132:k = randi:k(randamp, 1, 0.132)
  a11110111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand132, 1)
  rand133:k = randi:k(randamp, 1, 0.133)
  a11110110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand133, 1) // 10

  // from a1111010
  rand134:k = randi:k(randamp, 1, 0.134)
  a11110101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand134, 1)
  rand135:k = randi:k(randamp, 1, 0.135)
  a11110100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand135, 1) // 12

  // from a1111001
  rand136:k = randi:k(randamp, 1, 0.136)
  a11110011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand136, 1)
  rand137:k = randi:k(randamp, 1, 0.137)
  a11110010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand137, 1) // 14

  // from a1111000
  rand138:k = randi:k(randamp, 1, 0.138)
  a11110001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand138, 1)
  rand139:k = randi:k(randamp, 1, 0.139)
  a11110000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand139, 1) // 16

  a128b:a = a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

  // from a1110111
  rand140:k = randi:k(randamp, 1, 0.140)
  a11101111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand140, 1)
  rand141:k = randi:k(randamp, 1, 0.141)
  a11101110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand141, 1) // 18

  // from a1110110
  rand142:k = randi:k(randamp, 1, 0.142)
  a11101101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand142, 1)
  rand143:k = randi:k(randamp, 1, 0.143)
  a11101100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand143, 1) // 20

  // from a1110101
  rand144:k = randi:k(randamp, 1, 0.144)
  a11101011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand144, 1)
  rand145:k = randi:k(randamp, 1, 0.145)
  a11101010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand145, 1) // 22

  // from a1110100
  rand146:k = randi:k(randamp, 1, 0.146)
  a11101001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand146, 1)
  rand147:k = randi:k(randamp, 1, 0.147)
  a11101000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand147, 1) // 24

  a128c:a = a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

  // from a1110011
  rand148:k = randi:k(randamp, 1, 0.148)
  a11100111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand148, 1)
  rand149:k = randi:k(randamp, 1, 0.149)
  a11100110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand149, 1) // 26

  // from a1110010
  rand150:k = randi:k(randamp, 1, 0.150)
  a11100101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand150, 1)
  rand151:k = randi:k(randamp, 1, 0.151)
  a11100100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand151, 1) // 28

  // from a1110001
  rand152:k = randi:k(randamp, 1, 0.152)
  a11100011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand152, 1)
  rand153:k = randi:k(randamp, 1, 0.153)
  a11100010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand153, 1) // 30

  // from a1110000
  rand154:k = randi:k(randamp, 1, 0.154)
  a11100001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand154, 1)
  rand155:k = randi:k(randamp, 1, 0.155)
  a11100000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand155, 1) // 32

  a128d:a = a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

  // from a1101111
  rand156:k = randi:k(randamp, 1, 0.156)
  a11011111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand156, 1)
  rand157:k = randi:k(randamp, 1, 0.157)
  a11011110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand157, 1) // 34

  // from a1101110
  rand158:k = randi:k(randamp, 1, 0.158)
  a11011101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand158, 1)
  rand159:k = randi:k(randamp, 1, 0.159)
  a11011100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand159, 1) // 36

  // from a1101101
  rand160:k = randi:k(randamp, 1, 0.160)
  a11011011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 + freq128 + rand160, 1)
  rand161:k = randi:k(randamp, 1, 0.161)
  a11011010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 - freq128 + rand161, 1) // 38

  // from a1101100
  rand162:k = randi:k(randamp, 1, 0.162)
  a11011001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand162, 1)
  rand163:k = randi:k(randamp, 1, 0.163)
  a11011000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand163, 1) // 40

  a128e:a = a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

  // from a1101011
  rand164:k = randi:k(randamp, 1, 0.164)
  a11010111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand164, 1)
  rand165:k = randi:k(randamp, 1, 0.165)
  a11010110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand165, 1) // 42

  // from a1101010
  rand166:k = randi:k(randamp, 1, 0.166)
  a11010101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand166, 1)
  rand167:k = randi:k(randamp, 1, 0.167)
  a11010100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand167, 1) // 44

  // from a1101001
  rand168:k = randi:k(randamp, 1, 0.168)
  a11010011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand168, 1)
  rand169:k = randi:k(randamp, 1, 0.169)
  a11010010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand169, 1) // 46

  // from a1101000
  rand170:k = randi:k(randamp, 1, 0.170)
  a11010001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand170, 1)
  rand171:k = randi:k(randamp, 1, 0.171)
  a11010000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand171, 1) // 48

  a128f:a = a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

  // from a1100111
  rand172:k = randi:k(randamp, 1, 0.172)
  a11001111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand172, 1)
  rand173:k = randi:k(randamp, 1, 0.173)
  a11001110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand173, 1) // 50

  // from a1100110
  rand174:k = randi:k(randamp, 1, 0.174)
  a11001101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand174, 1)
  rand175:k = randi:k(randamp, 1, 0.175)
  a11001100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand175, 1) // 52

  // from a1100101
  rand176:k = randi:k(randamp, 1, 0.176)
  a11001011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand176, 1)
  rand177:k = randi:k(randamp, 1, 0.177)
  a11001010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand177, 1) // 54

  // from a1100100
  rand178:k = randi:k(randamp, 1, 0.178)
  a11001001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand178, 1)
  rand179:k = randi:k(randamp, 1, 0.179)
  a11001000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand179, 1) // 56

  a128g:a = a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

  // from a1100011
  rand180:k = randi:k(randamp, 1, 0.180)
  a11000111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand180, 1)
  rand181:k = randi:k(randamp, 1, 0.181)
  a11000110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand181, 1) // 58

  // from a1100010
  rand182:k = randi:k(randamp, 1, 0.182)
  a11000101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand182, 1)
  rand183:k = randi:k(randamp, 1, 0.183)
  a11000100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand183, 1) // 60

  // from a1100001
  rand184:k = randi:k(randamp, 1, 0.184)
  a11000011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand184, 1)
  rand185:k = randi:k(randamp, 1, 0.185)
  a11000010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand185, 1) // 62

  // from a1100000
  rand186:k = randi:k(randamp, 1, 0.186)
  a11000001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand186, 1)
  rand187:k = randi:k(randamp, 1, 0.187)
  a11000000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand187, 1) // 64

  a128h:a = a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

  // from a1011111
  rand188:k = randi:k(randamp, 1, 0.188)
  a10111111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand188, 1)
  rand189:k = randi:k(randamp, 1, 0.189)
  a10111110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand189, 1) // 66

  // from a1011110
  rand190:k = randi:k(randamp, 1, 0.190)
  a10111101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand190, 1)
  rand191:k = randi:k(randamp, 1, 0.191)
  a10111100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand191, 1) // 68

  // from a1011101
  rand192:k = randi:k(randamp, 1, 0.192)
  a10111011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand192, 1)
  rand193:k = randi:k(randamp, 1, 0.193)
  a10111010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand193, 1) // 70

  // from a1011100
  rand194:k = randi:k(randamp, 1, 0.194)
  a10111001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand194, 1)
  rand195:k = randi:k(randamp, 1, 0.195)
  a10111000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand195, 1) // 72

  a128i:a = a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

  // from a1011011
  rand196:k = randi:k(randamp, 1, 0.196)
  a10110111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand196, 1)
  rand197:k = randi:k(randamp, 1, 0.197)
  a10110110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand197, 1) // 74

  // from a1011010
  rand198:k = randi:k(randamp, 1, 0.198)
  a10110101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand198, 1)
  rand199:k = randi:k(randamp, 1, 0.199)
  a10110100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand199, 1) // 76

  // from a1011001
  rand200:k = randi:k(randamp, 1, 0.200)
  a10110011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand200, 1)
  rand201:k = randi:k(randamp, 1, 0.201)
  a10110010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand201, 1) // 78

  // from a1011000
  rand202:k = randi:k(randamp, 1, 0.202)
  a10110001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand202, 1)
  rand203:k = randi:k(randamp, 1, 0.203)
  a10110000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand203, 1) // 80

  a128j:a = a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

  // from a1010111
  rand204:k = randi:k(randamp, 1, 0.204)
  a10101111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand204, 1)
  rand205:k = randi:k(randamp, 1, 0.205)
  a10101110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand205, 1) // 82

  // from a1010110
  rand206:k = randi:k(randamp, 1, 0.206)
  a10101101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand206, 1)
  rand207:k = randi:k(randamp, 1, 0.207)
  a10101100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand207, 1) // 84

  // from a1010101
  rand207 = randi:k(randamp, 1, 0.207)
  a10101011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand207, 1)
  rand208:k = randi:k(randamp, 1, 0.208)
  a10101010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand208, 1) // 86

  // from a1010100
  rand209:k = randi:k(randamp, 1, 0.209)
  a10101001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand209, 1)
  rand210:k = randi:k(randamp, 1, 0.210)
  a10101000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand210, 1) // 88

  a128k:a = a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

  // from a1010011
  rand211:k = randi:k(randamp, 1, 0.211)
  a10100111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand211, 1)
  rand212:k = randi:k(randamp, 1, 0.212)
  a10100110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand212, 1) // 90

  // from a1010010
  rand213:k = randi:k(randamp, 1, 0.213)
  a10100101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand213, 1)
  rand214:k = randi:k(randamp, 1, 0.214)
  a10100100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand214, 1) // 92

  // from a1010001
  rand215:k = randi:k(randamp, 1, 0.215)
  a10100011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand215, 1)
  rand216:k = randi:k(randamp, 1, 0.216)
  a10100010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand216, 1) // 94

  // from a1010000
  rand217:k = randi:k(randamp, 1, 0.217)
  a10100001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand217, 1)
  rand218:k = randi:k(randamp, 1, 0.218)
  a10100000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand218, 1) // 96

  a128l:a = a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

  // from a1001111
  rand219:k = randi:k(randamp, 1, 0.219)
  a10011111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand219, 1)
  rand220:k = randi:k(randamp, 1, 0.221)
  a10011110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand220, 1) // 98

  // from a1001110
  rand221:k = randi:k(randamp, 1, 0.221)
  a10011101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand221, 1)
  rand222:k = randi:k(randamp, 1, 0.222)
  a10011100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand222, 1) // 100

  // from a1001101
  rand223:k = randi:k(randamp, 1, 0.223)
  a10011011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand223, 1)
  rand224:k = randi:k(randamp, 1, 0.224)
  a10011010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand224, 1) // 102

  // from a1001100
  rand224 = randi:k(randamp, 1, 0.224)
  a10011001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand224, 1)
  rand225:k = randi:k(randamp, 1, 0.225)
  a10011000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand225, 1) // 104

  a128m:a = a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

  // from a1001011
  rand226:k = randi:k(randamp, 1, 0.226)
  a10010111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand226, 1)
  rand227:k = randi:k(randamp, 1, 0.227)
  a10010110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand227, 1) // 106

  // from a1001010
  rand228:k = randi:k(randamp, 1, 0.228)
  a10010101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand228, 1)
  rand229:k = randi:k(randamp, 1, 0.229)
  a10010100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand229, 1) // 108

  // from a1001001
  rand230:k = randi:k(randamp, 1, 0.230)
  a10010011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand230, 1)
  rand231:k = randi:k(randamp, 1, 0.231)
  a10010010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand231, 1) // 110

  // from a1001000
  rand232:k = randi:k(randamp, 1, 0.232)
  a10010001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand232, 1)
  rand233:k = randi:k(randamp, 1, 0.233)
  a10010000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand233, 1) // 112

  a128n:a = a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

  // from a1000111
  rand234:k = randi:k(randamp, 1, 0.234)
  a10001111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand234, 1)
  rand235:k = randi:k(randamp, 1, 0.235)
  a10001110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand235, 1) // 114

  // from a1000110
  rand236:k = randi:k(randamp, 1, 0.236)
  a10001101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand236, 1)
  rand237:k = randi:k(randamp, 1, 0.237)
  a10001100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand237, 1) // 116

  // from a1000101
  rand238:k = randi:k(randamp, 1, 0.238)
  a10001011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand238, 1)
  rand239:k = randi:k(randamp, 1, 0.239)
  a10001010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand239, 1) // 118

  // from a1000100
  rand240:k = randi:k(randamp, 1, 0.240)
  a10001001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand240, 1)
  rand241:k = randi:k(randamp, 1, 0.241)
  a10001000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand241, 1) // 120

  a128o:a = a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

  // from a1000011
  rand242:k = randi:k(randamp, 1, 0.242)
  a10000111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand242, 1)
  rand243:k = randi:k(randamp, 1, 0.243)
  a10000110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand243, 1) // 122

  // from a1000010
  rand244:k = randi:k(randamp, 1, 0.244)
  a10000101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand244, 1)
  rand245:k = randi:k(randamp, 1, 0.245)
  a10000100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand245, 1) // 124

  // from a1000001
  rand246:k = randi:k(randamp, 1, 0.246)
  a10000011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand246, 1)
  rand247:k = randi:k(randamp, 1, 0.247)
  a10000010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand247, 1) // 126

  // from a1000000
  rand247 = randi:k(randamp, 1, 0.247)
  a10000001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand247, 1)
  rand248:k = randi:k(randamp, 1, 0.248)
  a10000000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand248, 1) // 128

  a128p:a = a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000

  // eight 256 branches

  vol256:k = linseg:k(0, 0.01, 0, p3 * p60, p61, p3 * p62, p63, p3 * p64, p63, p3 * p65, 0, 0.01, 0)
  freq256:k = linseg:k(0, p3 * p80, 0, p3 * p81, p13, 1, p13)

  // from a11111111
  rand249:k = randi:k(randamp, 1, 0.249)
  a111111111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand249, 1)
  rand2490:k = randi:k(randamp, 1, 0.2491)
  a111111110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand2490, 1) // 2

  // from a11111110
  rand250:k = randi:k(randamp, 1, 0.250)
  a111111101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand250, 1)
  rand251:k = randi:k(randamp, 1, 0.251)
  a111111100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand251, 1) // 4

  // from a11111101
  rand252:k = randi:k(randamp, 1, 0.252)
  a111111011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand252, 1)
  rand253:k = randi:k(randamp, 1, 0.253)
  a111111010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand253, 1) // 6

  // from a11111100
  rand254:k = randi:k(randamp, 1, 0.254)
  a111111001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand254, 1)
  rand255:k = randi:k(randamp, 1, 0.255)
  a111111000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand255, 1) // 8

  a256a:a = a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

  // from a11111011
  rand256:k = randi:k(randamp, 1, 0.256)
  a111110111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand256, 1)
  rand257:k = randi:k(randamp, 1, 0.257)
  a111110110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand257, 1) // 10

  // from a11111010
  rand258:k = randi:k(randamp, 1, 0.258)
  a111110101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand258, 1)
  rand259:k = randi:k(randamp, 1, 0.259)
  a111110100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand259, 1) // 12

  // from a11111001
  rand260:k = randi:k(randamp, 1, 0.260)
  a111110011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand260, 1)
  rand261:k = randi:k(randamp, 1, 0.261)
  a111110010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand261, 1) // 14

  // from a11111000
  rand262:k = randi:k(randamp, 1, 0.262)
  a111110001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand262, 1)
  rand263:k = randi:k(randamp, 1, 0.263)
  a111110000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand263, 1) // 16

  a256b:a = a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

  // from a11110111
  rand264:k = randi:k(randamp, 1, 0.264)
  a111101111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand264, 1)
  rand265:k = randi:k(randamp, 1, 0.265)
  a111101110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand265, 1) // 18

  // from a11110110
  rand266:k = randi:k(randamp, 1, 0.266)
  a111101101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand266, 1)
  rand267:k = randi:k(randamp, 1, 0.267)
  a111101100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand267, 1) // 20

  // from a11110101
  rand268:k = randi:k(randamp, 1, 0.268)
  a111101011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand268, 1)
  rand269:k = randi:k(randamp, 1, 0.269)
  a111101010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand269, 1) // 22

  // from a11110100
  rand270:k = randi:k(randamp, 1, 0.270)
  a111101001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand270, 1)
  rand271:k = randi:k(randamp, 1, 0.271)
  a111101000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand271, 1) // 24

  a256c:a = a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

  // from a11110011
  rand272:k = randi:k(randamp, 1, 0.272)
  a111100111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand272, 1)
  rand273:k = randi:k(randamp, 1, 0.273)
  a111100110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand273, 1) // 26

  // from a11110010
  rand274:k = randi:k(randamp, 1, 0.274)
  a111100101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand274, 1)
  rand275:k = randi:k(randamp, 1, 0.275)
  a111100100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand275, 1) // 28

  // from a11110001
  rand276:k = randi:k(randamp, 1, 0.276)
  a111100011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand276, 1)
  rand2760:k = randi:k(randamp, 1, 0.2760)
  a111100010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand2760, 1) // 30

  // from a11110000
  rand277:k = randi:k(randamp, 1, 0.277)
  a111100001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand277, 1)
  rand278:k = randi:k(randamp, 1, 0.278)
  a111100000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand278, 1) // 32

  a256d:a = a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

  // from a11101111
  rand279:k = randi:k(randamp, 1, 0.279)
  a111011111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand279, 1)
  rand280:k = randi:k(randamp, 1, 0.280)
  a111011110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand280, 1) // 34

  // from a11101110
  rand281:k = randi:k(randamp, 1, 0.281)
  a111011101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand281, 1)
  rand282:k = randi:k(randamp, 1, 0.282)
  a111011100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand282, 1) // 36

  // from a11101101
  rand283:k = randi:k(randamp, 1, 0.283)
  a111011011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand283, 1)
  rand284:k = randi:k(randamp, 1, 0.284)
  a111011010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand284, 1) // 38

  // from a11101100
  rand285:k = randi:k(randamp, 1, 0.285)
  a111011001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand285, 1)
  rand286:k = randi:k(randamp, 1, 0.286)
  a111011000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand286, 1) // 40

  a256e:a = a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

  // from a11101011
  rand287:k = randi:k(randamp, 1, 0.287)
  a111010111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand287, 1)
  rand288:k = randi:k(randamp, 1, 0.288)
  a111010110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand288, 1) // 42

  // from a11101010
  rand289:k = randi:k(randamp, 1, 0.289)
  a111010101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand289, 1)
  rand290:k = randi:k(randamp, 1, 0.290)
  a111010100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand290, 1) // 44

  // from a11101001
  rand291:k = randi:k(randamp, 1, 0.291)
  a111010011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand291, 1)
  rand292:k = randi:k(randamp, 1, 0.292)
  a111010010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand292, 1) // 46

  // from a11101000
  rand293:k = randi:k(randamp, 1, 0.293)
  a111010001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand293, 1)
  rand294:k = randi:k(randamp, 1, 0.294)
  a111010000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand294, 1) // 48

  a256f:a = a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

  // from a11100111
  rand295:k = randi:k(randamp, 1, 0.295)
  a111001111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand295, 1)
  rand296:k = randi:k(randamp, 1, 0.296)
  a111001110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand296, 1) // 50

  // from a11100110
  rand297:k = randi:k(randamp, 1, 0.297)
  a111001101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand297, 1)
  rand298:k = randi:k(randamp, 1, 0.298)
  a111001100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand298, 1) // 52

  // from a11100101
  rand299:k = randi:k(randamp, 1, 0.299)
  a111001011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand299, 1)
  rand300:k = randi:k(randamp, 1, 0.300)
  a111001010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand300, 1) // 54

  // from a11100100
  rand301:k = randi:k(randamp, 1, 0.301)
  a111001001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand301, 1)
  rand302:k = randi:k(randamp, 1, 0.302)
  a111001000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand302, 1) // 56

  a256g:a = a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

  // from a11100011
  rand303:k = randi:k(randamp, 1, 0.303)
  a111000111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand303, 1)
  rand304:k = randi:k(randamp, 1, 0.305)
  a111000110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand304, 1) // 58

  // from a11100010
  rand305:k = randi:k(randamp, 1, 0.305)
  a111000101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand305, 1)
  rand306:k = randi:k(randamp, 1, 0.306)
  a111000100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand306, 1) // 60

  // from a11100011
  rand307:k = randi:k(randamp, 1, 0.307)
  a111000111 = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand307, 1)
  rand308:k = randi:k(randamp, 1, 0.308)
  a111000110 = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand308, 1) // 62

  // from a11100000
  rand309:k = randi:k(randamp, 1, 0.309)
  a111000001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand309, 1)
  rand310:k = randi:k(randamp, 1, 0.310)
  a111000000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand310, 1) // 64

  a256h:a = a111000111 + a111000110 + a111000101 + a111000100 + a111000111 + a111000110 + a111000001 + a111000000

  // from a11011111
  rand311:k = randi:k(randamp, 1, 0.311)
  a110111111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand311, 1)
  rand312:k = randi:k(randamp, 1, 0.312)
  a110111110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand312, 1) // 66

  // from a11011110
  rand313:k = randi:k(randamp, 1, 0.313)
  a110111101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand313, 1)
  rand314:k = randi:k(randamp, 1, 0.314)
  a110111100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand314, 1) // 68

  // from a11011101
  rand315:k = randi:k(randamp, 1, 0.315)
  a110111011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand315, 1)
  rand316:k = randi:k(randamp, 1, 0.316)
  a110111010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand316, 1) // 70

  // from a11011100
  rand317:k = randi:k(randamp, 1, 0.317)
  a110111001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand317, 1)
  rand318:k = randi:k(randamp, 1, 0.318)
  a110111000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand318, 1) // 72

  a256i:a = a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

  // from a11011011
  rand319:k = randi:k(randamp, 1, 0.319)
  a110110111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand319, 1)
  rand320:k = randi:k(randamp, 1, 0.320)
  a110110110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand320, 1) // 74

  // from a11011010
  rand321:k = randi:k(randamp, 1, 0.321)
  a110110101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand321, 1)
  rand322:k = randi:k(randamp, 1, 0.322)
  a110110100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand322, 1) // 76

  // from a11011001
  rand323:k = randi:k(randamp, 1, 0.323)
  a110110011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand323, 1)
  rand324:k = randi:k(randamp, 1, 0.324)
  a110110010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand324, 1) // 78

  // from a11011000
  rand325:k = randi:k(randamp, 1, 0.325)
  a110110001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand325, 1)
  rand326:k = randi:k(randamp, 1, 0.326)
  a110110000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand326, 1) // 80

  a256j:a = a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

  // from a11010111
  rand327:k = randi:k(randamp, 1, 0.327)
  a110101111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand327, 1)
  rand328:k = randi:k(randamp, 1, 0.328)
  a110101110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand328, 1) // 82

  // from a11010110
  rand329:k = randi:k(randamp, 1, 0.329)
  a110101101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand329, 1)
  rand330:k = randi:k(randamp, 1, 0.330)
  a110101100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand330, 1) // 84

  a256k:a = a110101111 + a110101110 + a110101101 + a110101100

  // from a11010101
  rand331:k = randi:k(randamp, 1, 0.331)
  a110101011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand331, 1)
  rand332:k = randi:k(randamp, 1, 0.332)
  a110101010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand332, 1) // 86

  // from a11010100
  rand333:k = randi:k(randamp, 1, 0.333)
  a110101001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand333, 1)
  rand334:k = randi:k(randamp, 1, 0.334)
  a110101000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand334, 1) // 88

  // from a11010011
  rand335:k = randi:k(randamp, 1, 0.335)
  a110100111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand335, 1)
  rand336:k = randi:k(randamp, 1, 0.336)
  a110100110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand336, 1) // 90

  // from a11010010
  rand337:k = randi:k(randamp, 1, 0.337)
  a110100101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand337, 1)
  rand338:k = randi:k(randamp, 1, 0.338)
  a110100100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand338, 1) // 92

  a256l:a = a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

  // from a11010001
  rand339:k = randi:k(randamp, 1, 0.339)
  a110100011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand339, 1)
  rand341:k = randi:k(randamp, 1, 0.341)
  a110100010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand341, 1) // 94

  // from a11010000
  rand342:k = randi:k(randamp, 1, 0.342)
  a110100001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand342, 1)
  rand343:k = randi:k(randamp, 1, 0.343)
  a110100000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand343, 1) // 96

  // from a11001111
  rand344:k = randi:k(randamp, 1, 0.344)
  a110011111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand344, 1)
  rand345:k = randi:k(randamp, 1, 0.345)
  a110011110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand345, 1) // 98

  // from a11001110
  rand346:k = randi:k(randamp, 1, 0.346)
  a110011101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand346, 1)
  rand347:k = randi:k(randamp, 1, 0.347)
  a110011100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand347, 1) // 100

  a256m:a = a110100010 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

  // from a11001101
  rand348:k = randi:k(randamp, 1, 0.348)
  a110011011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand348, 1)
  rand349:k = randi:k(randamp, 1, 0.349)
  a110011010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand349, 1) // 102

  // from a11001100
  rand350:k = randi:k(randamp, 1, 0.350)
  a110011001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand350, 1)
  rand351:k = randi:k(randamp, 1, 0.351)
  a110011000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand351, 1) // 104

  // from a11001011
  rand352:k = randi:k(randamp, 1, 0.352)
  a110010111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand352, 1)
  rand353:k = randi:k(randamp, 1, 0.353)
  a110010110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand353, 1) // 106

  // from a11001010
  rand354:k = randi:k(randamp, 1, 0.354)
  a110010101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand354, 1)
  rand355:k = randi:k(randamp, 1, 0.355)
  a110010100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand355, 1) // 108

  a256n:a = a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

  // from a11001001
  rand356:k = randi:k(randamp, 1, 0.356)
  a110010011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand356, 1)
  rand357:k = randi:k(randamp, 1, 0.357)
  a110010010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand357, 1) // 110

  // from a11001000
  rand358:k = randi:k(randamp, 1, 0.358)
  a110010001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand358, 1)
  rand359:k = randi:k(randamp, 1, 0.359)
  a110010000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand359, 1) // 112

  // from a11000111
  rand360:k = randi:k(randamp, 1, 0.360)
  a110001111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand360, 1)
  rand361:k = randi:k(randamp, 1, 0.361)
  a110001110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand361, 1) // 114

  // from a11000110
  rand362:k = randi:k(randamp, 1, 0.362)
  a110001101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand362, 1)
  rand3633:k = randi:k(randamp, 1, 0.3633)
  a110001100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand3633, 1) // 116

  a256o:a = a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

  // from a11000101
  rand363:k = randi:k(randamp, 1, 0.363)
  a110001011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand363, 1)
  rand364:k = randi:k(randamp, 1, 0.364)
  a110001010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand364, 1) // 118

  // from a11000100
  rand365:k = randi:k(randamp, 1, 0.365)
  a110001001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand365, 1)
  rand366:k = randi:k(randamp, 1, 0.366)
  a110001000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand366, 1) // 120

  // from a11000011
  rand367:k = randi:k(randamp, 1, 0.367)
  a110000111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand367, 1)
  rand368:k = randi:k(randamp, 1, 0.368)
  a110000110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand368, 1) // 122

  // from a11000010
  rand369:k = randi:k(randamp, 1, 0.369)
  a110000101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand369, 1)
  rand370:k = randi:k(randamp, 1, 0.370)
  a110000100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand370, 1) // 124

  a256p:a = a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

  // from a11000001
  rand371:k = randi:k(randamp, 1, 0.371)
  a110000011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand371, 1)
  rand372:k = randi:k(randamp, 1, 0.372)
  a110000010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand372, 1) // 126

  // from a11000000
  rand373:k = randi:k(randamp, 1, 0.373)
  a110000001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand373, 1)
  rand374:k = randi:k(randamp, 1, 0.374)
  a110000000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand374, 1) // 128

  // from a10111111
  rand375:k = randi:k(randamp, 1, 0.375)
  a101111111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand375, 1)
  rand376:k = randi:k(randamp, 1, 0.376)
  a101111110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand376, 1) // 130

  // from a10111110
  rand377:k = randi:k(randamp, 1, 0.377)
  a101111101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand377, 1)
  rand378:k = randi:k(randamp, 1, 0.378)
  a101111100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand378, 1) // 132

  a256q:a = a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

  // from a10111101
  rand379:k = randi:k(randamp, 1, 0.379)
  a101111011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand379, 1)
  rand380:k = randi:k(randamp, 1, 0.380)
  a101111010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand380, 1) // 134

  // from a10111100
  rand381:k = randi:k(randamp, 1, 0.381)
  a101111001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand381, 1)
  rand382:k = randi:k(randamp, 1, 0.382)
  a101111000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand382, 1) // 136

  // from a10111011
  rand383:k = randi:k(randamp, 1, 0.383)
  a101110111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand383, 1)
  rand384:k = randi:k(randamp, 1, 0.384)
  a101110110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand384, 1) // 138

  // from a10111010
  rand385:k = randi:k(randamp, 1, 0.385)
  a101110101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand385, 1)
  rand386:k = randi:k(randamp, 1, 0.386)
  a101110100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand386, 1) // 140

  a256r:a = a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

  // from a10111001
  rand387:k = randi:k(randamp, 1, 0.387)
  a101110011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand387, 1)
  rand388:k = randi:k(randamp, 1, 0.388)
  a101110010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand388, 1) // 142

  // from a10111000
  rand389:k = randi:k(randamp, 1, 0.389)
  a101110001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand389, 1)
  rand390:k = randi:k(randamp, 1, 0.390)
  a101110000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand390, 1) // 144

  // from a10110111
  rand391:k = randi:k(randamp, 1, 0.391)
  a101101111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand391, 1)
  rand392:k = randi:k(randamp, 1, 0.392)
  a101101110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand392, 1) // 146

  // from a10110110
  rand393:k = randi:k(randamp, 1, 0.393)
  a101101101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand393, 1)
  rand394:k = randi:k(randamp, 1, 0.394)
  a101101100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand394, 1) // 148

  a256s:a = a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

  // from a10110101
  rand395:k = randi:k(randamp, 1, 0.395)
  a101101011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand395, 1)
  rand396:k = randi:k(randamp, 1, 0.396)
  a101101010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand396, 1) // 150

  // from a10110100
  rand397:k = randi:k(randamp, 1, 0.397)
  a101101001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand397, 1)
  rand398:k = randi:k(randamp, 1, 0.398)
  a101101000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand398, 1) // 152

  // from a10110011
  rand399:k = randi:k(randamp, 1, 0.399)
  a101100111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand399, 1)
  rand400:k = randi:k(randamp, 1, 0.400)
  a101100110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand400, 1) // 154

  // from a10110010
  rand401:k = randi:k(randamp, 1, 0.401)
  a101100101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand401, 1)
  rand402:k = randi:k(randamp, 1, 0.402)
  a101100100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand402, 1) // 156

  a256t:a = a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

  // from a10110001
  rand403:k = randi:k(randamp, 1, 0.403)
  a101100011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand403, 1)
  rand404:k = randi:k(randamp, 1, 0.404)
  a101100010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand404, 1) // 158

  // from a10110000
  rand405:k = randi:k(randamp, 1, 0.405)
  a101100001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand405, 1)
  rand406:k = randi:k(randamp, 1, 0.406)
  a101100000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand406, 1) // 160

  // from a10101111
  rand407:k = randi:k(randamp, 1, 0.407)
  a101011111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand407, 1)
  rand408:k = randi:k(randamp, 1, 0.408)
  a101011110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand408, 1) // 162

  // from a10101110
  rand409:k = randi:k(randamp, 1, 0.409)
  a101011101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand409, 1)
  rand410:k = randi:k(randamp, 1, 0.410)
  a101011100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand410, 1) // 164

  a256u:a = a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

  // from a10101101
  rand411:k = randi:k(randamp, 1, 0.411)
  a101011011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand411, 1)
  rand412:k = randi:k(randamp, 1, 0.412)
  a101011010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand412, 1) // 166

  // from a10101100
  rand413:k = randi:k(randamp, 1, 0.413)
  a101011001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand413, 1)
  rand414:k = randi:k(randamp, 1, 0.414)
  a101011000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand414, 1) // 168

  // from a10101011
  rand415:k = randi:k(randamp, 1, 0.415)
  a101010111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand415, 1)
  rand416:k = randi:k(randamp, 1, 0.416)
  a101010110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand416, 1) // 170

  // from a10101010
  rand417:k = randi:k(randamp, 1, 0.417)
  a101010101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand417, 1)
  rand418:k = randi:k(randamp, 1, 0.418)
  a101010100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand418, 1) // 172

  a256v:a = a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

  // from a10101001
  rand419:k = randi:k(randamp, 1, 0.419)
  a101010011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand419, 1)
  rand420:k = randi:k(randamp, 1, 0.420)
  a101010010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand420, 1) // 174

  // from a10101000
  rand421:k = randi:k(randamp, 1, 0.421)
  a101010001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand421, 1)
  rand423:k = randi:k(randamp, 1, 0.423)
  a101010000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand423, 1) // 176

  // from a10100111
  rand424:k = randi:k(randamp, 1, 0.424)
  a101001111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand424, 1)
  rand425:k = randi:k(randamp, 1, 0.425)
  a101001110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand425, 1) // 178

  // from a10100110
  rand426:k = randi:k(randamp, 1, 0.426)
  a101001101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand426, 1)
  rand427:k = randi:k(randamp, 1, 0.427)
  a101001100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand427, 1) // 180

  a256w:a = a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

  // from a10100101
  rand428:k = randi:k(randamp, 1, 0.428)
  a101001011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand428, 1)
  rand429:k = randi:k(randamp, 1, 0.429)
  a101001010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand429, 1) // 182

  // from a10100100
  rand430:k = randi:k(randamp, 1, 0.430)
  a101001001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand430, 1)
  rand431:k = randi:k(randamp, 1, 0.431)
  a101001000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand431, 1) // 184

  // from a10100011
  rand432:k = randi:k(randamp, 1, 0.432)
  a101000111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand432, 1)
  rand433:k = randi:k(randamp, 1, 0.433)
  a101000110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand433, 1) // 186

  // from a10100010
  rand434:k = randi:k(randamp, 1, 0.434)
  a101000101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand434, 1)
  rand435:k = randi:k(randamp, 1, 0.435)
  a101000100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand435, 1) // 188

  a256x:a = a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

  // from a10100001
  rand436:k = randi:k(randamp, 1, 0.436)
  a101000011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand436, 1)
  rand437:k = randi:k(randamp, 1, 0.437)
  a101000010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand437, 1) // 190

  // from a10100000
  rand438:k = randi:k(randamp, 1, 0.438)
  a101000001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand438, 1)
  rand439:k = randi:k(randamp, 1, 0.439)
  a101000000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand439, 1) // 192

  // from a10011111
  rand440:k = randi:k(randamp, 1, 0.440)
  a100111111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand440, 1)
  rand441:k = randi:k(randamp, 1, 0.441)
  a100111110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand441, 1) // 194

  // from a10011110
  rand442:k = randi:k(randamp, 1, 0.442)
  a100111101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand442, 1)
  rand443:k = randi:k(randamp, 1, 0.443)
  a100111100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand443, 1) // 196

  a256y:a = a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

  // from a10011101
  rand444:k = randi:k(randamp, 1, 0.444)
  a100111011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand444, 1)
  rand4444:k = randi:k(randamp, 1, 0.4444)
  a100111010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand4444, 1) // 198

  // from a10011100
  rand445:k = randi:k(randamp, 1, 0.445)
  a100111001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand445, 1)
  rand446:k = randi:k(randamp, 1, 0.446)
  a100111000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand446, 1) // 200

  // from a10011011
  rand447:k = randi:k(randamp, 1, 0.447)
  a100110111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand447, 1)
  rand448:k = randi:k(randamp, 1, 0.448)
  a100110110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand448, 1) // 202

  // from a10011010
  rand449:k = randi:k(randamp, 1, 0.449)
  a100110101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand449, 1)
  rand450:k = randi:k(randamp, 1, 0.450)
  a100110100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand450, 1) // 204

  a256z:a = a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

  // from a10011001
  rand451:k = randi:k(randamp, 1, 0.451)
  a100110011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand451, 1)
  rand452:k = randi:k(randamp, 1, 0.452)
  a100110010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand452, 1) // 206

  // from a10011000
  rand453:k = randi:k(randamp, 1, 0.453)
  a100110001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand453, 1)
  rand454:k = randi:k(randamp, 1, 0.454)
  a100110000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand454, 1) // 208

  // from a10010111
  rand455:k = randi:k(randamp, 1, 0.455)
  a100101111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand455, 1)
  rand456:k = randi:k(randamp, 1, 0.456)
  a100101110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand456, 1) // 210

  // from a10010110
  rand457:k = randi:k(randamp, 1, 0.457)
  a100101101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand457, 1)
  rand458:k = randi:k(randamp, 1, 0.458)
  a100101100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand458, 1) // 212

  a256a2:a = a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

  // from a10010101
  rand459:k = randi:k(randamp, 1, 0.459)
  a100101011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand459, 1)
  rand460:k = randi:k(randamp, 1, 0.460)
  a100101010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand460, 1) // 214

  // from a10010100
  rand461:k = randi:k(randamp, 1, 0.461)
  a100101001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand461, 1)
  rand462:k = randi:k(randamp, 1, 0.462)
  a100101000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand462, 1) // 216

  // from a10010011
  rand463:k = randi:k(randamp, 1, 0.463)
  a100100111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand463, 1)
  rand464:k = randi:k(randamp, 1, 0.464)
  a100100110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand464, 1) // 218

  // from a10010010
  rand465:k = randi:k(randamp, 1, 0.465)
  a100100101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand465, 1)
  rand466:k = randi:k(randamp, 1, 0.466)
  a100100100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand466, 1) // 220

  a256b2:a = a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

  // from a10010001
  rand467:k = randi:k(randamp, 1, 0.467)
  a100100011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand467, 1)
  rand468:k = randi:k(randamp, 1, 0.468)
  a100100010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand468, 1) // 222

  // from a10010000
  rand469:k = randi:k(randamp, 1, 0.469)
  a100100001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand469, 1)
  rand470:k = randi:k(randamp, 1, 0.470)
  a100100000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand470, 1) // 224

  // from a10001111
  rand471:k = randi:k(randamp, 1, 0.471)
  a100011111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand471, 1)
  rand472:k = randi:k(randamp, 1, 0.472)
  a100011110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand472, 1) // 226

  // from a10001110
  rand473:k = randi:k(randamp, 1, 0.473)
  a100011101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand473, 1)
  rand474:k = randi:k(randamp, 1, 0.474)
  a100011100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand474, 1) // 228

  a256c2:a = a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

  // from a10001101
  rand475:k = randi:k(randamp, 1, 0.475)
  a100011011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand475, 1)
  rand476:k = randi:k(randamp, 1, 0.476)
  a100011010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand476, 1) // 230

  // from a10001100
  rand477:k = randi:k(randamp, 1, 0.477)
  a100011001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand477, 1)
  rand478:k = randi:k(randamp, 1, 0.478)
  a100011000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand478, 1) // 232

  // from a10001011
  rand479:k = randi:k(randamp, 1, 0.479)
  a100010111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand479, 1)
  rand480:k = randi:k(randamp, 1, 0.480)
  a100010110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand480, 1) // 234

  // from a10001010
  rand481:k = randi:k(randamp, 1, 0.481)
  a100010101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand481, 1)
  rand482:k = randi:k(randamp, 1, 0.482)
  a100010100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand482, 1) // 236

  a256d2:a = a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

  // from a10001001
  rand483:k = randi:k(randamp, 1, 0.483)
  a100010011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand483, 1)
  rand484:k = randi:k(randamp, 1, 0.484)
  a100010010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand484, 1) // 238

  // from a10001000
  rand485:k = randi:k(randamp, 1, 0.485)
  a100010001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand485, 1)
  rand486:k = randi:k(randamp, 1, 0.486)
  a100010000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand486, 1) // 240

  // from a10000111
  rand487:k = randi:k(randamp, 1, 0.487)
  a100001111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand487, 1)
  rand488:k = randi:k(randamp, 1, 0.488)
  a100001110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand488, 1) // 242

  // from a10000110
  rand489:k = randi:k(randamp, 1, 0.489)
  a100001101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand489, 1)
  rand490:k = randi:k(randamp, 1, 0.490)
  a100001100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand490, 1) // 244

  a256e2:a = a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

  // from a10000101
  rand491:k = randi:k(randamp, 1, 0.491)
  a100001011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand491, 1)
  rand492:k = randi:k(randamp, 1, 0.492)
  a100001010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand492, 1) // 246

  // from a10000100
  rand493:k = randi:k(randamp, 1, 0.493)
  a100001001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand493, 1)
  rand494:k = randi:k(randamp, 1, 0.494)
  a100001000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand494, 1) // 248

  // from a10000011
  rand495:k = randi:k(randamp, 1, 0.495)
  a100000111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand495, 1)
  rand496:k = randi:k(randamp, 1, 0.496)
  a100000110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand496, 1) // 250

  // from a10000010
  rand497:k = randi:k(randamp, 1, 0.497)
  a100000101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand497, 1)
  rand498:k = randi:k(randamp, 1, 0.498)
  a100000100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand498, 1) // 252

  a256f2:a = a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

  // from a10000001
  rand499:k = randi:k(randamp, 1, 0.499)
  a100000011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand499, 1)
  rand500:k = randi:k(randamp, 1, 0.500)
  a100000010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand500, 1) // 254

  // from a10000000
  rand501:k = randi:k(randamp, 1, 0.501)
  a100000001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand501, 1)
  rand502:k = randi:k(randamp, 1, 0.502)
  a100000000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand502, 1) // 256

  a256g2:a = a100000011 + a100000010 + a100000001 + a100000000

  a3:a = a1 + a11 + a10
  vol3:k = linseg:k(p89, p3 * p90, p91, p3 * p92, p93, p3 * p94, p93)

  a7:a = a111 + a110 + a101 + a100
  vol7:k = linseg:k(p95, p3 * p96, p97, p3 * p98, p99, p3 * p100, p99)

  a8:a = a1111 + a1110 + a1101 + a1100 + a1011 + a1010 + a1001 + a1000
  vol8 = linseg:k(p101, p3 * p102, p103, p3 * p104, p105, p3 * p106, p105)

  a16a:a = a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000
  a16b:a = a10111 + a10110 + a10101 + a10100 + a10011 + a10010 + a10001 + a10000
  vol16 = linseg:k(p107, p3 * p108, p109, p3 * p110, p111, p3 * p112, p111)

  a32:a = a32a + a32b + a32c + a32d
  vol32 = linseg:k(p113, p3 * p114, p115, p3 * p116, p117, p3 * p118, p117)

  a64:a = a64a + a64b + a64c + a64d + a64e + a64f + a64g + a64h
  vol64 = linseg:k(p119, p3 * p120, p121, p3 * p122, p123, p3 * p124, p123)

  a128F:a = a128a + a128b + a128c + a128d + a128e + a128f + a128g + a128h
  a128S:a = a128i + a128j + a128k + a128l + a128m + a128n + a128o + a128p
  a128:a = a128S + a128F
  vol128 = linseg:k(p125, p3 * p126, p127, p3 * p128, p129, p3 * p130, p129)

  a256:a = a256a + a256b + a256c + a256d + a256e + a256f + a256g + a256h + a256i
  a256ss:a = a256j + a256k + a256l + a256m + a256n + a256o + a256p + a256q + a256r + a256s + a256t + a256u + a256v
  a256sss:a = a256w + a256x + a256y + a256z + a256a2 + a256b2 + a256c2 + a256d2 + a256g2

  a256fff:a = a256 + a256ss + a256sss
  vol256 = linseg:k(p131, p3 * p132, p133, p3 * p134, p135, p3 * p136, p135)

  af:a = a3 * vol3 + a7 * vol7 + a8 * vol8 + a16a * vol16 + a16b * vol16 + a32 * vol32 + a64 * vol64 + a128 * vol128 + a256fff * vol256

  // overall volume

  overall:k = linseg:k(0, p137, 1, 0.1, 1)                // <----------p137 is not relative time, not p3*whatever fraction, but seconds

  outs ((af * overall * p138) / 6425)*0.06, ((af * overall * p139) / 6425)*0.06

  // garvb   =      garvb + af*koverall*.2
endin

instr 33

  // rand envelope
  randamp:k = linseg:k(p82, p3 * p83, p84, p3 * p85, p86, p3 * 87, p88)

  // original line
  vol:k = linseg:k(0, 0.01, 0, p3 * p14, p15, p3 * p16, p15, p3 * p17, 0, 0.01, 0)
  rand1:k = randi:k(randamp, 1, 0.001)
  a1:a = oscil:a(vol, p5 + rand1, 1)
  // first 2 branches
  vol2:k = linseg:k(0, 0.01, 0, p3 * p18, p19, p3 * p20, p21, p3 * p22, p21, p3 * p23, 0, 0.01, 0)
  freq2:k = linseg:k(1, p3 * p66, 1, p3 * p67, p6, p3 * p67, p6, 0.01, p6)
  // UP
  rand2:k = randi:k(randamp, 1, 0.002)
  a11:a = oscil:a(vol2, p5 + freq2 + rand2, 1)
  // down
  rand3:k = randi:k(randamp, 1, 0.003)
  a10:a = oscil:a(vol2, p5 - freq2 + rand3, 1)

  // second 4 branches
  vol4:k = linseg:k(0, 0.01, 0, p3 * p24, p25, p3 * p26, p27, p3 * p28, p27, p3 * p29, 0, 0.01, 0)
  freq4:k = linseg:k(0, p3 * p68, 0, p3 * p69, p7, 1, p7)

  // from a11
  rand4:k = randi:k(randamp, 1, 0.004)
  a111:a = oscil:a(vol4, p5 + freq2 + freq4, 1)
  rand5:k = randi:k(randamp, 1, 0.005)
  a110:a = oscil:a(vol4, p5 + freq2 - freq4, 1)

  // from a10
  rand6:k = randi:k(randamp, 1, 0.006)
  a101:a = oscil:a(vol4, p5 - freq2 + freq4, 1)
  rand7:k = randi:k(randamp, 1, 0.007)
  a100:a = oscil:a(vol4, p5 - freq2 - freq4, 1)

  // third 8 branches
  vol8:k = linseg:k(0, 0.01, 0, p3 * p30, p31, p3 * p32, p33, p3 * p34, p33, p3 * p35, 0, 0.01, 0)
  freq8:k = linseg:k(0, p3 * p70, 0, p3 * p71, p8, 1, p8)

  // from a111
  rand8:k = randi:k(randamp, 1, 0.007)
  a1111:a = oscil:a(vol8, p5 + freq2 + freq4 + freq8 + rand8, 1)
  rand9:k = randi:k(randamp, 1, 0.008)
  a1110:a = oscil:a(vol8, p5 + freq2 + freq4 - freq8 + rand9, 1)
  // from a110
  rand10:k = randi:k(randamp, 1, 0.009)
  a1101:a = oscil:a(vol8, p5 + freq2 - freq4 + freq8 + rand10, 1)
  rand11:k = randi:k(randamp, 1, 0.010)
  a1100:a = oscil:a(vol8, p5 + freq2 - freq4 - freq8 + rand11, 1)
  // from a101
  rand12:k = randi:k(randamp, 1, 0.011)
  a1011:a = oscil:a(vol8, p5 - freq2 + freq4 + freq8 + rand12, 1)
  rand13:k = randi:k(randamp, 1, 0.012)
  a1010:a = oscil:a(vol8, p5 - freq2 + freq4 - freq8 + rand13, 1)
  // from a100
  rand14:k = randi:k(randamp, 1, 0.013)
  a1001:a = oscil:a(vol8, p5 - freq2 - freq4 + freq8 + rand14, 1)
  rand15:k = randi:k(randamp, 1, 0.014)
  a1000:a = oscil:a(vol8, p5 - freq2 - freq4 - freq8 + rand15, 1)

  // fourth 16 branches
  vol16:k = linseg:k(0, 0.1, 0, p3 * p36, p37, p3 * p38, p39, p3 * p40, p39, p3 * p41, 0, 0.01, 0)
  freq16:k = linseg:k(0, p3 * p72, 0, p3 * p73, p9, 1, p9)
  // from a1111
  rand16:k = randi:k(randamp, 1, 0.016)
  a11111:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 + freq16 + rand16, 1)
  rand17:k = randi:k(randamp, 1, 0.017)
  a11110:a = oscil:a(vol16, p5 + freq2 + freq4 + freq8 - freq16 + rand17, 1)

  // from a1110
  rand18:k = randi:k(randamp, 1, 0.018)
  a11101:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 + freq16 + rand18, 1)
  rand19:k = randi:k(randamp, 1, 0.019)
  a11100:a = oscil:a(vol16, p5 + freq2 + freq4 - freq8 - freq16 + rand19, 1)

  // from a1101
  rand20:k = randi:k(randamp, 1, 0.020)
  a11011:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 + freq16 + rand20, 1)
  rand21:k = randi:k(randamp, 1, 0.021)
  a11010:a = oscil:a(vol16, p5 + freq2 - freq4 + freq8 - freq16 + rand20, 1)

  // from a1100
  rand22:k = randi:k(randamp, 1, 0.022)
  a11001:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 + freq16 + rand22, 1)
  rand23:k = randi:k(randamp, 1, 0.023)
  a11000:a = oscil:a(vol16, p5 + freq2 - freq4 - freq8 - freq16 + rand23, 1)

  // from a1011
  rand24:k = randi:k(randamp, 1, 0.024)
  a10111:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 + freq16 + rand24, 1)
  rand25:k = randi:k(randamp, 1, 0.025)
  a10110:a = oscil:a(vol16, p5 - freq2 + freq4 + freq8 - freq16 + rand25, 1)
  // from a1010
  rand26:k = randi:k(randamp, 1, 0.026)
  a10101:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 + freq16 + rand26, 1)
  rand27:k = randi:k(randamp, 1, 0.027)
  a10100:a = oscil:a(vol16, p5 - freq2 + freq4 - freq8 - freq16 + rand27, 1)

  // from a1001
  rand28:k = randi:k(randamp, 1, 0.028)
  a10011:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 + freq16 + rand28, 1) // 13
  rand29:k = randi:k(randamp, 1, 0.029)
  a10010:a = oscil:a(vol16, p5 - freq2 - freq4 + freq8 - freq16 + rand29, 1)
  // from a1000
  rand30:k = randi:k(randamp, 1, 0.030)
  a10001:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 + freq16 + rand30, 1)
  rand31:k = randi:k(randamp, 1, 0.031)
  a10000:a = oscil:a(vol16, p5 - freq2 - freq4 - freq8 - freq16 + rand31, 1)

  // fifth 32 branches
  vol32:k = linseg:k(0, 0.01, 0, p3 * p42, p43, p3 * p44, p45, p3 * p46, p45, p3 * p47, 0, 0.01, 0)
  freq32:k = linseg:k(0, p3 * p74, 0, p3 * p75, p10, 1, p10)

  // from a11111
  rand32:k = randi:k(randamp, 1, 0.032)
  a111111:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + rand32, 1)
  rand33:k = randi:k(randamp, 1, 0.033)
  a111110:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + rand33, 1)

  // from a11110
  rand34:k = randi:k(randamp, 1, 0.034)
  a111101:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + rand34, 1)
  rand35:k = randi:k(randamp, 1, 0.035)
  a111100:a = oscil:a(vol32, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + rand35, 1)

  // from a11101
  rand36:k = randi:k(randamp, 1, 0.036)
  a111011:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + rand36, 1) // 5
  rand37:k = randi:k(randamp, 1, 0.037)
  a111010:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + rand37, 1)

  // from a11100
  rand38:k = randi:k(randamp, 1, 0.038)
  a111001:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + rand38, 1)
  rand39:k = randi:k(randamp, 1, 0.039)
  a111000:a = oscil:a(vol32, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + rand39, 1)

  a32a:a = a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

  // from a11011
  rand40:k = randi:k(randamp, 1, 0.040)
  a110111:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + rand40, 1) // 9
  rand41:k = randi:k(randamp, 1, 0.041)
  a110110:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + rand41, 1)

  // from a11010
  rand42:k = randi:k(randamp, 1, 0.042)
  a110101:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + rand42, 1)
  rand43:k = randi:k(randamp, 1, 0.043)
  a110100:a = oscil:a(vol32, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + rand43, 1)

  // from a11001
  rand44:k = randi:k(randamp, 1, 0.044)
  a110011:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + rand44, 1) // 13
  rand45:k = randi:k(randamp, 1, 0.045)
  a110010:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + rand45, 1)

  // from a11000
  rand46:k = randi:k(randamp, 1, 0.046)
  a110001:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + rand46, 1) // 15
  rand47:k = randi:k(randamp, 1, 0.047)
  a110000:a = oscil:a(vol32, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + rand47, 1)

  a32b:a = a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

  // from a10111
  rand48:k = randi:k(randamp, 1, 0.048)
  a101111:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + rand48, 1)
  rand49:k = randi:k(randamp, 1, 0.049)
  a101110:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + rand49, 1)

  // from a10110
  rand49 = randi:k(randamp, 1, 0.049)
  a101101:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + rand49, 1) // 19
  rand50:k = randi:k(randamp, 1, 0.050)
  a101100:a = oscil:a(vol32, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + rand50, 1)

  // from a10101
  rand50 = randi:k(randamp, 1, 0.050)
  a101011:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + rand50, 1) // 21
  rand51:k = randi:k(randamp, 1, 0.051)
  a101010:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + rand51, 1)

  // from a10100
  rand52:k = randi:k(randamp, 1, 0.052)
  a101001:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + rand52, 1) // 23
  rand53:k = randi:k(randamp, 1, 0.053)
  a101000:a = oscil:a(vol32, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + rand53, 1)

  a32c:a = a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

  // from a10011
  rand54:k = randi:k(randamp, 1, 0.054)
  a100111:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + rand54, 1)
  rand55:k = randi:k(randamp, 1, 0.055)
  a100110:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + rand55, 1)

  // from a10010
  rand56:k = randi:k(randamp, 1, 0.056)
  a100101:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + rand56, 1) // 27
  rand57:k = randi:k(randamp, 1, 0.057)
  a100100:a = oscil:a(vol32, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + rand57, 1)

  // from a10001
  rand58:k = randi:k(randamp, 1, 0.058)
  a100011:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + rand58, 1)
  rand59:k = randi:k(randamp, 1, 0.059)
  a100010:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + rand59, 1)

  // from a10000
  rand60:k = randi:k(randamp, 1, 0.060)
  a100001:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + rand60, 1)
  rand61:k = randi:k(randamp, 1, 0.061)
  a100000:a = oscil:a(vol32, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + rand61, 1)

  a32d:a = a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

  // sixth 64 branches
  vol64:k = linseg:k(0, 0.01, 0, p3 * p48, p49, p3 * p50, p51, p3 * p52, p51, p3 * p53, 0, 0.01, 0)
  freq64:k = linseg:k(0, p3 * p76, 0, p3 * p77, p11, 1, p11)

  // from a111111
  rand62:k = randi:k(randamp, 1, 0.062)
  a1111111:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand62, 1)
  rand63:k = randi:k(randamp, 1, 0.063)
  a1111110:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand63, 1) // 2

  // from a111110
  rand64:k = randi:k(randamp, 1, 0.064)
  a1111101:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand64, 1)
  rand65:k = randi:k(randamp, 1, 0.065)
  a1111100:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand65, 1) // 4

  // from a111101
  rand66:k = randi:k(randamp, 1, 0.066)
  a1111011:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand66, 1)
  rand67:k = randi:k(randamp, 1, 0.067)
  a1111010:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand67, 1) // 6

  // from a111100
  rand68:k = randi:k(randamp, 1, 0.068)
  a1111001:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand68, 1)
  rand69:k = randi:k(randamp, 1, 0.069)
  a1111000:a = oscil:a(vol64, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand69, 1) // 8

  a64a:a = a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

  // from a111011
  rand70:k = randi:k(randamp, 1, 0.070)
  a1110111:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand70, 1)
  rand71:k = randi:k(randamp, 1, 0.071)
  a1110110:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand71, 1)

  // from a111010
  rand72:k = randi:k(randamp, 1, 0.072)
  a1110101:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand72, 1) // 12
  rand73:k = randi:k(randamp, 1, 0.073)
  a1110100:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand73, 1)

  // from a111001
  rand74:k = randi:k(randamp, 1, 0.074)
  a1110011:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand74, 1)
  rand75:k = randi:k(randamp, 1, 0.075)
  a1110010:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand75, 1)

  // from a111000
  rand76:k = randi:k(randamp, 1, 0.076)
  a1110001:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand76, 1) // 16
  rand77:k = randi:k(randamp, 1, 0.077)
  a1110000:a = oscil:a(vol64, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand77, 1)

  a64b:a = a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

  // from a110111
  rand78:k = randi:k(randamp, 1, 0.078)
  a1101111:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand78, 1)
  rand79:k = randi:k(randamp, 1, 0.079)
  a1101110:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand79, 1)

  // from a110110
  rand80:k = randi:k(randamp, 1, 0.080)
  a1101101:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand80, 1) // 20
  rand81:k = randi:k(randamp, 1, 0.081)
  a1101100:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand81, 1)

  // from a110101
  rand82:k = randi:k(randamp, 1, 0.082)
  a1101011:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand82, 1)
  rand83:k = randi:k(randamp, 1, 0.083)
  a1101010:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand83, 1)

  // from a110100
  rand84:k = randi:k(randamp, 1, 0.084)
  a1101001:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand84, 1) // 24
  rand85:k = randi:k(randamp, 1, 0.085)
  a1101000:a = oscil:a(vol64, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand85, 1)

  a64c:a = a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

  // from a110011
  rand86:k = randi:k(randamp, 1, 0.086)
  a1100111:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand86, 1)
  rand87:k = randi:k(randamp, 1, 0.087)
  a1100110:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand87, 1) // 26

  // from a110010
  rand88:k = randi:k(randamp, 1, 0.088)
  a1100101:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand88, 1)
  rand89:k = randi:k(randamp, 1, 0.089)
  a1100100:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand89, 1) // 28

  // from a110001
  rand90:k = randi:k(randamp, 1, 0.090)
  a1100011:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand90, 1)
  rand91:k = randi:k(randamp, 1, 0.091)
  a1100010:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand91, 1) // 30

  // from a110000
  rand92:k = randi:k(randamp, 1, 0.092)
  a1100001:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand92, 1)
  rand93:k = randi:k(randamp, 1, 0.093)
  a1100000:a = oscil:a(vol64, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand93, 1) // 32

  a64d:a = a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

  // from a101111
  rand94:k = randi:k(randamp, 1, 0.094)
  a1011111:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + rand94, 1)
  rand95:k = randi:k(randamp, 1, 0.095)
  a1011110:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + rand95, 1)

  // from a101110
  rand96:k = randi:k(randamp, 1, 0.096)
  a1011101:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + rand96, 1)
  rand97:k = randi:k(randamp, 1, 0.097)
  a1011100:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + rand97, 1) // 36

  // from a101101
  rand98:k = randi:k(randamp, 1, 0.098)
  a1011011:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + rand98, 1)
  rand99:k = randi:k(randamp, 1, 0.099)
  a1011010:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + rand99, 1)

  // from a101100
  rand100:k = randi:k(randamp, 1, 0.100)
  a1011001:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + rand100, 1)
  rand101:k = randi:k(randamp, 1, 0.101)
  a1011000:a = oscil:a(vol64, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + rand101, 1) // 40

  a64e:a = a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

  // from a101011
  rand102:k = randi:k(randamp, 1, 0.103)
  a1010111:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + rand102, 1)
  rand103:k = randi:k(randamp, 1, 0.103)
  a1010110:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + rand103, 1)

  // from a101010
  rand104:k = randi:k(randamp, 1, 0.104)
  a1010101:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + rand104, 1)
  rand105:k = randi:k(randamp, 1, 0.105)
  a1010100:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + rand105, 1) // 44

  // from a101001
  rand106:k = randi:k(randamp, 1, 0.106)
  a1010011:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + rand106, 1)
  rand107:k = randi:k(randamp, 1, 0.107)
  a1010010:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + rand107, 1)

  // from a101000
  rand108:k = randi:k(randamp, 1, 0.108)
  a1010001:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + rand108, 1)
  rand109:k = randi:k(randamp, 1, 0.109)
  a1010000:a = oscil:a(vol64, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + rand109, 1) // 48

  a64f:a = a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

  // from a100111
  rand110:k = randi:k(randamp, 1, 0.110)
  a1001111:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + rand110, 1)
  rand111:k = randi:k(randamp, 1, 0.111)
  a1001110:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + rand111, 1)

  // from a100110
  rand111 = randi:k(randamp, 1, 0.111)
  a1001101:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + rand111, 1)
  rand112:k = randi:k(randamp, 1, 0.112)
  a1001100:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + rand112, 1) // 52

  // from a100101
  rand113:k = randi:k(randamp, 1, 0.113)
  a1001011:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + rand113, 1)
  rand114:k = randi:k(randamp, 1, 0.114)
  a1001010:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + rand114, 1)

  // from a100100
  rand115:k = randi:k(randamp, 1, 0.115)
  a1001001:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + rand115, 1)
  rand116:k = randi:k(randamp, 1, 0.116)
  a1001000:a = oscil:a(vol64, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + rand115, 1) // 56

  a64g:a = a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

  // from a100011
  rand117:k = randi:k(randamp, 1, 0.117)
  a1000111:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + rand117, 1)
  rand118:k = randi:k(randamp, 1, 0.118)
  a1000110:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + rand118, 1)

  // from a100010
  rand119:k = randi:k(randamp, 1, 0.119)
  a1000101:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + rand119, 1)
  rand120:k = randi:k(randamp, 1, 0.120)
  a1000100:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + rand120, 1) // 60

  // from a100001
  rand1200:k = randi:k(randamp, 1, 0.120)
  a1000011:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + rand1200, 1)
  rand121:k = randi:k(randamp, 1, 0.121)
  a1000010:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + rand121, 1)

  // from a100000
  rand122:k = randi:k(randamp, 1, 0.122)
  a1000001:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + rand122, 1)
  rand123:k = randi:k(randamp, 1, 0.123)
  a1000000:a = oscil:a(vol64, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + rand123, 1) // 64

  a64h:a = a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

  // seventh 128 branches

  vol128:k = linseg:k(0, 0.01, 0, p3 * p54, p55, p3 * p56, p57, p3 * p58, p57, p3 * p59, 0, 0.01, 0)
  freq128:k = linseg:k(0, p3 * p78, 0, p3 * p79, p12, 1, p12)

  // from a1111111
  rand124:k = randi:k(randamp, 1, 0.124)
  a11111111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand124, 1)
  rand125:k = randi:k(randamp, 1, 0.125)
  a11111110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand125, 1) // 2

  // from a1111110
  rand126:k = randi:k(randamp, 1, 0.126)
  a11111101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand126, 1)
  rand127:k = randi:k(randamp, 1, 0.127)
  a11111100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand127, 1) // 4

  // from a1111101
  rand128:k = randi:k(randamp, 1, 0.128)
  a11111011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand128, 1)
  rand129:k = randi:k(randamp, 1, 0.129)
  a11111010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand129, 1) // 6

  // from a1111100
  rand130:k = randi:k(randamp, 1, 0.130)
  a11111001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand130, 1)
  rand131:k = randi:k(randamp, 1, 0.131)
  a11111000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand131, 1) // 8

  a128a:a = a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

  // from a1111011
  rand132:k = randi:k(randamp, 1, 0.132)
  a11110111:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand132, 1)
  rand133:k = randi:k(randamp, 1, 0.133)
  a11110110:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand133, 1) // 10

  // from a1111010
  rand134:k = randi:k(randamp, 1, 0.134)
  a11110101:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand134, 1)
  rand135:k = randi:k(randamp, 1, 0.135)
  a11110100:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand135, 1) // 12

  // from a1111001
  rand136:k = randi:k(randamp, 1, 0.136)
  a11110011:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand136, 1)
  rand137:k = randi:k(randamp, 1, 0.137)
  a11110010:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand137, 1) // 14

  // from a1111000
  rand138:k = randi:k(randamp, 1, 0.138)
  a11110001:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand138, 1)
  rand139:k = randi:k(randamp, 1, 0.139)
  a11110000:a = oscil:a(vol128, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand139, 1) // 16

  a128b:a = a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

  // from a1110111
  rand140:k = randi:k(randamp, 1, 0.140)
  a11101111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand140, 1)
  rand141:k = randi:k(randamp, 1, 0.141)
  a11101110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand141, 1) // 18

  // from a1110110
  rand142:k = randi:k(randamp, 1, 0.142)
  a11101101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand142, 1)
  rand143:k = randi:k(randamp, 1, 0.143)
  a11101100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand143, 1) // 20

  // from a1110101
  rand144:k = randi:k(randamp, 1, 0.144)
  a11101011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand144, 1)
  rand145:k = randi:k(randamp, 1, 0.145)
  a11101010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand145, 1) // 22

  // from a1110100
  rand146:k = randi:k(randamp, 1, 0.146)
  a11101001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand146, 1)
  rand147:k = randi:k(randamp, 1, 0.147)
  a11101000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand147, 1) // 24

  a128c:a = a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

  // from a1110011
  rand148:k = randi:k(randamp, 1, 0.148)
  a11100111:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand148, 1)
  rand149:k = randi:k(randamp, 1, 0.149)
  a11100110:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand149, 1) // 26

  // from a1110010
  rand150:k = randi:k(randamp, 1, 0.150)
  a11100101:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand150, 1)
  rand151:k = randi:k(randamp, 1, 0.151)
  a11100100:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand151, 1) // 28

  // from a1110001
  rand152:k = randi:k(randamp, 1, 0.152)
  a11100011:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand152, 1)
  rand153:k = randi:k(randamp, 1, 0.153)
  a11100010:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand153, 1) // 30

  // from a1110000
  rand154:k = randi:k(randamp, 1, 0.154)
  a11100001:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand154, 1)
  rand155:k = randi:k(randamp, 1, 0.155)
  a11100000:a = oscil:a(vol128, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand155, 1) // 32

  a128d:a = a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

  // from a1101111
  rand156:k = randi:k(randamp, 1, 0.156)
  a11011111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand156, 1)
  rand157:k = randi:k(randamp, 1, 0.157)
  a11011110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand157, 1) // 34

  // from a1101110
  rand158:k = randi:k(randamp, 1, 0.158)
  a11011101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand158, 1)
  rand159:k = randi:k(randamp, 1, 0.159)
  a11011100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand159, 1) // 36

  // from a1101101
  rand160:k = randi:k(randamp, 1, 0.160)
  a11011011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 + freq128 + rand160, 1)
  rand161:k = randi:k(randamp, 1, 0.161)
  a11011010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq128 - freq128 + rand161, 1) // 38

  // from a1101100
  rand162:k = randi:k(randamp, 1, 0.162)
  a11011001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand162, 1)
  rand163:k = randi:k(randamp, 1, 0.163)
  a11011000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand163, 1) // 40

  a128e:a = a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

  // from a1101011
  rand164:k = randi:k(randamp, 1, 0.164)
  a11010111:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand164, 1)
  rand165:k = randi:k(randamp, 1, 0.165)
  a11010110:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand165, 1) // 42

  // from a1101010
  rand166:k = randi:k(randamp, 1, 0.166)
  a11010101:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand166, 1)
  rand167:k = randi:k(randamp, 1, 0.167)
  a11010100:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand167, 1) // 44

  // from a1101001
  rand168:k = randi:k(randamp, 1, 0.168)
  a11010011:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand168, 1)
  rand169:k = randi:k(randamp, 1, 0.169)
  a11010010:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand169, 1) // 46

  // from a1101000
  rand170:k = randi:k(randamp, 1, 0.170)
  a11010001:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand170, 1)
  rand171:k = randi:k(randamp, 1, 0.171)
  a11010000:a = oscil:a(vol128, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand171, 1) // 48

  a128f:a = a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

  // from a1100111
  rand172:k = randi:k(randamp, 1, 0.172)
  a11001111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand172, 1)
  rand173:k = randi:k(randamp, 1, 0.173)
  a11001110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand173, 1) // 50

  // from a1100110
  rand174:k = randi:k(randamp, 1, 0.174)
  a11001101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand174, 1)
  rand175:k = randi:k(randamp, 1, 0.175)
  a11001100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand175, 1) // 52

  // from a1100101
  rand176:k = randi:k(randamp, 1, 0.176)
  a11001011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand176, 1)
  rand177:k = randi:k(randamp, 1, 0.177)
  a11001010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand177, 1) // 54

  // from a1100100
  rand178:k = randi:k(randamp, 1, 0.178)
  a11001001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand178, 1)
  rand179:k = randi:k(randamp, 1, 0.179)
  a11001000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand179, 1) // 56

  a128g:a = a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

  // from a1100011
  rand180:k = randi:k(randamp, 1, 0.180)
  a11000111:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand180, 1)
  rand181:k = randi:k(randamp, 1, 0.181)
  a11000110:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand181, 1) // 58

  // from a1100010
  rand182:k = randi:k(randamp, 1, 0.182)
  a11000101:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand182, 1)
  rand183:k = randi:k(randamp, 1, 0.183)
  a11000100:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand183, 1) // 60

  // from a1100001
  rand184:k = randi:k(randamp, 1, 0.184)
  a11000011:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand184, 1)
  rand185:k = randi:k(randamp, 1, 0.185)
  a11000010:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand185, 1) // 62

  // from a1100000
  rand186:k = randi:k(randamp, 1, 0.186)
  a11000001:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand186, 1)
  rand187:k = randi:k(randamp, 1, 0.187)
  a11000000:a = oscil:a(vol128, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand187, 1) // 64

  a128h:a = a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

  // from a1011111
  rand188:k = randi:k(randamp, 1, 0.188)
  a10111111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand188, 1)
  rand189:k = randi:k(randamp, 1, 0.189)
  a10111110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand189, 1) // 66

  // from a1011110
  rand190:k = randi:k(randamp, 1, 0.190)
  a10111101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand190, 1)
  rand191:k = randi:k(randamp, 1, 0.191)
  a10111100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand191, 1) // 68

  // from a1011101
  rand192:k = randi:k(randamp, 1, 0.192)
  a10111011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand192, 1)
  rand193:k = randi:k(randamp, 1, 0.193)
  a10111010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand193, 1) // 70

  // from a1011100
  rand194:k = randi:k(randamp, 1, 0.194)
  a10111001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand194, 1)
  rand195:k = randi:k(randamp, 1, 0.195)
  a10111000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand195, 1) // 72

  a128i:a = a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

  // from a1011011
  rand196:k = randi:k(randamp, 1, 0.196)
  a10110111:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand196, 1)
  rand197:k = randi:k(randamp, 1, 0.197)
  a10110110:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand197, 1) // 74

  // from a1011010
  rand198:k = randi:k(randamp, 1, 0.198)
  a10110101:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand198, 1)
  rand199:k = randi:k(randamp, 1, 0.199)
  a10110100:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand199, 1) // 76

  // from a1011001
  rand200:k = randi:k(randamp, 1, 0.200)
  a10110011:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand200, 1)
  rand201:k = randi:k(randamp, 1, 0.201)
  a10110010:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand201, 1) // 78

  // from a1011000
  rand202:k = randi:k(randamp, 1, 0.202)
  a10110001:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand202, 1)
  rand203:k = randi:k(randamp, 1, 0.203)
  a10110000:a = oscil:a(vol128, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand203, 1) // 80

  a128j:a = a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

  // from a1010111
  rand204:k = randi:k(randamp, 1, 0.204)
  a10101111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand204, 1)
  rand205:k = randi:k(randamp, 1, 0.205)
  a10101110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand205, 1) // 82

  // from a1010110
  rand206:k = randi:k(randamp, 1, 0.206)
  a10101101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand206, 1)
  rand207:k = randi:k(randamp, 1, 0.207)
  a10101100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand207, 1) // 84

  // from a1010101
  rand207 = randi:k(randamp, 1, 0.207)
  a10101011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand207, 1)
  rand208:k = randi:k(randamp, 1, 0.208)
  a10101010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand208, 1) // 86

  // from a1010100
  rand209:k = randi:k(randamp, 1, 0.209)
  a10101001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand209, 1)
  rand210:k = randi:k(randamp, 1, 0.210)
  a10101000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand210, 1) // 88

  a128k:a = a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

  // from a1010011
  rand211:k = randi:k(randamp, 1, 0.211)
  a10100111:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand211, 1)
  rand212:k = randi:k(randamp, 1, 0.212)
  a10100110:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand212, 1) // 90

  // from a1010010
  rand213:k = randi:k(randamp, 1, 0.213)
  a10100101:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand213, 1)
  rand214:k = randi:k(randamp, 1, 0.214)
  a10100100:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand214, 1) // 92

  // from a1010001
  rand215:k = randi:k(randamp, 1, 0.215)
  a10100011:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand215, 1)
  rand216:k = randi:k(randamp, 1, 0.216)
  a10100010:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand216, 1) // 94

  // from a1010000
  rand217:k = randi:k(randamp, 1, 0.217)
  a10100001:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand217, 1)
  rand218:k = randi:k(randamp, 1, 0.218)
  a10100000:a = oscil:a(vol128, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand218, 1) // 96

  a128l:a = a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

  // from a1001111
  rand219:k = randi:k(randamp, 1, 0.219)
  a10011111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + rand219, 1)
  rand220:k = randi:k(randamp, 1, 0.221)
  a10011110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + rand220, 1) // 98

  // from a1001110
  rand221:k = randi:k(randamp, 1, 0.221)
  a10011101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + rand221, 1)
  rand222:k = randi:k(randamp, 1, 0.222)
  a10011100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + rand222, 1) // 100

  // from a1001101
  rand223:k = randi:k(randamp, 1, 0.223)
  a10011011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + rand223, 1)
  rand224:k = randi:k(randamp, 1, 0.224)
  a10011010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + rand224, 1) // 102

  // from a1001100
  rand224 = randi:k(randamp, 1, 0.224)
  a10011001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + rand224, 1)
  rand225:k = randi:k(randamp, 1, 0.225)
  a10011000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + rand225, 1) // 104

  a128m:a = a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

  // from a1001011
  rand226:k = randi:k(randamp, 1, 0.226)
  a10010111:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + rand226, 1)
  rand227:k = randi:k(randamp, 1, 0.227)
  a10010110:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + rand227, 1) // 106

  // from a1001010
  rand228:k = randi:k(randamp, 1, 0.228)
  a10010101:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + rand228, 1)
  rand229:k = randi:k(randamp, 1, 0.229)
  a10010100:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + rand229, 1) // 108

  // from a1001001
  rand230:k = randi:k(randamp, 1, 0.230)
  a10010011:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + rand230, 1)
  rand231:k = randi:k(randamp, 1, 0.231)
  a10010010:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + rand231, 1) // 110

  // from a1001000
  rand232:k = randi:k(randamp, 1, 0.232)
  a10010001:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + rand232, 1)
  rand233:k = randi:k(randamp, 1, 0.233)
  a10010000:a = oscil:a(vol128, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + rand233, 1) // 112

  a128n:a = a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

  // from a1000111
  rand234:k = randi:k(randamp, 1, 0.234)
  a10001111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + rand234, 1)
  rand235:k = randi:k(randamp, 1, 0.235)
  a10001110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + rand235, 1) // 114

  // from a1000110
  rand236:k = randi:k(randamp, 1, 0.236)
  a10001101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + rand236, 1)
  rand237:k = randi:k(randamp, 1, 0.237)
  a10001100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + rand237, 1) // 116

  // from a1000101
  rand238:k = randi:k(randamp, 1, 0.238)
  a10001011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + rand238, 1)
  rand239:k = randi:k(randamp, 1, 0.239)
  a10001010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + rand239, 1) // 118

  // from a1000100
  rand240:k = randi:k(randamp, 1, 0.240)
  a10001001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + rand240, 1)
  rand241:k = randi:k(randamp, 1, 0.241)
  a10001000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + rand241, 1) // 120

  a128o:a = a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

  // from a1000011
  rand242:k = randi:k(randamp, 1, 0.242)
  a10000111:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + rand242, 1)
  rand243:k = randi:k(randamp, 1, 0.243)
  a10000110:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + rand243, 1) // 122

  // from a1000010
  rand244:k = randi:k(randamp, 1, 0.244)
  a10000101:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + rand244, 1)
  rand245:k = randi:k(randamp, 1, 0.245)
  a10000100:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + rand245, 1) // 124

  // from a1000001
  rand246:k = randi:k(randamp, 1, 0.246)
  a10000011:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + rand246, 1)
  rand247:k = randi:k(randamp, 1, 0.247)
  a10000010:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + rand247, 1) // 126

  // from a1000000
  rand247 = randi:k(randamp, 1, 0.247)
  a10000001:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + rand247, 1)
  rand248:k = randi:k(randamp, 1, 0.248)
  a10000000:a = oscil:a(vol128, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + rand248, 1) // 128

  a128p:a = a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000

  // eight 256 branches

  vol256:k = linseg:k(0, 0.01, 0, p3 * p60, p61, p3 * p62, p63, p3 * p64, p63, p3 * p65, 0, 0.01, 0)
  freq256:k = linseg:k(0, p3 * p80, 0, p3 * p81, p13, 1, p13)

  // from a11111111
  rand249:k = randi:k(randamp, 1, 0.249)
  a111111111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand249, 1)
  rand2490:k = randi:k(randamp, 1, 0.2491)
  a111111110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand2490, 1) // 2

  // from a11111110
  rand250:k = randi:k(randamp, 1, 0.250)
  a111111101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand250, 1)
  rand251:k = randi:k(randamp, 1, 0.251)
  a111111100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand251, 1) // 4

  // from a11111101
  rand252:k = randi:k(randamp, 1, 0.252)
  a111111011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand252, 1)
  rand253:k = randi:k(randamp, 1, 0.253)
  a111111010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand253, 1) // 6

  // from a11111100
  rand254:k = randi:k(randamp, 1, 0.254)
  a111111001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand254, 1)
  rand255:k = randi:k(randamp, 1, 0.255)
  a111111000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand255, 1) // 8

  a256a:a = a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

  // from a11111011
  rand256:k = randi:k(randamp, 1, 0.256)
  a111110111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand256, 1)
  rand257:k = randi:k(randamp, 1, 0.257)
  a111110110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand257, 1) // 10

  // from a11111010
  rand258:k = randi:k(randamp, 1, 0.258)
  a111110101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand258, 1)
  rand259:k = randi:k(randamp, 1, 0.259)
  a111110100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand259, 1) // 12

  // from a11111001
  rand260:k = randi:k(randamp, 1, 0.260)
  a111110011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand260, 1)
  rand261:k = randi:k(randamp, 1, 0.261)
  a111110010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand261, 1) // 14

  // from a11111000
  rand262:k = randi:k(randamp, 1, 0.262)
  a111110001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand262, 1)
  rand263:k = randi:k(randamp, 1, 0.263)
  a111110000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand263, 1) // 16

  a256b:a = a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

  // from a11110111
  rand264:k = randi:k(randamp, 1, 0.264)
  a111101111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand264, 1)
  rand265:k = randi:k(randamp, 1, 0.265)
  a111101110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand265, 1) // 18

  // from a11110110
  rand266:k = randi:k(randamp, 1, 0.266)
  a111101101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand266, 1)
  rand267:k = randi:k(randamp, 1, 0.267)
  a111101100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand267, 1) // 20

  // from a11110101
  rand268:k = randi:k(randamp, 1, 0.268)
  a111101011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand268, 1)
  rand269:k = randi:k(randamp, 1, 0.269)
  a111101010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand269, 1) // 22

  // from a11110100
  rand270:k = randi:k(randamp, 1, 0.270)
  a111101001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand270, 1)
  rand271:k = randi:k(randamp, 1, 0.271)
  a111101000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand271, 1) // 24

  a256c:a = a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

  // from a11110011
  rand272:k = randi:k(randamp, 1, 0.272)
  a111100111:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand272, 1)
  rand273:k = randi:k(randamp, 1, 0.273)
  a111100110:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand273, 1) // 26

  // from a11110010
  rand274:k = randi:k(randamp, 1, 0.274)
  a111100101:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand274, 1)
  rand275:k = randi:k(randamp, 1, 0.275)
  a111100100:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand275, 1) // 28

  // from a11110001
  rand276:k = randi:k(randamp, 1, 0.276)
  a111100011:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand276, 1)
  rand2760:k = randi:k(randamp, 1, 0.2760)
  a111100010:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand2760, 1) // 30

  // from a11110000
  rand277:k = randi:k(randamp, 1, 0.277)
  a111100001:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand277, 1)
  rand278:k = randi:k(randamp, 1, 0.278)
  a111100000:a = oscil:a(vol256, p5 + freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand278, 1) // 32

  a256d:a = a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

  // from a11101111
  rand279:k = randi:k(randamp, 1, 0.279)
  a111011111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand279, 1)
  rand280:k = randi:k(randamp, 1, 0.280)
  a111011110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand280, 1) // 34

  // from a11101110
  rand281:k = randi:k(randamp, 1, 0.281)
  a111011101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand281, 1)
  rand282:k = randi:k(randamp, 1, 0.282)
  a111011100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand282, 1) // 36

  // from a11101101
  rand283:k = randi:k(randamp, 1, 0.283)
  a111011011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand283, 1)
  rand284:k = randi:k(randamp, 1, 0.284)
  a111011010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand284, 1) // 38

  // from a11101100
  rand285:k = randi:k(randamp, 1, 0.285)
  a111011001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand285, 1)
  rand286:k = randi:k(randamp, 1, 0.286)
  a111011000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand286, 1) // 40

  a256e:a = a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

  // from a11101011
  rand287:k = randi:k(randamp, 1, 0.287)
  a111010111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand287, 1)
  rand288:k = randi:k(randamp, 1, 0.288)
  a111010110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand288, 1) // 42

  // from a11101010
  rand289:k = randi:k(randamp, 1, 0.289)
  a111010101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand289, 1)
  rand290:k = randi:k(randamp, 1, 0.290)
  a111010100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand290, 1) // 44

  // from a11101001
  rand291:k = randi:k(randamp, 1, 0.291)
  a111010011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand291, 1)
  rand292:k = randi:k(randamp, 1, 0.292)
  a111010010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand292, 1) // 46

  // from a11101000
  rand293:k = randi:k(randamp, 1, 0.293)
  a111010001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand293, 1)
  rand294:k = randi:k(randamp, 1, 0.294)
  a111010000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand294, 1) // 48

  a256f:a = a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

  // from a11100111
  rand295:k = randi:k(randamp, 1, 0.295)
  a111001111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand295, 1)
  rand296:k = randi:k(randamp, 1, 0.296)
  a111001110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand296, 1) // 50

  // from a11100110
  rand297:k = randi:k(randamp, 1, 0.297)
  a111001101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand297, 1)
  rand298:k = randi:k(randamp, 1, 0.298)
  a111001100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand298, 1) // 52

  // from a11100101
  rand299:k = randi:k(randamp, 1, 0.299)
  a111001011:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand299, 1)
  rand300:k = randi:k(randamp, 1, 0.300)
  a111001010:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand300, 1) // 54

  // from a11100100
  rand301:k = randi:k(randamp, 1, 0.301)
  a111001001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand301, 1)
  rand302:k = randi:k(randamp, 1, 0.302)
  a111001000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand302, 1) // 56

  a256g:a = a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

  // from a11100011
  rand303:k = randi:k(randamp, 1, 0.303)
  a111000111:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand303, 1)
  rand304:k = randi:k(randamp, 1, 0.305)
  a111000110:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand304, 1) // 58

  // from a11100010
  rand305:k = randi:k(randamp, 1, 0.305)
  a111000101:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand305, 1)
  rand306:k = randi:k(randamp, 1, 0.306)
  a111000100:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand306, 1) // 60

  // from a11100011
  rand307:k = randi:k(randamp, 1, 0.307)
  a111000111 = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand307, 1)
  rand308:k = randi:k(randamp, 1, 0.308)
  a111000110 = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand308, 1) // 62

  // from a11100000
  rand309:k = randi:k(randamp, 1, 0.309)
  a111000001:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand309, 1)
  rand310:k = randi:k(randamp, 1, 0.310)
  a111000000:a = oscil:a(vol256, p5 + freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand310, 1) // 64

  a256h:a = a111000111 + a111000110 + a111000101 + a111000100 + a111000111 + a111000110 + a111000001 + a111000000

  // from a11011111
  rand311:k = randi:k(randamp, 1, 0.311)
  a110111111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand311, 1)
  rand312:k = randi:k(randamp, 1, 0.312)
  a110111110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand312, 1) // 66

  // from a11011110
  rand313:k = randi:k(randamp, 1, 0.313)
  a110111101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand313, 1)
  rand314:k = randi:k(randamp, 1, 0.314)
  a110111100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand314, 1) // 68

  // from a11011101
  rand315:k = randi:k(randamp, 1, 0.315)
  a110111011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand315, 1)
  rand316:k = randi:k(randamp, 1, 0.316)
  a110111010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand316, 1) // 70

  // from a11011100
  rand317:k = randi:k(randamp, 1, 0.317)
  a110111001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand317, 1)
  rand318:k = randi:k(randamp, 1, 0.318)
  a110111000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand318, 1) // 72

  a256i:a = a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

  // from a11011011
  rand319:k = randi:k(randamp, 1, 0.319)
  a110110111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand319, 1)
  rand320:k = randi:k(randamp, 1, 0.320)
  a110110110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand320, 1) // 74

  // from a11011010
  rand321:k = randi:k(randamp, 1, 0.321)
  a110110101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand321, 1)
  rand322:k = randi:k(randamp, 1, 0.322)
  a110110100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand322, 1) // 76

  // from a11011001
  rand323:k = randi:k(randamp, 1, 0.323)
  a110110011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand323, 1)
  rand324:k = randi:k(randamp, 1, 0.324)
  a110110010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand324, 1) // 78

  // from a11011000
  rand325:k = randi:k(randamp, 1, 0.325)
  a110110001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand325, 1)
  rand326:k = randi:k(randamp, 1, 0.326)
  a110110000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand326, 1) // 80

  a256j:a = a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

  // from a11010111
  rand327:k = randi:k(randamp, 1, 0.327)
  a110101111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand327, 1)
  rand328:k = randi:k(randamp, 1, 0.328)
  a110101110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand328, 1) // 82

  // from a11010110
  rand329:k = randi:k(randamp, 1, 0.329)
  a110101101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand329, 1)
  rand330:k = randi:k(randamp, 1, 0.330)
  a110101100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand330, 1) // 84

  a256k:a = a110101111 + a110101110 + a110101101 + a110101100

  // from a11010101
  rand331:k = randi:k(randamp, 1, 0.331)
  a110101011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand331, 1)
  rand332:k = randi:k(randamp, 1, 0.332)
  a110101010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand332, 1) // 86

  // from a11010100
  rand333:k = randi:k(randamp, 1, 0.333)
  a110101001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand333, 1)
  rand334:k = randi:k(randamp, 1, 0.334)
  a110101000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand334, 1) // 88

  // from a11010011
  rand335:k = randi:k(randamp, 1, 0.335)
  a110100111:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand335, 1)
  rand336:k = randi:k(randamp, 1, 0.336)
  a110100110:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand336, 1) // 90

  // from a11010010
  rand337:k = randi:k(randamp, 1, 0.337)
  a110100101:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand337, 1)
  rand338:k = randi:k(randamp, 1, 0.338)
  a110100100:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand338, 1) // 92

  a256l:a = a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

  // from a11010001
  rand339:k = randi:k(randamp, 1, 0.339)
  a110100011:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand339, 1)
  rand341:k = randi:k(randamp, 1, 0.341)
  a110100010:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand341, 1) // 94

  // from a11010000
  rand342:k = randi:k(randamp, 1, 0.342)
  a110100001:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand342, 1)
  rand343:k = randi:k(randamp, 1, 0.343)
  a110100000:a = oscil:a(vol256, p5 + freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand343, 1) // 96

  // from a11001111
  rand344:k = randi:k(randamp, 1, 0.344)
  a110011111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand344, 1)
  rand345:k = randi:k(randamp, 1, 0.345)
  a110011110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand345, 1) // 98

  // from a11001110
  rand346:k = randi:k(randamp, 1, 0.346)
  a110011101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand346, 1)
  rand347:k = randi:k(randamp, 1, 0.347)
  a110011100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand347, 1) // 100

  a256m:a = a110100010 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

  // from a11001101
  rand348:k = randi:k(randamp, 1, 0.348)
  a110011011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand348, 1)
  rand349:k = randi:k(randamp, 1, 0.349)
  a110011010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand349, 1) // 102

  // from a11001100
  rand350:k = randi:k(randamp, 1, 0.350)
  a110011001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand350, 1)
  rand351:k = randi:k(randamp, 1, 0.351)
  a110011000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand351, 1) // 104

  // from a11001011
  rand352:k = randi:k(randamp, 1, 0.352)
  a110010111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand352, 1)
  rand353:k = randi:k(randamp, 1, 0.353)
  a110010110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand353, 1) // 106

  // from a11001010
  rand354:k = randi:k(randamp, 1, 0.354)
  a110010101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand354, 1)
  rand355:k = randi:k(randamp, 1, 0.355)
  a110010100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand355, 1) // 108

  a256n:a = a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

  // from a11001001
  rand356:k = randi:k(randamp, 1, 0.356)
  a110010011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand356, 1)
  rand357:k = randi:k(randamp, 1, 0.357)
  a110010010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand357, 1) // 110

  // from a11001000
  rand358:k = randi:k(randamp, 1, 0.358)
  a110010001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand358, 1)
  rand359:k = randi:k(randamp, 1, 0.359)
  a110010000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand359, 1) // 112

  // from a11000111
  rand360:k = randi:k(randamp, 1, 0.360)
  a110001111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand360, 1)
  rand361:k = randi:k(randamp, 1, 0.361)
  a110001110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand361, 1) // 114

  // from a11000110
  rand362:k = randi:k(randamp, 1, 0.362)
  a110001101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand362, 1)
  rand3633:k = randi:k(randamp, 1, 0.3633)
  a110001100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand3633, 1) // 116

  a256o:a = a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

  // from a11000101
  rand363:k = randi:k(randamp, 1, 0.363)
  a110001011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand363, 1)
  rand364:k = randi:k(randamp, 1, 0.364)
  a110001010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand364, 1) // 118

  // from a11000100
  rand365:k = randi:k(randamp, 1, 0.365)
  a110001001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand365, 1)
  rand366:k = randi:k(randamp, 1, 0.366)
  a110001000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand366, 1) // 120

  // from a11000011
  rand367:k = randi:k(randamp, 1, 0.367)
  a110000111:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand367, 1)
  rand368:k = randi:k(randamp, 1, 0.368)
  a110000110:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand368, 1) // 122

  // from a11000010
  rand369:k = randi:k(randamp, 1, 0.369)
  a110000101:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand369, 1)
  rand370:k = randi:k(randamp, 1, 0.370)
  a110000100:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand370, 1) // 124

  a256p:a = a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

  // from a11000001
  rand371:k = randi:k(randamp, 1, 0.371)
  a110000011:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand371, 1)
  rand372:k = randi:k(randamp, 1, 0.372)
  a110000010:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand372, 1) // 126

  // from a11000000
  rand373:k = randi:k(randamp, 1, 0.373)
  a110000001:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand373, 1)
  rand374:k = randi:k(randamp, 1, 0.374)
  a110000000:a = oscil:a(vol256, p5 + freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand374, 1) // 128

  // from a10111111
  rand375:k = randi:k(randamp, 1, 0.375)
  a101111111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand375, 1)
  rand376:k = randi:k(randamp, 1, 0.376)
  a101111110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand376, 1) // 130

  // from a10111110
  rand377:k = randi:k(randamp, 1, 0.377)
  a101111101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand377, 1)
  rand378:k = randi:k(randamp, 1, 0.378)
  a101111100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand378, 1) // 132

  a256q:a = a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

  // from a10111101
  rand379:k = randi:k(randamp, 1, 0.379)
  a101111011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand379, 1)
  rand380:k = randi:k(randamp, 1, 0.380)
  a101111010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand380, 1) // 134

  // from a10111100
  rand381:k = randi:k(randamp, 1, 0.381)
  a101111001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand381, 1)
  rand382:k = randi:k(randamp, 1, 0.382)
  a101111000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand382, 1) // 136

  // from a10111011
  rand383:k = randi:k(randamp, 1, 0.383)
  a101110111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand383, 1)
  rand384:k = randi:k(randamp, 1, 0.384)
  a101110110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand384, 1) // 138

  // from a10111010
  rand385:k = randi:k(randamp, 1, 0.385)
  a101110101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand385, 1)
  rand386:k = randi:k(randamp, 1, 0.386)
  a101110100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand386, 1) // 140

  a256r:a = a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

  // from a10111001
  rand387:k = randi:k(randamp, 1, 0.387)
  a101110011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand387, 1)
  rand388:k = randi:k(randamp, 1, 0.388)
  a101110010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand388, 1) // 142

  // from a10111000
  rand389:k = randi:k(randamp, 1, 0.389)
  a101110001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand389, 1)
  rand390:k = randi:k(randamp, 1, 0.390)
  a101110000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand390, 1) // 144

  // from a10110111
  rand391:k = randi:k(randamp, 1, 0.391)
  a101101111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand391, 1)
  rand392:k = randi:k(randamp, 1, 0.392)
  a101101110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand392, 1) // 146

  // from a10110110
  rand393:k = randi:k(randamp, 1, 0.393)
  a101101101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand393, 1)
  rand394:k = randi:k(randamp, 1, 0.394)
  a101101100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand394, 1) // 148

  a256s:a = a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

  // from a10110101
  rand395:k = randi:k(randamp, 1, 0.395)
  a101101011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand395, 1)
  rand396:k = randi:k(randamp, 1, 0.396)
  a101101010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand396, 1) // 150

  // from a10110100
  rand397:k = randi:k(randamp, 1, 0.397)
  a101101001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand397, 1)
  rand398:k = randi:k(randamp, 1, 0.398)
  a101101000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand398, 1) // 152

  // from a10110011
  rand399:k = randi:k(randamp, 1, 0.399)
  a101100111:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand399, 1)
  rand400:k = randi:k(randamp, 1, 0.400)
  a101100110:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand400, 1) // 154

  // from a10110010
  rand401:k = randi:k(randamp, 1, 0.401)
  a101100101:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand401, 1)
  rand402:k = randi:k(randamp, 1, 0.402)
  a101100100:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand402, 1) // 156

  a256t:a = a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

  // from a10110001
  rand403:k = randi:k(randamp, 1, 0.403)
  a101100011:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand403, 1)
  rand404:k = randi:k(randamp, 1, 0.404)
  a101100010:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand404, 1) // 158

  // from a10110000
  rand405:k = randi:k(randamp, 1, 0.405)
  a101100001:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand405, 1)
  rand406:k = randi:k(randamp, 1, 0.406)
  a101100000:a = oscil:a(vol256, p5 - freq2 + freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand406, 1) // 160

  // from a10101111
  rand407:k = randi:k(randamp, 1, 0.407)
  a101011111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand407, 1)
  rand408:k = randi:k(randamp, 1, 0.408)
  a101011110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand408, 1) // 162

  // from a10101110
  rand409:k = randi:k(randamp, 1, 0.409)
  a101011101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand409, 1)
  rand410:k = randi:k(randamp, 1, 0.410)
  a101011100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand410, 1) // 164

  a256u:a = a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

  // from a10101101
  rand411:k = randi:k(randamp, 1, 0.411)
  a101011011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand411, 1)
  rand412:k = randi:k(randamp, 1, 0.412)
  a101011010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand412, 1) // 166

  // from a10101100
  rand413:k = randi:k(randamp, 1, 0.413)
  a101011001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand413, 1)
  rand414:k = randi:k(randamp, 1, 0.414)
  a101011000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand414, 1) // 168

  // from a10101011
  rand415:k = randi:k(randamp, 1, 0.415)
  a101010111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand415, 1)
  rand416:k = randi:k(randamp, 1, 0.416)
  a101010110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand416, 1) // 170

  // from a10101010
  rand417:k = randi:k(randamp, 1, 0.417)
  a101010101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand417, 1)
  rand418:k = randi:k(randamp, 1, 0.418)
  a101010100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand418, 1) // 172

  a256v:a = a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

  // from a10101001
  rand419:k = randi:k(randamp, 1, 0.419)
  a101010011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand419, 1)
  rand420:k = randi:k(randamp, 1, 0.420)
  a101010010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand420, 1) // 174

  // from a10101000
  rand421:k = randi:k(randamp, 1, 0.421)
  a101010001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand421, 1)
  rand423:k = randi:k(randamp, 1, 0.423)
  a101010000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand423, 1) // 176

  // from a10100111
  rand424:k = randi:k(randamp, 1, 0.424)
  a101001111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand424, 1)
  rand425:k = randi:k(randamp, 1, 0.425)
  a101001110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand425, 1) // 178

  // from a10100110
  rand426:k = randi:k(randamp, 1, 0.426)
  a101001101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand426, 1)
  rand427:k = randi:k(randamp, 1, 0.427)
  a101001100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand427, 1) // 180

  a256w:a = a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

  // from a10100101
  rand428:k = randi:k(randamp, 1, 0.428)
  a101001011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand428, 1)
  rand429:k = randi:k(randamp, 1, 0.429)
  a101001010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand429, 1) // 182

  // from a10100100
  rand430:k = randi:k(randamp, 1, 0.430)
  a101001001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand430, 1)
  rand431:k = randi:k(randamp, 1, 0.431)
  a101001000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand431, 1) // 184

  // from a10100011
  rand432:k = randi:k(randamp, 1, 0.432)
  a101000111:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand432, 1)
  rand433:k = randi:k(randamp, 1, 0.433)
  a101000110:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand433, 1) // 186

  // from a10100010
  rand434:k = randi:k(randamp, 1, 0.434)
  a101000101:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand434, 1)
  rand435:k = randi:k(randamp, 1, 0.435)
  a101000100:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand435, 1) // 188

  a256x:a = a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

  // from a10100001
  rand436:k = randi:k(randamp, 1, 0.436)
  a101000011:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand436, 1)
  rand437:k = randi:k(randamp, 1, 0.437)
  a101000010:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand437, 1) // 190

  // from a10100000
  rand438:k = randi:k(randamp, 1, 0.438)
  a101000001:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand438, 1)
  rand439:k = randi:k(randamp, 1, 0.439)
  a101000000:a = oscil:a(vol256, p5 - freq2 + freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand439, 1) // 192

  // from a10011111
  rand440:k = randi:k(randamp, 1, 0.440)
  a100111111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand440, 1)
  rand441:k = randi:k(randamp, 1, 0.441)
  a100111110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand441, 1) // 194

  // from a10011110
  rand442:k = randi:k(randamp, 1, 0.442)
  a100111101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand442, 1)
  rand443:k = randi:k(randamp, 1, 0.443)
  a100111100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand443, 1) // 196

  a256y:a = a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

  // from a10011101
  rand444:k = randi:k(randamp, 1, 0.444)
  a100111011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand444, 1)
  rand4444:k = randi:k(randamp, 1, 0.4444)
  a100111010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand4444, 1) // 198

  // from a10011100
  rand445:k = randi:k(randamp, 1, 0.445)
  a100111001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand445, 1)
  rand446:k = randi:k(randamp, 1, 0.446)
  a100111000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand446, 1) // 200

  // from a10011011
  rand447:k = randi:k(randamp, 1, 0.447)
  a100110111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand447, 1)
  rand448:k = randi:k(randamp, 1, 0.448)
  a100110110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand448, 1) // 202

  // from a10011010
  rand449:k = randi:k(randamp, 1, 0.449)
  a100110101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand449, 1)
  rand450:k = randi:k(randamp, 1, 0.450)
  a100110100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand450, 1) // 204

  a256z:a = a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

  // from a10011001
  rand451:k = randi:k(randamp, 1, 0.451)
  a100110011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand451, 1)
  rand452:k = randi:k(randamp, 1, 0.452)
  a100110010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand452, 1) // 206

  // from a10011000
  rand453:k = randi:k(randamp, 1, 0.453)
  a100110001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand453, 1)
  rand454:k = randi:k(randamp, 1, 0.454)
  a100110000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand454, 1) // 208

  // from a10010111
  rand455:k = randi:k(randamp, 1, 0.455)
  a100101111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand455, 1)
  rand456:k = randi:k(randamp, 1, 0.456)
  a100101110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand456, 1) // 210

  // from a10010110
  rand457:k = randi:k(randamp, 1, 0.457)
  a100101101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand457, 1)
  rand458:k = randi:k(randamp, 1, 0.458)
  a100101100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand458, 1) // 212

  a256a2:a = a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

  // from a10010101
  rand459:k = randi:k(randamp, 1, 0.459)
  a100101011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand459, 1)
  rand460:k = randi:k(randamp, 1, 0.460)
  a100101010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand460, 1) // 214

  // from a10010100
  rand461:k = randi:k(randamp, 1, 0.461)
  a100101001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand461, 1)
  rand462:k = randi:k(randamp, 1, 0.462)
  a100101000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand462, 1) // 216

  // from a10010011
  rand463:k = randi:k(randamp, 1, 0.463)
  a100100111:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand463, 1)
  rand464:k = randi:k(randamp, 1, 0.464)
  a100100110:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand464, 1) // 218

  // from a10010010
  rand465:k = randi:k(randamp, 1, 0.465)
  a100100101:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand465, 1)
  rand466:k = randi:k(randamp, 1, 0.466)
  a100100100:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand466, 1) // 220

  a256b2:a = a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

  // from a10010001
  rand467:k = randi:k(randamp, 1, 0.467)
  a100100011:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand467, 1)
  rand468:k = randi:k(randamp, 1, 0.468)
  a100100010:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand468, 1) // 222

  // from a10010000
  rand469:k = randi:k(randamp, 1, 0.469)
  a100100001:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand469, 1)
  rand470:k = randi:k(randamp, 1, 0.470)
  a100100000:a = oscil:a(vol256, p5 - freq2 - freq4 + freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand470, 1) // 224

  // from a10001111
  rand471:k = randi:k(randamp, 1, 0.471)
  a100011111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 + freq256 + rand471, 1)
  rand472:k = randi:k(randamp, 1, 0.472)
  a100011110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 + freq128 - freq256 + rand472, 1) // 226

  // from a10001110
  rand473:k = randi:k(randamp, 1, 0.473)
  a100011101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 + freq256 + rand473, 1)
  rand474:k = randi:k(randamp, 1, 0.474)
  a100011100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 + freq64 - freq128 - freq256 + rand474, 1) // 228

  a256c2:a = a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

  // from a10001101
  rand475:k = randi:k(randamp, 1, 0.475)
  a100011011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 + freq256 + rand475, 1)
  rand476:k = randi:k(randamp, 1, 0.476)
  a100011010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 + freq128 - freq256 + rand476, 1) // 230

  // from a10001100
  rand477:k = randi:k(randamp, 1, 0.477)
  a100011001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 + freq256 + rand477, 1)
  rand478:k = randi:k(randamp, 1, 0.478)
  a100011000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 + freq32 - freq64 - freq128 - freq256 + rand478, 1) // 232

  // from a10001011
  rand479:k = randi:k(randamp, 1, 0.479)
  a100010111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 + freq256 + rand479, 1)
  rand480:k = randi:k(randamp, 1, 0.480)
  a100010110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 + freq128 - freq256 + rand480, 1) // 234

  // from a10001010
  rand481:k = randi:k(randamp, 1, 0.481)
  a100010101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 + freq256 + rand481, 1)
  rand482:k = randi:k(randamp, 1, 0.482)
  a100010100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 + freq64 - freq128 - freq256 + rand482, 1) // 236

  a256d2:a = a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

  // from a10001001
  rand483:k = randi:k(randamp, 1, 0.483)
  a100010011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 + freq256 + rand483, 1)
  rand484:k = randi:k(randamp, 1, 0.484)
  a100010010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 + freq128 - freq256 + rand484, 1) // 238

  // from a10001000
  rand485:k = randi:k(randamp, 1, 0.485)
  a100010001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 + freq256 + rand485, 1)
  rand486:k = randi:k(randamp, 1, 0.486)
  a100010000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 + freq16 - freq32 - freq64 - freq128 - freq256 + rand486, 1) // 240

  // from a10000111
  rand487:k = randi:k(randamp, 1, 0.487)
  a100001111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 + freq256 + rand487, 1)
  rand488:k = randi:k(randamp, 1, 0.488)
  a100001110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 + freq128 - freq256 + rand488, 1) // 242

  // from a10000110
  rand489:k = randi:k(randamp, 1, 0.489)
  a100001101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 + freq256 + rand489, 1)
  rand490:k = randi:k(randamp, 1, 0.490)
  a100001100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 + freq64 - freq128 - freq256 + rand490, 1) // 244

  a256e2:a = a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

  // from a10000101
  rand491:k = randi:k(randamp, 1, 0.491)
  a100001011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 + freq256 + rand491, 1)
  rand492:k = randi:k(randamp, 1, 0.492)
  a100001010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 + freq128 - freq256 + rand492, 1) // 246

  // from a10000100
  rand493:k = randi:k(randamp, 1, 0.493)
  a100001001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 + freq256 + rand493, 1)
  rand494:k = randi:k(randamp, 1, 0.494)
  a100001000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 + freq32 - freq64 - freq128 - freq256 + rand494, 1) // 248

  // from a10000011
  rand495:k = randi:k(randamp, 1, 0.495)
  a100000111:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 + freq256 + rand495, 1)
  rand496:k = randi:k(randamp, 1, 0.496)
  a100000110:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 + freq128 - freq256 + rand496, 1) // 250

  // from a10000010
  rand497:k = randi:k(randamp, 1, 0.497)
  a100000101:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 + freq256 + rand497, 1)
  rand498:k = randi:k(randamp, 1, 0.498)
  a100000100:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 + freq64 - freq128 - freq256 + rand498, 1) // 252

  a256f2:a = a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

  // from a10000001
  rand499:k = randi:k(randamp, 1, 0.499)
  a100000011:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 + freq256 + rand499, 1)
  rand500:k = randi:k(randamp, 1, 0.500)
  a100000010:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 + freq128 - freq256 + rand500, 1) // 254

  // from a10000000
  rand501:k = randi:k(randamp, 1, 0.501)
  a100000001:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 + freq256 + rand501, 1)
  rand502:k = randi:k(randamp, 1, 0.502)
  a100000000:a = oscil:a(vol256, p5 - freq2 - freq4 - freq8 - freq16 - freq32 - freq64 - freq128 - freq256 + rand502, 1) // 256

  a256g2:a = a100000011 + a100000010 + a100000001 + a100000000

  a3:a = a1 + a11 + a10
  vol3:k = linseg:k(p89, p3 * p90, p91, p3 * p92, p93, p3 * p94, p93)

  a7:a = a111 + a110 + a101 + a100
  vol7:k = linseg:k(p95, p3 * p96, p97, p3 * p98, p99, p3 * p100, p99)

  a8:a = a1111 + a1110 + a1101 + a1100 + a1011 + a1010 + a1001 + a1000
  vol8 = linseg:k(p101, p3 * p102, p103, p3 * p104, p105, p3 * p106, p105)

  a16a:a = a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000
  a16b:a = a10111 + a10110 + a10101 + a10100 + a10011 + a10010 + a10001 + a10000
  vol16 = linseg:k(p107, p3 * p108, p109, p3 * p110, p111, p3 * p112, p111)

  a32:a = a32a + a32b + a32c + a32d
  vol32 = linseg:k(p113, p3 * p114, p115, p3 * p116, p117, p3 * p118, p117)

  a64:a = a64a + a64b + a64c + a64d + a64e + a64f + a64g + a64h
  vol64 = linseg:k(p119, p3 * p120, p121, p3 * p122, p123, p3 * p124, p123)

  a128F:a = a128a + a128b + a128c + a128d + a128e + a128f + a128g + a128h
  a128S:a = a128i + a128j + a128k + a128l + a128m + a128n + a128o + a128p
  a128:a = a128S + a128F
  vol128 = linseg:k(p125, p3 * p126, p127, p3 * p128, p129, p3 * p130, p129)

  a256:a = a256a + a256b + a256c + a256d + a256e + a256f + a256g + a256h + a256i
  a256ss:a = a256j + a256k + a256l + a256m + a256n + a256o + a256p + a256q + a256r + a256s + a256t + a256u + a256v
  a256sss:a = a256w + a256x + a256y + a256z + a256a2 + a256b2 + a256c2 + a256d2 + a256g2

  a256fff:a = a256 + a256ss + a256sss
  vol256 = linseg:k(p131, p3 * p132, p133, p3 * p134, p135, p3 * p136, p135)

  af:a = a3 * vol3 + a7 * vol7 + a8 * vol8 + a16a * vol16 + a16b * vol16 + a32 * vol32 + a64 * vol64 + a128 * vol128 + a256fff * vol256

  // overall volume

  overall:k = linseg:k(0, p137, 1, 0.1, 1)                // <----------p137 is not relative time, not p3*whatever fraction, but seconds

  outs ((af * overall * p138 * 0.5) / 6425)*0.06, ((af * overall * p139 * 0.5) / 6425)*0.06

  // garvb   =      garvb + af*koverall*.2
endin

instr 4

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
  // Vibrato

  note:i = p9
  vibdepth:k = linseg:k(0, 1, 1, p3 - 1, 0)
  vib:k = oscil:k(0.006 * note, 5, 1)
  // kvibdepth
  // rand's vibrato

  rand1:k = randi:k(0.006 * note, 14, p4 * 0.001)
  rand2:k = randi:k(0.006 * note, 1.6, p4 * 0.002)
  rand3:k = randi:k(0.006 * note, 125)
  vibrand:k = rand1 + rand2 + rand3

  kvibrato:k = vib + vibrand
  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  // band  formant modulator

  band:k = linseg:k(p21, 0.01, p21, p3 * p22, p23, p3 * p24, p25, p3 * p26, p25)

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  ris:k = p32 * 0.5
  dec:k = p32 * 0.5

  // ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
  var1:k = randi:k(p9 * 0.01, p15, 0.01)
  ar1:a = fof(ampdb(p4), p9 + kvibrato, p16, 0, band * p27, ris, p32, dec, 500, 1, 2, p3, 0)
  var2:k = randi:k(p10 * 0.01, p15, 0.02)
  ar2:a = fof(ampdb(p5), p10 + kvibrato, p17, 0, band * p28, ris, p32, dec, 500, 1, 2, p3, 0)
  var3:k = randi:k(p11 * 0.01, p15, 0.03)
  ar3:a = fof(ampdb(p6), p11 + kvibrato, p18, 0, band * p29, ris, p32, dec, 500, 1, 2, p3, 0)
  var4:k = randi:k(p12 * 0.01, p15, 0.04)
  ar4:a = fof(ampdb(p7), p12 + kvibrato, p19, 0, band * p30, ris, p32, dec, 500, 1, 2, p3, 0)
  var4 = randi:k(p13 * 0.01, p15, 0.05)
  ar5:a = fof(ampdb(p8), p13 + kvibrato, p20, 0, band * p31, ris, p32, dec, 500, 1, 2, p3, 0)

  arf:a = ar1 + ar2 + ar3 + ar4 + ar5
  volf:k = linseg:k(0, p3 * p34, 1, p3 - (2 * p3 * p34), 1, p3 * p34, 0)
  // panning
  panright:a = p33
  panleft:a = 1 - p33
  // general volume

  outs ((arf * volf * panleft) / 6425)*0.06, ((arf * volf * panright) / 6425)*0.06

  // reverb modulator
  klinseg:k = linseg:k(1, p3 * 0.5, 1, p3 * 0.5, 0.01)
  ga1 = ga1 + arf * volf * panleft * 0.1                  // *klinseg
  ga2 = ga2 + arf * volf * panright * 0.1                 // *klinseg
endin

instr 5

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
  // Vibrato

  note:i = p9
  vibdepth:k = linseg:k(0, 1, 1, p3 - 1, 0)
  vib:k = oscil:k(0.006 * note, 5, 1)
  // kvibdepth
  // rand's vibrato

  rand1:k = randi:k(0.006 * note, 14, p4 * 0.001)
  rand2:k = randi:k(0.006 * note, 1.6, p4 * 0.002)
  rand3:k = randi:k(0.006 * note, 125)
  vibrand:k = rand1 + rand2 + rand3

  kvibrato:k = vib + vibrand
  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  // band  formant modulator

  band:k = linseg:k(p21, 0.01, p21, p3 * p22, p23, p3 * p24, p25, p3 * p26, p25)

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  ris:k = p32 * 0.5
  dec:k = p32 * 0.5

  // ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
  var1:k = randi:k(p9 * 0.01, p15, 0.01)
  ar1:a = fof(ampdb(p4), p9 + kvibrato, p16, 0, band * p27, ris, p32, dec, 500, 1, 2, p3, 0)
  var2:k = randi:k(p10 * 0.01, p15, 0.02)
  ar2:a = fof(ampdb(p5), p10 + kvibrato, p17, 0, band * p28, ris, p32, dec, 500, 1, 2, p3, 0)
  var3:k = randi:k(p11 * 0.01, p15, 0.03)
  ar3:a = fof(ampdb(p6), p11 + kvibrato, p18, 0, band * p29, ris, p32, dec, 500, 1, 2, p3, 0)
  var4:k = randi:k(p12 * 0.01, p15, 0.04)
  ar4:a = fof(ampdb(p7), p12 + kvibrato, p19, 0, band * p30, ris, p32, dec, 500, 1, 2, p3, 0)
  var4 = randi:k(p13 * 0.01, p15, 0.05)
  ar5:a = fof(ampdb(p8), p13 + kvibrato, p20, 0, band * p31, ris, p32, dec, 500, 1, 2, p3, 0)

  arf:a = ar1 + ar2 + ar3 + ar4 + ar5
  volf:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.5, 1, p3 * 0.4, 0)
  outs ((arf * volf) / 6425)*0.06, ((arf * volf) / 6425)*0.06

  // ga1  = ga1

endin

instr 6

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
  // Vibrato

  note:i = p9
  vibdepth:k = linseg:k(0, 1, 1, p3 - 1, 0)
  vib:k = oscil:k(0.006 * note, 5, 1)
  // kvibdepth
  // rand's vibrato

  rand1:k = randi:k(0.006 * note, 14, p4 * 0.001)
  rand2:k = randi:k(0.006 * note, 1.6, p4 * 0.002)
  rand3:k = randi:k(0.006 * note, 125)
  vibrand:k = rand1 + rand2 + rand3

  kvibrato:k = vib + vibrand
  vibratomod:k = linseg:k(1, p3 * 0.4, 1, p3 * 0.2, 1, p3 * 0.4, 0)

  vibf:k = kvibrato                                       // *kvibratomod ;amplitude vibrato modulator
  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  // band  formant modulator

  band:k = linseg:k(p21, 0.01, p21, p3 * p22, p23, p3 * p24, p25, p3 * p26, p25)

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

  ris:k = p32 * 0.5
  dec:k = p32 * 0.5

  // xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
  // Volume modulator
  mod:k = expseg:k(1, p3 * 0.1, 1, p3 * 0.5, 0.01, p3 * 0.2, 0.01)
  modmain:k = expseg:k(1, p3 * 0.1, 1, p3 * 0.6, 0.15, p3 * 0.3, 0.05)
  // ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
  var1:k = randi:k(p9 * 0.01, p15, 0.01)
  ar1:a = fof(ampdb(p4) * mod, p9 + vibf, p16, 0, band * p27, ris, p32, dec, 500, 1, 2, p3, 0)
  var2:k = randi:k(p10 * 0.01, p15, 0.02)
  ar2:a = fof(ampdb(p5) * modmain, p10 + vibf, p17, 0, band * p28, ris, p32, dec, 500, 1, 2, p3, 0)
  var3:k = randi:k(p11 * 0.01, p15, 0.03)
  ar3:a = fof(ampdb(p6) * mod, p11 + vibf, p18, 0, band * p29, ris, p32, dec, 500, 1, 2, p3, 0)
  var4:k = randi:k(p12 * 0.01, p15, 0.04)
  ar4:a = fof(ampdb(p7) * mod, p12 + vibf, p19, 0, band * p30, ris, p32, dec, 500, 1, 2, p3, 0)
  var4 = randi:k(p13 * 0.01, p15, 0.05)
  ar5:a = fof(ampdb(p8) * mod, p13 + vibf, p20, 0, band * p31, ris, p32, dec, 500, 1, 2, p3, 0)

  arf:a = ar1 + ar2 + ar3 + ar4 + ar5
  volf:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.8, 1, p3 * 0.1, 0)
  outs ((arf * volf) / 6425)*0.06, ((arf * volf) / 6425)*0.06

  // ga1  = ga1

endin

instr 10                                                  // no usar expseg en cantidad de armonicos!!!!!!!!!!!!!!!!!
  amp:a = expseg:a(10, p3 * 0.3, p10, p3 * 0.1, p11, p3 * 0.2, p12, p3 * 0.2, p13, p3 * 0.19, p14, p3 * 0.01, 1) // amplitude envelope

  fundenv:k = p4                                          // fund env
  fundrand:k = randi:k(p16, p16, p16 * 0.01)
  quanthar:k = p5                                         // quantity of harmonics
  position:k = p6
  bright:k = 1                                            // linseg p7,p3/2,p8,p3/2,p9
  a1:a = gbuzz(amp, fundenv + fundrand, quanthar, position, bright, 3)

  filter:a = butterlp(a1, p6 * 50)
  afilter2:a = butterlp(filter, p6 * 50)
  filter3:a = butterlp(afilter2, p6 * 50)

  filter4:a = butterhp(filter3, 25)
  filter5:a = butterhp(filter4, 25)
  filter6:a = butterhp(filter5, 25)
  // overal volume
  // klinseg
  fvol:k = linseg:k(1, 50, 1, 10, 0)
  outs ((filter6 * fvol) / 6425)*0.06, ((filter6 * fvol) / 6425)*0.06

endin

instr 99

  sig:a = nreverb(grvb + ga1, 2, 1)
  sig = dcblock(sig)

  filter:a = butterlp(sig, 2100)
  filter1:a = butterlp(sig, 4200)
  afilter2:a = butterlp(filter1, 4200)
  filter3:a = butterlp(afilter2, 4200)
  filter4:a = butterlp(filter3, 4200)
  filter5:a = butterlp(filter4, 4200)
  filter6:a = butterlp(filter5, 4200)
  filter7:a = butterlp(filter6, 4200)
  filter8:a = butterlp(filter7, 4200)
  filter9:a = butterlp(filter8, 4200)
  filter10:a = butterlp(filter9, 4200)
  filter11:a = butterlp(filter10, 4200)
  filter12:a = butterlp(filter11, 4200)
  filter13:a = butterlp(filter12, 4200)
  filter14:a = butterlp(filter13, 4200)
  filter15:a = butterlp(filter14, 4200)
  filter16:a = butterlp(filter15, 4200)
  filter17:a = butterlp(filter16, 4200)
  grvb = 0
  // volume
  klinseg:k = linseg:k(0, 20, 1, 1, 1)
  outs ((filter17 * klinseg) / 6425)*0.06, ((filter17 * klinseg) / 6425)*0.06
endin

instr 100

  sig:a = nreverb(grvb2 + ga2, 2, 1)
  sig = dcblock(sig)

  filter:a = butterlp(sig, 2100)
  filter1:a = butterlp(sig, 2100)
  afilter2:a = butterlp(filter1, 4200)
  filter3:a = butterlp(afilter2, 4200)
  filter4:a = butterlp(filter3, 4200)
  filter5:a = butterlp(filter4, 4200)
  filter6:a = butterlp(filter5, 4200)
  filter7:a = butterlp(filter6, 4200)
  filter8:a = butterlp(filter7, 4200)
  filter9:a = butterlp(filter8, 4200)
  filter10:a = butterlp(filter9, 4200)
  filter11:a = butterlp(filter10, 4200)
  filter12:a = butterlp(filter11, 4200)
  filter13:a = butterlp(filter12, 4200)
  filter14:a = butterlp(filter13, 4200)
  filter15:a = butterlp(filter14, 4200)
  filter16:a = butterlp(filter15, 4200)
  filter17:a = butterlp(filter16, 4200)
  klinseg:k = linseg:k(0, 20, 1, 1, 1)

  outs ((filter17 * klinseg) / 6425)*0.06, ((filter17 * klinseg) / 6425)*0.06
  grvb2 = 0
endin

instr 45
endin
</CsInstruments>
<CsScore>
// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
// rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
//      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256

i 1 0 100 50 900 100 100.1 99 100.5 99.5 100.75 99.75 100.25 .0166 500 .9504 .033 .05 0 .01 400 .87
    .03 .15 0 .025 300 .7917 .0333 .23 0 .02 250 0.717 .033 .31 0 .02 200 .637 .033 .38 0 .02 100
    .567 .0333 .45 0 .02 60 .43 .1 .52 0 .02 60 .36 .1 .59 0 .02 40 .29 .1 .05 0.1666 .19 .05 .23
    .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 1 1 1 1 1 1 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4
    1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 0 1 0

i 2 60 60 50 1700 25.2 25.1 25.3 25.5 24.5 24.75 24.75 24.25 .0166 500 .9504 .033 .05 0 .05 400 .87
    .03 .15 0 .025 300 .7917 .0333 .23 0 .02 250 0.717 .033 .31 0 .02 100 .637 .033 .38 0 .02 50
    .567 .0333 .45 0 .02 40 .43 .1 .52 0 .02 40 .36 .1 .59 0 .02 40 .29 .1 .05 .0833 .15 .05 .23 .05
    .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 1 .25 1 .5 0 .25 0 .1 .165 1 .1 1 .735 1 .2 1 .1 1 1 1
    .3 1 .1 1 1 1 .4 1 .1 1 1 1 .5 1 .1 1 1 1 .58 1 .1 1 1 1 .6 1 .1 1 1 1 1 1 .1 1 1 .001 1 0
i 2 80 40 50 400 50 51 49 50.5 49.5 50.75 50.75 50.25 .01 500 .9504 .033 .075 0 .1 400 .795 .03 .19
    0 .1 300 .6777 .0333 .23 0 .1 250 0.6367 .033 .35 0 .1 200 .5167 .033 .47 0 .1 150 .567 .0333
    .59 0 .1 120 .277 .033 .71 0 .1 100 .16 .03 .83 0 .1 80 .037 .1 .075 .1666 .15 .05 .23 .05 .31
    .05 .38 .05 .45 .05 .52 .05 .59 .05 1 .25 2 .5 0 .25 0 .1 .165 1 .1 1 .735 1 .2 1 .1 1 1 1 .3 1
    .1 1 1 1 .4 1 .1 1 1 1 .5 1 .1 1 1 1 .58 1 .1 1 1 1 .6 1 .1 1 1 1 1 1 .1 1 1 .001 0 1

// instr 4 ;bass
// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35
// |volume |freq | | |formant freq |band formant modulator |width band formant |g.size |pann. |vol.attack
i 4 117 12 60. 63. 62. 61. 61 50.5 50.6 50.7 50.9 50.4 1. 5. 200. 250. 300. 350. 400. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1 .1
i 4 117 12 60  59  58  58  58 50.4 50.3 50.8 51   50.3 1. 5. 450. 500. 550. 600. 650. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1 .11
i 4 123 11 60  63  57  58  58 52   56   54.8 53   51.3 1. 5. 300. 300. 320. 400. 400. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1 .12
i 4 123 11 60  63  57  58  58 52   56   54.8 55   51.3 1. 5. 450. 400. 580. 600. 700. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1 .13
i 4 126 10 60  60  50  50  50 54   58.3 56.8 57.6 53.3 1. 5. 350. 400. 340. 400. 400. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1
i 4 126 10 60  63  50  52  53 54   58.3 56.8 57.6 53.3 1. 5. 450. 300. 630. 650. 800. 1 .33 1 .34 1
    .33 50. 50. 50. 50. 50. 0.02 1 .14

i 4 128.5 9 65 58 50. 50. 52. 56 60.3 58 59. 55. 1. 5. 400. 370. 500. 550. 600. 1 .33 1 .34 1 .33
    50. 50. 50. 50. 50. 0.02 1 .16

i 4 132.5 8 65 54. 50. 50. 50. 58 62. 60 61. 58. 1. 5. 400. 400. 550. 600. 620. 1 .33 1 .34 1 .33
    50. 50. 50. 50. 50. 0.02 1 .18

i 4 137 6 60. 54. 50. 50. 50. 60 64. 62 63. 61. 1. 5. 400. 400. 600. 620. 640. 1 .33 1 .34 1 .33 50.
    50. 50. 50. 50. 0.02 1 .2

i 4 141   6   60. 54. 50. 50. 50. 62. 66  64. 65  64. 1. 5. 400. 400. 600. 630. 650. 1   .33 1 .34 1
    .33 50. 50. 50. 50. 47. 0.02 1   .2
i 4 145   5   57  46  46  46. 46. 64  68. 66. 67. 67. 1. 5. 400. 430. 610. 640. 670. 1   .33 1 .34 1
    .33 50. 52. 50. 50. 42. 0.02 .97 .2
i 4 148.5 4.5 60  55  50  50  50  66. 70  68  69. 71. 1. 5. 400. 470. 620. 650. 690. 1   .33 1 .34 1
    .33 50. 54. 50. 50. 38. 0.02 .94 .2
i 4 152.5 4.9 58. 50  50  50  50  68  72. 70  71. 74  1. 5. 400. 500. 630. 660. 710. 1   .33 1 .34
    1.5 .33 50. 55. 50. 50. 33. 0.02 .91 .2
i 4 157   5.4 50  47  46  46  42  70  74. 72. 73. 78. 1. 5. 400. 530. 640. 670. 730. 1.5 .33 2 .34 2
    .33 50. 57. 50. 50. 30. 0.02 .88 .2
i 4 161   6.5 50  42  42  42  42  72. 76. 74. 75  81  1. 5. 400. 570. 650. 680. 750. 2   .33 2 .34 2
    .33 50. 60. 50. 50. 29. 0.02 .85 .2
i 4 167.5 4.9 50  43  40  40  40  74  78. 76  77. 84. 1. 5. 410. 600. 660. 700. 770. 2   .33 2 .34
    1.5 .33 50. 65. 50. 50. 26. 0.02 .82 .2
i 4 169   4.5 55. 43  45. 45  45. 76  80. 78. 79. 86. 1. 5. 420. 630. 680. 720. 790. 1.5 .33 1 .34 1
    .33 50. 70. 50. 50. 22. 0.02 .79 .2

i 4 172.7 5.5 59. 54. 50. 50. 49. 78. 82. 79  77  87. 1. 5. 430. 660. 700.  750.  800.  1 .33 1 .01
    1 .01 50. 70. 50. 50. 22. 0.02 .76 .2
i 4 177   5.2 58. 54. 50. 50. 47. 80. 84. 79  78  89. 1. 5. 460. 670. 1000. 1100. 1200. 1 .33 1 .01
    1 .01 70. 70. 40. 40. 16. 0.02 .73 .2
i 4 181   5.9 57. 54. 50. 49. 45. 80. 86. 79  79. 91. 1. 5. 490. 700. 1300. 1500. 1600. 1 .33 1 .01
    1 .01 75. 70. 35. 35. 14. 0.02 .70 .2
i 4 186.7 4.2 56. 53. 50. 49. 43. 80. 88. 80. 80  93. 1. 5. 520. 800. 1600. 1750. 1800. 1 .33 1 .01
    1 .01 85. 70. 30. 30. 13. 0.02 .67 .2
i 4 190.4 4.5 55. 52. 50. 49. 40. 80. 90. 81. 82. 95. 1. 5. 550. 900. 1900. 2000. 2200. 1 .33 1 .01
    1 .01 95. 70. 26. 25. 12. 0.02 .64 .2

i 4 193.9 4.4 54. 50. 49. 48  36  90.   95.   91.   92.   97.   1. 5. 570. 1000. 2100. 2300. 2500. 1
    .33 1 .01 1 .01 97.  70. 22. 15. 11. 0.02 .61 .2
i 4 197.9 4.9 53. 49. 48. 47. 35. 100.  100.  100.  100.  100.  1. 5. 600. 1040. 2250. 2450. 2750. 1
    .33 1 .01 1 .01 100. 70. 20. 10. 10. 0.02 .58 .2
i 4 202.4 4.4 52. 48. 47. 46. 34  112.5 112.5 112.5 112.5 112.5 1. 5. 675. 1170. 2531. 2756. 3093. 1
    .33 1 .01 1 .01 100. 70. 20. 10. 10. 0.02 .55 .2
i 4 206.4 5.9 51. 47. 46. 45  33. 120.  120.  120.  120.  120.  1. 5. 720. 1248. 2700. 2940. 3300. 1
    .33 1 .01 1 .01 100. 70. 20. 10. 10. 0.02 .52 .2
i 4 211.9 13  50. 46. 45. 44  32. 133.  133.  133.  133.  133.  1. 5. 800. 1346. 3000. 3265. 3665. 1
    .33 1 .01 1 .01 100. 70. 20. 10. 10. 0.02 .50 .2

// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26
// :soprano
i 4 117 4.4 67. 56. 52. 52  52  25.5 26   26.75 27    27.25 1. 5. 1700. 1725. 1750. 1775. 1800  1
    .02 1 .01 1 .01 50 50. 50. 50. 50. 0.02 0 .05
i 4 120 4.4 65. 54. 50. 50. 50. 25.5 24.5 24.75 24.75 24.25 1. 5. 1675. 1700. 1725. 1750. 1775. 1
    .02 1 .01 1 .01 50 50. 50. 50. 50. 0.02 0 .

i 4 123.5 4.4 65. 54. 50. 50. 50. 30.  31. 31. 33. 34. 1. 5. 1700. 1700. 1700. 1700. 1700. 1 .02 1
    .01 1 .01 50  50. 50. 50. 50. 0.02 0   .
i 4 127.5 5.4 65. 54. 50. 50. 50. 60.  31. 31. 33. 34. 1. 5. 1700. 1600. 1700. 1700. 1700. 1 .02 1
    .01 1 .01 50. 55. 50. 50. 55. 0.02 .02 .05
i 4 132.5 4.4 65. 54. 50. 50. 50. 90.  31. 31. 33. 38. 1. 5. 1700. 1500. 1700. 1700. 1750. 1 .02 1
    .01 1 .01 50. 60. 50. 50. 60. 0.02 .05 .
i 4 136.5 9   65. 54. 50. 50. 50. 120. 31. 31. 33. 42. 1. 5. 1700. 1400. 1700. 1700. 1800. 1 .02 1
    .01 1 .01 50. 65. 50. 50. 65. 0.02 .08 .
i 4 145   4.6 65. 54. 50. 50. 50. 170. 31. 31. 33. 48. 1. 5. 1700. 1300. 1700. 1700. 1850. 1 .02 1
    .01 1 .01 50. 70. 50. 50. 70. 0.02 .11 .
i 4 149   4.6 65. 54. 50. 50. 50. 220. 31. 31. 33. 52. 1. 5. 1700. 1200. 1700. 1700. 1900. 1 .02 1
    .01 1 .01 50. 75. 50. 50. 75. 0.02 .13 .
i 4 153   9.9 65. 54. 50. 50. 50. 260. 31. 31. 33. 56. 1. 5. 1700. 1100. 1700. 1700. 2000. 1 .02 1
    .01 1 .01 50. 80. 50. 50. 80. 0.02 .16 .
i 4 162.4 5.1 65. 54. 50. 50. 50. 320. 31. 31. 33. 60. 1. 5. 1700. 1000. 1700. 1700. 2100. 1 .02 1
    .01 1 .01 50. 85. 50. 50. 85. 0.02 .18 .

i 4 166.9 5.9  65  54. 47. 49. 45. 370. 61.  62.  63.  64.  1. 5. 1600. 1000. 1900. 2000. 2200. 1
    .02 1 .01 1 .01 52. 90. 50.  50.  90.  0.02 .20 .05
i 4 171.9 10.2 65. 54. 44. 48. 40. 410. 91.  91.  93.  94.  1. 5. 1500. 1000. 2100. 2300. 2600  1
    .02 1 .01 1 .01 55. 90. 50.  50.  96.  0.02 .23 .1
i 4 181.4 5.7  65. 54. 41. 47. 35. 430. 141. 142. 143. 144. 1. 5. 1400. 1000. 2300. 2600. 2900  1
    .02 1 .01 1 .01 57. 90. 50.  60.  100. 0.02 .25 .05
i 4 186.8 5.5  65. 54. 39. 45. 30. 490. 251. 252. 253. 254. 1. 5. 1300. 1000. 2400. 2900. 3150. 1
    .02 1 .01 1 .01 60. 90. 60.  70.  100. 0.02 .27 .
i 4 191.5 5.5  44  47  33  35  20  530. 351. 352. 353. 354. 1. 5. 1200. 1000. 2500. 3200. 3400. 1
    .02 1 .01 1 .01 63. 90. 70.  80.  100. 0.02 .29 .
i 4 196.2 5.1  44  50. 32. 37. 17. 570. 421. 422. 423. 424. 1. 5. 1100. 1000. 2600. 3400. 3700. 1
    .02 1 .01 1 .01 64. 90. 80.  90.  110. 0.02 .32 .
i 4 200.3 4.6  50. 54. 33. 40. 15. 580. 481. 482. 483. 484. 1. 5. 1000. 1000. 2650. 3600. 4000. 1
    .02 1 .01 1 .01 70. 90. 90.  100. 120. 0.02 .35 .
i 4 204   4.6  50. 54. 31. 40. 12. 590. 551. 552. 553. 554. 1. 5. 900.  1000. 2800. 3700. 4400. 1
    .02 1 .01 1 .01 75. 90. 100. 110. 130. 0.02 .37 .

i 4 208.2 5.5 50. 54. 28. 40. 10. 600. 600. 600. 600. 600. 1. 5. 800. 1000. 2900. 3900. 4950. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .39 .05
i 4 212.5 3.4 52  54. 28. 40. 20. 533. 533. 533. 533. 533. 1. 5. 666. 1000. 2576. 3464. 4400. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .41 .
i 4 215.5 4.6 54  54. 28. 40. 20. 478. 478. 478. 478. 478. 1. 5. 597. 956.  2310. 3106. 3945. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .43 .
i 4 219.5 4.6 56  53. 31. 37. 20. 450. 450. 450. 450. 450. 1. 5. 562. 900.  2174. 2924. 3713. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .45 .
i 4 222.5 4.6 58  53. 28. 34. 20. 400. 400. 400. 400. 400. 1. 5. 562. 800.  1932. 2600. 3300. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .47 .
i 5 227.5 6   59  53. 28. 40. 20. 355. 355. 355. 355. 355. 1. 5. 500. 710.  1714. 2300. 2930. 1 .02
    1 .01 1 .01 80. 90. 120. 130. 140. 0.02 .50

// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26
// voice to fractal  1.4 sec overlap with bass,15 sec overlap with soprano
i 6 225 40 50. 53. 28. 40. 20. 355. 355. 355. 355. 355. 1. 5. 500. 710. 1714. 2300. 2930. 1 .4 1 .3
    1 .2 80. 90. 120. 130. 140. 0.02

// come back to fractal
// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139
// rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
//      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256
i 1 246 70 50 700 50 50.25 49.75 50.5 50.75 49.5 49.25 51 .0166 250 .9504 .033 .05 0 .05 250 .87 .03
    .15 0 .025 300 .7917 .0333 .23 0 .02 250 0.717 .033 .31 0 .02 200 .637 .033 .38 0 .02 100 .567
    .0333 .45 0 .02 60 .43 .1 .52 0 .02 60 .36 .1 .59 0 .02 40 .29 .1 .05 .0833 .15 .05 .23 .05 .31
    .05 .38 .05 .45 .05 .52 .05 .59 .05 1 1 1 1 1 1 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0
    1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1

i 1 282 69 50 700 25.05 25.015 25.085 25.155 25.225 25.295 25.365 25.435 .0166 100 .9504 .033 .05 0
    .05 80 .87 .03 .15 0 .025 80 .7917 .0333 .23 0 .02 70 0.717 .033 .31 0 .02 70 .637 .033 .38 0
    .02 50 .567 .0333 .45 0 .02 40 .43 .1 .52 0 .02 40 .36 .1 .59 0 .02 30 .29 .1 .05 .0833 .15 .05
    .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3 1 .1
    0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 650 25.06 25.01 25.08 25.15 25.22 25.29 25.36 25.43 .0166 100 .9504 .033 .05 0 .05 80 .87
    .03 .15 0 .025 80 .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567
    .0333 .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05
    .38 .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1
    .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 600 25.07 25.02 25.09 25.16 25.23 25.30 25.37 25.44 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 550 25.08 25.03 25.10 25.17 25.24 25.31 25.38 25.45 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 500 25.09 25.04 25.11 25.18 25.25 25.32 25.39 25.46 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1

i 1 . . 50 750 25.06 25.01 25.08 25.15 25.22 25.29 25.36 25.43 .0166 100 .9504 .033 .05 0 .05 80 .87
    .03 .15 0 .025 80 .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567
    .0333 .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05
    .38 .05 .45 .05 .52 .05 .59 .05 . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4
    1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 800 25.07 25.02 25.09 25.16 25.23 25.30 25.37 25.44 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 850 25.08 25.03 25.10 25.17 25.24 25.31 25.38 25.45 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1
i 1 . . 50 900 25.09 25.04 25.11 25.18 25.25 25.32 25.39 25.46 .0166 . .9504 .033 .05 0 .05 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .05 .0833 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 1 1

i 1 294 57 60 550 12.53 12.55 12.12 25.19 25.26 25.33 25.40 12.47 .0166 . .9504 .033 .025 0 .075 .
    .87 .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567
    .0333 .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31
    .05 .38 .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0
    1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 55 . 600 12.54 12.56 12.13 25.20 25.27 25.34 25.41 12.48 .0166 . .9504 .033 .025 0 . . .87 .03
    .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45
    0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05
    .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0
    0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 50 . 650 12.55 12.57 12.14 25.21 25.28 25.35 25.42 12.49 .0166 . .9504 .033 .025 0 . . .87 .03
    .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45
    0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05
    .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0
    0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 40 . 670 12.51 12.56 12.13 25.20 25.27 25.34 25.41 12.48 .0166 . .9504 .033 .025 0 . . .87 .03
    .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45
    0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05
    .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0
    0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 35 . 700 12.52 12.57 12.14 25.21 25.28 25.35 25.42 12.49 .0166 . .9504 .033 .025 0 . . .87 .03
    .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45
    0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05
    .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0
    0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 35 . 720 12.56 12.55 12.512 12.51 12.56 12.53 12.50 12.47 .0166 . .9504 .033 .025 0 .075 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 30 . 750 12.57 12.56 12.513 12.52 12.57 12.54 12.51 12.48 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 35 . 800 12.58 12.57 12.514 12.52 12.58 12.55 12.52 12.49 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 30 . 850 12.59 12.55 12.512 12.51 12.56 12.53 12.50 12.47 .0166 . .9504 .033 .025 0 .075 . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 25 . 900 12.51 12.56 12.513 12.52 12.57 12.54 12.51 12.48 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1
i 1 . 20 . 950 12.52 12.57 12.514 12.52 12.58 12.55 12.52 12.49 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 . . . . . . 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1
    .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 0 1

// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
// rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
//      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256

i 2 304 46 60 450 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 2 307 44 . 445 6.256 6.278 6.254 6.252 6.258 6.255 6.252 6.259 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 30 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1
    .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 2 311 40 . 440 3.256 3.278 3.254 3.252 3.258 3.255 3.252 3.259 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 30 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1
    .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 2 313 38 . 430 1.556 1.578 1.576 1.537 1.598 1.547 1.587 1.559 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 30 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1
    .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 2 316 35 . 400 1.556 1.578 1.576 1.537 1.598 1.547 1.587 1.559 .0166 . .9504 .033 .025 0 . . .87
    .03 .15 0 .025 . .7917 .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333
    .45 0 .02 . .43 .1 .52 0 .02 . .36 .1 .59 0 .02 30 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38
    .05 .45 .05 .52 .05 .59 .05 2 .33 2 .33 2 .33 1 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1
    .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5

// Bridge to the end
// P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
// rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
//      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256
i 33 300 53 60 450 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .5 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 301 52 60 422 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .6 .33 .5 .33 0 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 301 52 60 415 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .3 .33 .6 .33 .5 .33 .7 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 301 30 60 410 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .7 .33 .7 .33 0 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 301 30 60 405 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .5 .33 .8 .33 .3 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 301 30 60 400 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .8 .33 .6 .33 0 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 301 30 60 395 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .5 .33 .7 .33 .6 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 302 51 60 390 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 5 .33 0 .33 0 .33 .5 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 302 51 60 385 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .6 .33 .5 .33 .4 .33 0 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 303 50 60 378 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 .7 .33 0 .33 0 .33 .6 1 .165 1 .1 0 .735 1
    .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1
    .001 .5 .5
i 33 303 50 60 365 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 303 30 60 358 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 304 49 60 347 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 304 49 60 337 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 305 48 60 330 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 305 48 60 323 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 305 30 60 315 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 306 47 60 307 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 307 46 60 295 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0366 200 .9304 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 307 30 60 286 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 308 45 60 275 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 309 44 60 260 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 310 43 60 245 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 310 43 30 230 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 311 42 60 215 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 311 30 60 200 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 312 41 60 192 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 312 30 60 180 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 313 40 60 170 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 314 39 60 150 12.52 12.57 12.51 12.52 12.58 12.55 12.52 12.49 .0166 200 .9504 .033 .025 0 .075
    160 .87 .03 .15 0 .025 160 .7917 .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0
    .02 100 .567 .0333 .45 0 .02 80 .43 .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15
    .05 .23 .05 .31 .05 .38 .05 .45 .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3
    1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001
    .5 .5
i 33 315 38 60 145 9 9 9 9 9 9 9 9 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 316 37 60 140 8 8 8 8 8 8 8 8 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 317 36 60 135 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 318 35 60 130 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 319 34 60 125 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 320 33 60 120 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 321 32 60 115 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 322 31 60 110 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 323 30 60 105 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 324 29 60 100 7 7 7 7 7 7 7 7 .0166 200 .9504 .033 .025 0 .075 160 .87 .03 .15 0 .025 160 .7917
    .0333 .23 0 .02 140 0.717 .033 .31 0 .02 140 .637 .033 .38 0 .02 100 .567 .0333 .45 0 .02 80 .43
    .1 .52 0 .02 80 .36 .1 .59 0 .02 60 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05
    .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0
    1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 324 29 60 80 4 4 4 4 4 4 4 4 .0166 200 .9504 .033 .025 0 .075 320 .87 .03 .15 0 .025 280 .7917
    .0333 .23 0 .02 280 0.717 .033 .31 0 .02 280 .637 .033 .38 0 .02 200 .567 .0333 .45 0 .02 120
    .43 .1 .52 0 .02 120 .36 .1 .59 0 .02 100 .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45
    .05 .52 .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1
    0 0 1 .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 324 29 60 75 . . . . . . . . .0166 200 .9504 .033 .025 0 .075 . .87 .03 .15 0 .025 . .7917
    .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45 0 .02 120 .43 .1
    .52 0 .02 120 .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05 .52
    .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1
    .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5
i 33 324 29 60 70 . . . . . . . . .0166 200 .9504 .033 .025 0 .075 . .87 .03 .15 0 .025 . .7917
    .0333 .23 0 .02 . 0.717 .033 .31 0 .02 . .637 .033 .38 0 .02 . .567 .0333 .45 0 .02 120 .43 .1
    .52 0 .02 120 .36 .1 .59 0 .02 . .29 .1 .025 .0433 .15 .05 .23 .05 .31 .05 .38 .05 .45 .05 .52
    .05 .59 .05 0 .33 0 .33 0 .33 0 1 .165 1 .1 0 .735 1 .3 1 .1 0 0 1 .4 1 .1 0 0 1 .4 1 .1 0 0 1
    .5 1 .1 0 0 1 .6 1 .1 0 0 1 .7 1 .1 0 0 1 1 1 .1 1 1 .001 .5 .5

i 45 0 380

i 99  0 270
i 100 0 270
</CsScore>
</CsoundSynthesizer>
