<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-inharmonic-synth-modern.csd: Modal Lists as Waves
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTableSize@global:i = 131073       // function table size - this needs to be fairly large in order to accommodate accurate representation of upper partials. if this is too low aliasing will occur when higher notes are played
gRtosScale@global:i = 1000         // scaling factor applied to ratios written to GEN09 function table. this is basically a precision control on how much partial frequencies will be quantised (rounded up or down) before being written to the GEN 09 function table

// Author: Iain McCurdy (2012)

// function tables storing modal frequency ratios
// plucked string
grtos1@global:i = ftgen(0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)
// dahina
grtos2@global:i = ftgen(0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02)
// banyan
grtos3@global:i = ftgen(0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63)
// xylophone
grtos4@global:i = ftgen(0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147)
// tibetan bowl (180mm)
grtos5@global:i = ftgen(0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)
// spinel sphere with diameter of 3.6675mm
grtos6@global:i = ftgen(0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, 1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, 2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, 2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, 2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043)
// pot lid
grtos7@global:i = ftgen(0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15)
// red cedar wood plate
grtos8@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.09, 2.56)
// tubular bell
grtos9@global:i = ftgen(0, 0, -10, -2, 272 / 437, 538 / 437, 874 / 437, 1281 / 437, 1755 / 437, 2264 / 437, 2813 / 437, 3389 / 437, 4822 / 437, 5255 / 437)
// redwood wood plate
grtos10@global:i = ftgen(0, 0, -4, -2, 1, 1.47, 2.11, 2.57)
// douglas fir wood plate
grtos11@global:i = ftgen(0, 0, -4, -2, 1, 1.42, 2.11, 2.47)
// uniform wooden bar
grtos12@global:i = ftgen(0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12)
// uniform aluminum bar
grtos13@global:i = ftgen(0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680)
// vibraphone 1
grtos14@global:i = ftgen(0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642)
// vibraphone 2
grtos15@global:i = ftgen(0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440)
// Chalandi plates
grtos16@global:i = ftgen(0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935)
// tibetan bowl (152 mm)
grtos17@global:i = ftgen(0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027)
// tibetan bowl (140 mm)
grtos18@global:i = ftgen(0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409)
// wine glass
grtos19@global:i = ftgen(0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38)
// small handbell
grtos20@global:i = ftgen(0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, 2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, 4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, 5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, 7.3188262195122, 7.5551829268293)
// albert clock bell belfast
grtos21@global:i = ftgen(0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, 1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, 0.809697, 2.391301, 0.254098, 1.901476, 2.366563)
// wood block
grtos22@global:i = ftgen(0, 0, 4, -2, 915 / 915, 1540 / 915, 1863 / 915, 3112 / 915)

// GEN09 function table versions of the modal frequency tables
// these aren't actually needed as the tables are calculated in instrument 2 but if instrument 2 is omitted these tables will be needed
// NOTE THAT PARTIAL NUMBER HAVE BEEN MULTIPLIED BY giRtosScale AND THAT THE FREQUENCY OF ANY OSCILLATOR THAT USES THESE TABLES WILL HAVE TO BE DIVIDED BY THE SAME NUMBER
gwave1@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2000, 0.667, 0, 3000, 0.444, 0, 4000, 0.296, 0, 5000, 0.198, 0, 6000, 0.132, 0, 7000, 0.088, 0, 8000, 0.059, 0, 9000, 0.039, 0, 10000, 0.026, 0, 11000, 0.017, 0, 12000, 0.012, 0, 13000, 0.008, 0, 14000, 0.005, 0, 15000, 0.003, 0, 16000, 0.002, 0, 17000, 0.002, 0, 18000, 0.001, 0, 19000, 0.001, 0, 20000, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave2@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2890, 0.500, 0, 4950, 0.250, 0, 6990, 0.125, 0, 8010, 0.062, 0, 9020, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave3@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2000, 0.667, 0, 3010, 0.444, 0, 4010, 0.296, 0, 4690, 0.198, 0, 5630, 0.132, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave4@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 3932, 0.500, 0, 9538, 0.250, 0, 16688, 0.125, 0, 24566, 0.062, 0, 31147, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave5@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2778, 0.500, 0, 5181, 0.250, 0, 8163, 0.125, 0, 11661, 0.062, 0, 15638, 0.031, 0, 19990, 0.016, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave6@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1027, 1.000, 0, 1422, 1.000, 0, 1448, 1.000, 0, 1466, 1.000, 0, 1499, 1.000, 0, 1789, 1.000, 0, 1877, 1.000, 0, 1965, 1.000, 0, 1979, 1.000, 0, 2033, 1.000, 0, 2145, 1.000, 0, 2156, 1.000, 0, 2253, 1.000, 0, 2291, 1.000, 0, 2333, 1.000, 0, 2457, 1.000, 0, 2493, 1.000, 0, 2566, 1.000, 0, 2606, 1.000, 0, 2669, 1.000, 0, 2714, 1.000, 0)
gwave7@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 3200, 0.833, 0, 6230, 0.694, 0, 6270, 0.579, 0, 9920, 0.482, 0, 14150, 0.402, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave8@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1470, 0.667, 0, 2090, 0.444, 0, 2560, 0.296, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave9@global:i = ftgen(0, 0, gTableSize, 9, 622, 1.000, 0, 1231, 1.000, 0, 2000, 1.000, 0, 2931, 1.000, 0, 4016, 1.000, 0, 5181, 1.000, 0, 6437, 1.000, 0, 7755, 1.000, 0, 11034, 1.000, 0, 12025, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave10@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1470, 1.000, 0, 2110, 1.000, 0, 2570, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave11@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1420, 1.000, 0, 2110, 1.000, 0, 2470, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave12@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2572, 0.667, 0, 4644, 0.444, 0, 6984, 0.296, 0, 9723, 0.198, 0, 0, 0.132, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave13@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2756, 1.000, 0, 5423, 1.000, 0, 8988, 1.000, 0, 13448, 1.000, 0, 18680, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave14@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 3984, 0.500, 0, 10668, 0.250, 0, 17979, 0.125, 0, 23679, 0.062, 0, 33642, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave15@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 3997, 0.500, 0, 9469, 0.250, 0, 15566, 0.125, 0, 20863, 0.062, 0, 29440, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave16@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1726, 0.667, 0, 5806, 0.444, 0, 7419, 0.296, 0, 13919, 0.198, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave17@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2662, 0.500, 0, 4838, 0.250, 0, 7516, 0.125, 0, 10640, 0.062, 0, 14210, 0.031, 0, 18140, 0.016, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave18@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2765, 0.500, 0, 5121, 0.250, 0, 7807, 0.125, 0, 10784, 0.062, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave19@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 2320, 1.000, 0, 4250, 1.000, 0, 6630, 1.000, 0, 9380, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)
gwave20@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1002, 0.833, 0, 1794, 0.694, 0, 1801, 0.579, 0, 2520, 0.482, 0, 2522, 0.402, 0, 2991, 0.335, 0, 2994, 0.279, 0, 3786, 0.233, 0, 3806, 0.194, 0, 4569, 0.162, 0, 4575, 0.135, 0, 5030, 0.112, 0, 5046, 0.093, 0, 6076, 0.078, 0, 5909, 0.065, 0, 6412, 0.054, 0, 6443, 0.045, 0, 7083, 0.038, 0, 7092, 0.031, 0, 7319, 0.026, 0, 7555, 0.022, 0)
gwave21@global:i = ftgen(0, 0, gTableSize, 9, 2043, 1.000, 0, 1483, 0.909, 0, 1000, 0.826, 0, 3329, 0.751, 0, 4762, 0.683, 0, 1477, 0.621, 0, 612, 0.564, 0, 2661, 0.513, 0, 1003, 0.467, 0, 4024, 0.424, 0, 254, 0.386, 0, 2044, 0.350, 0, 4032, 0.319, 0, 2659, 0.290, 0, 4776, 0.263, 0, 5500, 0.239, 0, 3331, 0.218, 0, 810, 0.198, 0, 2391, 0.180, 0, 254, 0.164, 0, 1901, 0.149, 0, 2367, 0.135, 0)
gwave22@global:i = ftgen(0, 0, gTableSize, 9, 1000, 1.000, 0, 1683, 0.909, 0, 2036, 0.826, 0, 3401, 0.751, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0)

gsine@global:i = ftgen(0, 0, 4096, 10, 1) // a sine wave
// frequency of audio oscillator will be divided by this value
// too low a value here will result in quantisation of partial frequencies
// too high a value will result in higher partials being poorly represented in the table, leading to aliasing
glfoshape@global:i = ftgen(0, 0, 4096, 19, 0.5, 1, 180, 1) // u-shape parabola (used by the chorus effect)
gdurscal@global:i = ftgen(0, 0, 128, -16, 3, 128, -4, 0.2) // a function used to rescale envelope durations according to note played
gvelscal@global:i = ftgen(0, 0, 128, -16, 0, 128, -4, 1) // a function used to remap MIDI velocity values - the curvature of this function can be changed to take account of the varying velocity response of different MIDI keyboards
gsend@global:a init 0

instr CreateGEN09Tables            // derive GEN09 function table waveforms from the GEN02 function tables of modal frequency ratios
  // a macro is defined that reads a single modal frequency ratio from a table

  // a macro is defined that creates a GEN09 table from modal frequency data

  // expand macro for each waveform to be created
  // ARG1 = A COUNTER, SHOULD CORRESPOND TO NUMBER APPENDED TO 'girtos' FOR THE TABLE HANDLE OF THE REQUIRED MODAL FREQUENCIES TABLE
  // ARG2 = partial strengths scaling: 1=flat >1=higher partials are increasingly attenuated
  nratios:i = ftlen(grtos1)
  ampscal:i = 1.5
  amp:i = 1
  if 1 <= nratios then
  rto1:i = table:i(1 - 1, grtos1)
  rto1 = round(rto1 * gRtosScale)
  amp1:i = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2:i = table:i(2 - 1, grtos1)
  rto2 = round(rto2 * gRtosScale)
  amp2:i = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3:i = table:i(3 - 1, grtos1)
  rto3 = round(rto3 * gRtosScale)
  amp3:i = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4:i = table:i(4 - 1, grtos1)
  rto4 = round(rto4 * gRtosScale)
  amp4:i = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5:i = table:i(5 - 1, grtos1)
  rto5 = round(rto5 * gRtosScale)
  amp5:i = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6:i = table:i(6 - 1, grtos1)
  rto6 = round(rto6 * gRtosScale)
  amp6:i = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7:i = table:i(7 - 1, grtos1)
  rto7 = round(rto7 * gRtosScale)
  amp7:i = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8:i = table:i(8 - 1, grtos1)
  rto8 = round(rto8 * gRtosScale)
  amp8:i = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9:i = table:i(9 - 1, grtos1)
  rto9 = round(rto9 * gRtosScale)
  amp9:i = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10:i = table:i(10 - 1, grtos1)
  rto10 = round(rto10 * gRtosScale)
  amp10:i = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11:i = table:i(11 - 1, grtos1)
  rto11 = round(rto11 * gRtosScale)
  amp11:i = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12:i = table:i(12 - 1, grtos1)
  rto12 = round(rto12 * gRtosScale)
  amp12:i = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13:i = table:i(13 - 1, grtos1)
  rto13 = round(rto13 * gRtosScale)
  amp13:i = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14:i = table:i(14 - 1, grtos1)
  rto14 = round(rto14 * gRtosScale)
  amp14:i = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15:i = table:i(15 - 1, grtos1)
  rto15 = round(rto15 * gRtosScale)
  amp15:i = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16:i = table:i(16 - 1, grtos1)
  rto16 = round(rto16 * gRtosScale)
  amp16:i = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17:i = table:i(17 - 1, grtos1)
  rto17 = round(rto17 * gRtosScale)
  amp17:i = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18:i = table:i(18 - 1, grtos1)
  rto18 = round(rto18 * gRtosScale)
  amp18:i = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19:i = table:i(19 - 1, grtos1)
  rto19 = round(rto19 * gRtosScale)
  amp19:i = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20:i = table:i(20 - 1, grtos1)
  rto20 = round(rto20 * gRtosScale)
  amp20:i = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21:i = table:i(21 - 1, grtos1)
  rto21 = round(rto21 * gRtosScale)
  amp21:i = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22:i = table:i(22 - 1, grtos1)
  rto22 = round(rto22 * gRtosScale)
  amp22:i = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave1 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos2)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos2)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos2)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos2)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos2)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos2)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos2)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos2)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos2)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos2)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos2)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos2)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos2)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos2)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos2)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos2)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos2)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos2)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos2)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos2)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos2)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos2)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos2)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave2 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos3)
  ampscal = 1.5
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos3)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos3)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos3)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos3)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos3)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos3)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos3)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos3)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos3)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos3)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos3)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos3)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos3)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos3)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos3)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos3)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos3)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos3)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos3)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos3)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos3)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos3)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave3 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos4)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos4)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos4)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos4)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos4)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos4)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos4)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos4)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos4)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos4)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos4)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos4)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos4)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos4)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos4)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos4)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos4)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos4)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos4)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos4)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos4)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos4)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos4)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave4 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos5)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos5)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos5)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos5)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos5)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos5)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos5)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos5)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos5)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos5)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos5)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos5)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos5)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos5)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos5)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos5)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos5)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos5)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos5)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos5)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos5)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos5)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos5)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave5 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos6)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos6)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos6)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos6)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos6)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos6)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos6)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos6)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos6)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos6)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos6)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos6)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos6)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos6)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos6)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos6)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos6)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos6)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos6)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos6)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos6)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos6)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos6)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave6 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos7)
  ampscal = 1.2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos7)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos7)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos7)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos7)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos7)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos7)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos7)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos7)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos7)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos7)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos7)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos7)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos7)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos7)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos7)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos7)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos7)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos7)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos7)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos7)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos7)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos7)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave7 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos8)
  ampscal = 1.5
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos8)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos8)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos8)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos8)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos8)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos8)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos8)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos8)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos8)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos8)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos8)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos8)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos8)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos8)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos8)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos8)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos8)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos8)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos8)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos8)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos8)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos8)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave8 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos9)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos9)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos9)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos9)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos9)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos9)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos9)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos9)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos9)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos9)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos9)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos9)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos9)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos9)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos9)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos9)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos9)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos9)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos9)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos9)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos9)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos9)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos9)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave9 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos10)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos10)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos10)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos10)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos10)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos10)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos10)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos10)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos10)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos10)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos10)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos10)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos10)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos10)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos10)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos10)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos10)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos10)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos10)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos10)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos10)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos10)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos10)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave10 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos11)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos11)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos11)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos11)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos11)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos11)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos11)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos11)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos11)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos11)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos11)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos11)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos11)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos11)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos11)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos11)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos11)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos11)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos11)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos11)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos11)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos11)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos11)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave11 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos12)
  ampscal = 1.5
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos12)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos12)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos12)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos12)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos12)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos12)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos12)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos12)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos12)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos12)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos12)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos12)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos12)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos12)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos12)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos12)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos12)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos12)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos12)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos12)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos12)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos12)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave12 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos13)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos13)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos13)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos13)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos13)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos13)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos13)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos13)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos13)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos13)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos13)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos13)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos13)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos13)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos13)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos13)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos13)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos13)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos13)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos13)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos13)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos13)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos13)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave13 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos14)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos14)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos14)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos14)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos14)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos14)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos14)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos14)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos14)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos14)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos14)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos14)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos14)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos14)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos14)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos14)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos14)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos14)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos14)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos14)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos14)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos14)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos14)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave14 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos15)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos15)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos15)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos15)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos15)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos15)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos15)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos15)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos15)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos15)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos15)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos15)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos15)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos15)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos15)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos15)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos15)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos15)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos15)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos15)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos15)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos15)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos15)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave15 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos16)
  ampscal = 1.5
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos16)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos16)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos16)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos16)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos16)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos16)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos16)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos16)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos16)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos16)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos16)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos16)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos16)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos16)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos16)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos16)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos16)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos16)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos16)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos16)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos16)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos16)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave16 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos17)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos17)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos17)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos17)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos17)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos17)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos17)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos17)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos17)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos17)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos17)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos17)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos17)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos17)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos17)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos17)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos17)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos17)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos17)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos17)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos17)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos17)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos17)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave17 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos18)
  ampscal = 2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos18)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos18)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos18)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos18)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos18)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos18)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos18)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos18)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos18)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos18)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos18)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos18)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos18)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos18)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos18)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos18)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos18)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos18)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos18)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos18)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos18)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos18)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave18 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos19)
  ampscal = 1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos19)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos19)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos19)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos19)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos19)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos19)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos19)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos19)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos19)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos19)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos19)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos19)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos19)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos19)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos19)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos19)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos19)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos19)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos19)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos19)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos19)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos19)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave19 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos20)
  ampscal = 1.2
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos20)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos20)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos20)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos20)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos20)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos20)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos20)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos20)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos20)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos20)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos20)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos20)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos20)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos20)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos20)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos20)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos20)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos20)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos20)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos20)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos20)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos20)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave20 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos21)
  ampscal = 1.1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos21)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos21)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos21)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos21)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos21)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos21)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos21)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos21)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos21)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos21)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos21)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos21)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos21)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos21)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos21)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos21)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos21)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos21)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos21)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos21)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos21)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos21)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave21 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
  nratios = ftlen(grtos22)
  ampscal = 1.1
  amp = 1
  if 1 <= nratios then
  rto1 = table:i(1 - 1, grtos22)
  rto1 = round(rto1 * gRtosScale)
  amp1 = amp / (ampscal^(1 - 1))
  else
  rto1 = 0
  amp1 = 0
  endif
  if 2 <= nratios then
  rto2 = table:i(2 - 1, grtos22)
  rto2 = round(rto2 * gRtosScale)
  amp2 = amp / (ampscal^(2 - 1))
  else
  rto2 = 0
  amp2 = 0
  endif
  if 3 <= nratios then
  rto3 = table:i(3 - 1, grtos22)
  rto3 = round(rto3 * gRtosScale)
  amp3 = amp / (ampscal^(3 - 1))
  else
  rto3 = 0
  amp3 = 0
  endif
  if 4 <= nratios then
  rto4 = table:i(4 - 1, grtos22)
  rto4 = round(rto4 * gRtosScale)
  amp4 = amp / (ampscal^(4 - 1))
  else
  rto4 = 0
  amp4 = 0
  endif
  if 5 <= nratios then
  rto5 = table:i(5 - 1, grtos22)
  rto5 = round(rto5 * gRtosScale)
  amp5 = amp / (ampscal^(5 - 1))
  else
  rto5 = 0
  amp5 = 0
  endif
  if 6 <= nratios then
  rto6 = table:i(6 - 1, grtos22)
  rto6 = round(rto6 * gRtosScale)
  amp6 = amp / (ampscal^(6 - 1))
  else
  rto6 = 0
  amp6 = 0
  endif
  if 7 <= nratios then
  rto7 = table:i(7 - 1, grtos22)
  rto7 = round(rto7 * gRtosScale)
  amp7 = amp / (ampscal^(7 - 1))
  else
  rto7 = 0
  amp7 = 0
  endif
  if 8 <= nratios then
  rto8 = table:i(8 - 1, grtos22)
  rto8 = round(rto8 * gRtosScale)
  amp8 = amp / (ampscal^(8 - 1))
  else
  rto8 = 0
  amp8 = 0
  endif
  if 9 <= nratios then
  rto9 = table:i(9 - 1, grtos22)
  rto9 = round(rto9 * gRtosScale)
  amp9 = amp / (ampscal^(9 - 1))
  else
  rto9 = 0
  amp9 = 0
  endif
  if 10 <= nratios then
  rto10 = table:i(10 - 1, grtos22)
  rto10 = round(rto10 * gRtosScale)
  amp10 = amp / (ampscal^(10 - 1))
  else
  rto10 = 0
  amp10 = 0
  endif
  if 11 <= nratios then
  rto11 = table:i(11 - 1, grtos22)
  rto11 = round(rto11 * gRtosScale)
  amp11 = amp / (ampscal^(11 - 1))
  else
  rto11 = 0
  amp11 = 0
  endif
  if 12 <= nratios then
  rto12 = table:i(12 - 1, grtos22)
  rto12 = round(rto12 * gRtosScale)
  amp12 = amp / (ampscal^(12 - 1))
  else
  rto12 = 0
  amp12 = 0
  endif
  if 13 <= nratios then
  rto13 = table:i(13 - 1, grtos22)
  rto13 = round(rto13 * gRtosScale)
  amp13 = amp / (ampscal^(13 - 1))
  else
  rto13 = 0
  amp13 = 0
  endif
  if 14 <= nratios then
  rto14 = table:i(14 - 1, grtos22)
  rto14 = round(rto14 * gRtosScale)
  amp14 = amp / (ampscal^(14 - 1))
  else
  rto14 = 0
  amp14 = 0
  endif
  if 15 <= nratios then
  rto15 = table:i(15 - 1, grtos22)
  rto15 = round(rto15 * gRtosScale)
  amp15 = amp / (ampscal^(15 - 1))
  else
  rto15 = 0
  amp15 = 0
  endif
  if 16 <= nratios then
  rto16 = table:i(16 - 1, grtos22)
  rto16 = round(rto16 * gRtosScale)
  amp16 = amp / (ampscal^(16 - 1))
  else
  rto16 = 0
  amp16 = 0
  endif
  if 17 <= nratios then
  rto17 = table:i(17 - 1, grtos22)
  rto17 = round(rto17 * gRtosScale)
  amp17 = amp / (ampscal^(17 - 1))
  else
  rto17 = 0
  amp17 = 0
  endif
  if 18 <= nratios then
  rto18 = table:i(18 - 1, grtos22)
  rto18 = round(rto18 * gRtosScale)
  amp18 = amp / (ampscal^(18 - 1))
  else
  rto18 = 0
  amp18 = 0
  endif
  if 19 <= nratios then
  rto19 = table:i(19 - 1, grtos22)
  rto19 = round(rto19 * gRtosScale)
  amp19 = amp / (ampscal^(19 - 1))
  else
  rto19 = 0
  amp19 = 0
  endif
  if 20 <= nratios then
  rto20 = table:i(20 - 1, grtos22)
  rto20 = round(rto20 * gRtosScale)
  amp20 = amp / (ampscal^(20 - 1))
  else
  rto20 = 0
  amp20 = 0
  endif
  if 21 <= nratios then
  rto21 = table:i(21 - 1, grtos22)
  rto21 = round(rto21 * gRtosScale)
  amp21 = amp / (ampscal^(21 - 1))
  else
  rto21 = 0
  amp21 = 0
  endif
  if 22 <= nratios then
  rto22 = table:i(22 - 1, grtos22)
  rto22 = round(rto22 * gRtosScale)
  amp22 = amp / (ampscal^(22 - 1))
  else
  rto22 = 0
  amp22 = 0
  endif

  gwave22 = ftgen(0, 0, gTableSize, 9, rto1, amp1, 0, rto2, amp2, 0, rto3, amp3, 0, rto4, amp4, 0, rto5, amp5, 0, rto6, amp6, 0, rto7, amp7, 0, rto8, amp8, 0, rto9, amp9, 0, rto10, amp10, 0, rto11, amp11, 0, rto12, amp12, 0, rto13, amp13, 0, rto14, amp14, 0, rto15, amp15, 0, rto16, amp16, 0, rto17, amp17, 0, rto18, amp18, 0, rto19, amp19, 0, rto20, amp20, 0, rto21, amp21, 0, rto22, amp22, 0)
endin

instr 1                            // Read in widgets
  gInstr@global:k init 5           // Instr
  gAAtt@global:k init 0.0001       // A: Attack, 0.0001 to 1
  gADec@global:k init 7            // A: Decay, 0.001 to 30
  gASus@global:k init 0            // A: Sustain, 0 to 1
  gARel@global:k init 7            // A: Release, 0.01 to 30
  gLev@global:k init 0.1           // Level, 0 to 5
  gFDec@global:k init 7            // F: Decay, 0.001 to 30
  gFSus@global:k init 0            // F: Sustain, 0 to 1
  gFRel@global:k init 7            // F: Release, 0.1 to 30
  gFAmt@global:k init 8            // F: Amount, 0 to 10
  gF_OS@global:k init 0            // F: Offset, -4 to 10
endin

instr 2                            // sound generating instrument

  cps:i = cpsmidinn(p4)            // read CPS value in from MIDI keyboard
  num:i = p4                       // read MIDI note number
  vel:i = 0 + p5 * (1 - (0)) / 127 // read MIDI velocity
  vel = table:i(vel, gvelscal, 1)  // REMAP MIDI VELOCITY - SEE TABLE givelscal ABOVE
  iscale:i = table:i(num, gdurscal) // durational rescaling according to note played - higher note will decay quicker in reflection of real-world characteristics

  AAtt:i = i(gAAtt) * iscale
  ADec:i = i(gADec) * iscale
  ARel:i = i(gARel) * iscale
  kenv:k = linsegr:k(0, AAtt, 1, ADec, i(gASus), ARel, 0) // amplitude envelope with MIDI sensing release segement
  kenv = expcurve(kenv, 64)
  aenv:a = interp(kenv)
  sig:a = poscil3:a(gLev * vel * aenv * 0.8, cps / gRtosScale, gwave1 + i(gInstr) - 1) // AUDIO OSCILLATOR poscil3 USED FOR IMPROVED FIDELITY OVER OTHER OSCILLATORS. FREQUENCY IS SCALED DOWN ACCORIND TO THE VALUE OF giRtosScale DEFINED IN THE HEADER

  FDec:i = i(gFDec) * iscale
  FSus:i = i(gFSus)
  FRel:i = i(gFRel) * iscale
  FRel = FRel > ARel ? ARel : FRel
  cf_env:k = linsegr:k(1, FDec, FSus, FRel, 0)
  cf_env = expcurve(cf_env, 8)
  cf_oct:k = limit:k(octcps(cps * 0.25) + gF_OS + (gFAmt * cf_env * vel), 4, 14)
  // asig clfilt  asig, cpsoct(kcf_oct), 0, 2     ;LOW PASS FILTER THE SOUND (SUBTRACTIVE SYNTHESIS)
  sig = tone(sig, cpsoct(cf_oct))  // low pass filter the sound (subtractive synthesis)
  gsend = gsend + sig

endin

instr 3                            // Chorus Effect
  gChoMix@global:k init 0.5        // Chorus: Mix, 0 to 1
  gChoRte@global:k init 0.96       // Chorus: Rate, 0 to 20
  gChoDep@global:k init 0.01       // Chorus: Depth, 0 to 0.1

  if gChoMix == 0 kgoto SKIP_CHORUS
  porttime:k = linseg:k(0, 0.001, 1)
  porttime = porttime / gChoRte
  kdlt1:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt1 = portk(kdlt1, porttime)
  adlt1:a = interp(kdlt1)
  cho1:a = vdelay(gsend, adlt1 * 1000, 1 * 1000)

  kdlt2:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt2 = portk(kdlt2, porttime)
  adlt2:a = interp(kdlt2)
  cho2:a = vdelay(gsend, adlt2 * 1000, 1 * 1000)

  pan1:k = randomi:k(0, 1, gChoRte, 1)
  kpan2:k = randomi:k(0, 1, gChoRte, 1)
  a1L:a, a1R:a pan2 cho1, pan1
  a2L:a, a2R:a pan2 cho2, kpan2
  choL:a = a1L + a2L
  choR:a = a1R + a2R
  outs (choL * gChoMix) * 5.7, (choR * gChoMix) * 5.7
SKIP_CHORUS:

  outs gsend * 5.7, gsend * 5.7    // send un-chorussed audio to the outputs
  clear gsend
endin

instr 1000                         // Preset (change sliders when a new instrument is selected)
  trig:k = changed(gInstr)
  // gkInstr init 5
  // ktrig  init 1
  if trig == 1 then
  reinit SetPreset
SetPreset:

  // (N 'AAtt  'ADec'ASus'ARel'FAmt'FDec'FSus'FRel'F_OS'ChoMix'ChoDep'ChoRte)
  if i(gInstr) == 1 then
  chnset 0.0001, "AAtt"
  chnset 16.0, "ADec"
  chnset 0, "ASus"
  chnset 0.60, "ARel"
  chnset 4.8, "FAmt"
  chnset 2.01, "FDec"
  chnset 0, "FSus"
  chnset 0.60, "FRel"
  chnset 1, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // plucked string
  if i(gInstr) == 2 then
  chnset 0.0001, "AAtt"
  chnset 1.70, "ADec"
  chnset 0, "ASus"
  chnset 1.70, "ARel"
  chnset 2.02, "FAmt"
  chnset 0.27, "FDec"
  chnset 0, "FSus"
  chnset 0.27, "FRel"
  chnset 0, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // dahina
  if i(gInstr) == 3 then
  chnset 0.0001, "AAtt"
  chnset 0.45, "ADec"
  chnset 0, "ASus"
  chnset 0.45, "ARel"
  chnset 0.7, "FAmt"
  chnset 0.45, "FDec"
  chnset 0, "FSus"
  chnset 0.45, "FRel"
  chnset 0, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // banyan
  if i(gInstr) == 4 then
  chnset 0.0050, "AAtt"
  chnset 1.90, "ADec"
  chnset 0, "ASus"
  chnset 1.90, "ARel"
  chnset 3.5, "FAmt"
  chnset 1.27, "FDec"
  chnset 0, "FSus"
  chnset 1.27, "FRel"
  chnset -2, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // xylophone
  if i(gInstr) == 5 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 3.00, "FDec"
  chnset 0, "FSus"
  chnset 3.00, "FRel"
  chnset 0.3, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // tibetan bowl (180mm)
  if i(gInstr) == 6 then
  chnset 0.0001, "AAtt"
  chnset 0.26, "ADec"
  chnset 0, "ASus"
  chnset 0.26, "ARel"
  chnset 8, "FAmt"
  chnset 0.05, "FDec"
  chnset 0, "FSus"
  chnset 0.05, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // spinel sphere with diameter of 3.6675mm
  if i(gInstr) == 7 then
  chnset 0.0001, "AAtt"
  chnset 7, "ADec"
  chnset 0, "ASus"
  chnset 7, "ARel"
  chnset 7.6, "FAmt"
  chnset 7, "FDec"
  chnset 0, "FSus"
  chnset 7, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // pot lid
  if i(gInstr) == 8 then
  chnset 0.0001, "AAtt"
  chnset 0.70, "ADec"
  chnset 0, "ASus"
  chnset 0.70, "ARel"
  chnset 8, "FAmt"
  chnset 0.47, "FDec"
  chnset 0, "FSus"
  chnset 0.47, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // red cedar wood plate
  if i(gInstr) == 9 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 6.00, "FDec"
  chnset 0, "FSus"
  chnset 6.00, "FRel"
  chnset 2, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // tubular bell
  if i(gInstr) == 10 then
  chnset 0.0001, "AAtt"
  chnset 0.70, "ADec"
  chnset 0, "ASus"
  chnset 0.70, "ARel"
  chnset 8, "FAmt"
  chnset 0.47, "FDec"
  chnset 0, "FSus"
  chnset 0.47, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // redwood wood plate
  if i(gInstr) == 11 then
  chnset 0.0001, "AAtt"
  chnset 0.70, "ADec"
  chnset 0, "ASus"
  chnset 0.70, "ARel"
  chnset 8, "FAmt"
  chnset 0.47, "FDec"
  chnset 0, "FSus"
  chnset 0.47, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // douglas fir wood plate
  if i(gInstr) == 12 then
  chnset 0.0001, "AAtt"
  chnset 0.70, "ADec"
  chnset 0, "ASus"
  chnset 0.70, "ARel"
  chnset 8, "FAmt"
  chnset 0.47, "FDec"
  chnset 0, "FSus"
  chnset 0.47, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // uniform wooden bar
  if i(gInstr) == 13 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 6.00, "FDec"
  chnset 0, "FSus"
  chnset 6.00, "FRel"
  chnset 2, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // uniform aluminum bar
  if i(gInstr) == 14 then
  chnset 0.01, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8.6, "FAmt"
  chnset 6.80, "FDec"
  chnset 0, "FSus"
  chnset 6.80, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // vibraphone 1
  if i(gInstr) == 15 then
  chnset 0.01, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8.6, "FAmt"
  chnset 6.80, "FDec"
  chnset 0, "FSus"
  chnset 6.80, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // vibraphone 2
  if i(gInstr) == 16 then
  chnset 0.0001, "AAtt"
  chnset 3.2, "ADec"
  chnset 0, "ASus"
  chnset 3.2, "ARel"
  chnset 5.6, "FAmt"
  chnset 2.90, "FDec"
  chnset 0, "FSus"
  chnset 2.90, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // Chladni plate
  if i(gInstr) == 17 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 3.00, "FDec"
  chnset 0, "FSus"
  chnset 3.00, "FRel"
  chnset 0.3, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // tibetan bowl (152 mm)
  if i(gInstr) == 18 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 3.00, "FDec"
  chnset 0, "FSus"
  chnset 3.00, "FRel"
  chnset 0.3, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.065, "ChoDep"
  chnset 0.13, "ChoRte"
  endif                            // tibetan bowl (140 mm)
  if i(gInstr) == 19 then
  chnset 0.0001, "AAtt"
  chnset 7, "ADec"
  chnset 0, "ASus"
  chnset 7, "ARel"
  chnset 5.6, "FAmt"
  chnset 7, "FDec"
  chnset 0, "FSus"
  chnset 7, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // wine glass
  if i(gInstr) == 20 then
  chnset 0.0001, "AAtt"
  chnset 15, "ADec"
  chnset 0, "ASus"
  chnset 15, "ARel"
  chnset 5.6, "FAmt"
  chnset 12, "FDec"
  chnset 0, "FSus"
  chnset 12, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // small handbell
  if i(gInstr) == 21 then
  chnset 0.0001, "AAtt"
  chnset 15.0, "ADec"
  chnset 0, "ASus"
  chnset 15.0, "ARel"
  chnset 8, "FAmt"
  chnset 6.00, "FDec"
  chnset 0, "FSus"
  chnset 6.00, "FRel"
  chnset 2, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // albert clock bell belfast
  if i(gInstr) == 22 then
  chnset 0.0001, "AAtt"
  chnset 0.26, "ADec"
  chnset 0, "ASus"
  chnset 0.26, "ARel"
  chnset 8, "FAmt"
  chnset 0.05, "FDec"
  chnset 0, "FSus"
  chnset 0.05, "FRel"
  chnset -4, "F_OS"
  chnset 0.5, "ChoMix"
  chnset 0.01, "ChoDep"
  chnset 0.96, "ChoRte"
  endif                            // wood block
  rireturn
  endif
endin
</CsInstruments>
<CsScore>
// i "CreateGEN09Tables" 0 0
i 1    0   36
i 3    0   36
i 1000 0.1 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
