<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-inharmonic-synth.csd: Modal Lists as Waves
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTableSize =         131073                ; FUNCTION TABLE SIZE - THIS NEEDS TO BE FAIRLY LARGE IN ORDER TO ACCOMMODATE ACCURATE REPRESENTATION OF UPPER PARTIALS. IF THIS IS TOO LOW ALIASING WILL OCCUR WHEN HIGHER NOTES ARE PLAYED
giRtosScale =         1000                  ; SCALING FACTOR APPLIED TO RATIOS WRITTEN TO GEN09 FUNCTION TABLE. THIS IS BASICALLY A PRECISION CONTROL ON HOW MUCH PARTIAL FREQUENCIES WILL BE QUANTISED (ROUNDED UP OR DOWN) BEFORE BEING WRITTEN TO THE GEN 09 FUNCTION TABLE

; Author: Iain McCurdy (2012)

; FUNCTION TABLES STORING MODAL FREQUENCY RATIOS
; plucked string
girtos1   ftgen     0, 0, -20, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20
; dahina
girtos2   ftgen     0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02
; banyan
girtos3   ftgen     0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63
; xylophone
girtos4   ftgen     0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147
; tibetan bowl (180mm)
girtos5   ftgen     0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99
; spinel sphere with diameter of 3.6675mm
girtos6   ftgen     0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, \
                      1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, \
                      2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, \
                      2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, \
                      2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043
; pot lid
girtos7   ftgen     0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15
; red cedar wood plate
girtos8   ftgen     0, 0, -4, -2, 1, 1.47, 2.09, 2.56
; tubular bell
girtos9   ftgen     0, 0, -10, -2, 272/437, 538/437, 874/437, 1281/437, 1755/437, 2264/437, 2813/437, 3389/437, 4822/437, 5255/437
; redwood wood plate
girtos10  ftgen     0, 0, -4, -2, 1, 1.47, 2.11, 2.57
; douglas fir wood plate
girtos11  ftgen     0, 0, -4, -2, 1, 1.42, 2.11, 2.47
; uniform wooden bar
girtos12  ftgen     0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12
; uniform aluminum bar
girtos13  ftgen     0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680
; vibraphone 1
girtos14  ftgen     0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642
; vibraphone 2
girtos15  ftgen     0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440
; Chalandi plates
girtos16  ftgen     0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935
; tibetan bowl (152 mm)
girtos17  ftgen     0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027
; tibetan bowl (140 mm)
girtos18  ftgen     0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409
; wine glass
girtos19  ftgen     0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38
; small handbell
girtos20  ftgen     0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, \
                      2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, \
                      4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, \
                      5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, \
                      7.3188262195122, 7.5551829268293
; albert clock bell belfast
girtos21  ftgen     0, 0, -22, -2, 2.043260, 1.482916, 1.000000, 3.328848, 4.761811, 1.477056, 0.612007, 2.661295, \
                      1.002793, 4.023776, 0.254139, 2.043916, 4.032463, 2.659438, 4.775560, 5.500494, 3.331014, \
                      0.809697, 2.391301, 0.254098, 1.901476, 2.366563
; wood block
girtos22  ftgen     0, 0, 4, -2, 915/915, 1540/915, 1863/915, 3112/915

; GEN09 FUNCTION TABLE VERSIONS OF THE MODAL FREQUENCY TABLES
; THESE AREN'T ACTUALLY NEEDED AS THE TABLES ARE CALCULATED IN INSTRUMENT 2 BUT IF INSTRUMENT 2 IS OMITTED THESE TABLES WILL BE NEEDED
; NOTE THAT PARTIAL NUMBER HAVE BEEN MULTIPLIED BY giRtosScale AND THAT THE FREQUENCY OF ANY OSCILLATOR THAT USES THESE TABLES WILL HAVE TO BE DIVIDED BY THE SAME NUMBER
giwave1   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2000, 0.667, 0, 3000, 0.444, 0, 4000, 0.296, 0, 5000, 0.198, \
                      0, 6000, 0.132, 0, 7000, 0.088, 0, 8000, 0.059, 0, 9000, 0.039, 0, 10000, 0.026, 0, 11000, \
                      0.017, 0, 12000, 0.012, 0, 13000, 0.008, 0, 14000, 0.005, 0, 15000, 0.003, 0, 16000, 0.002, 0, \
                      17000, 0.002, 0, 18000, 0.001, 0, 19000, 0.001, 0, 20000, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave2   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2890, 0.500, 0, 4950, 0.250, 0, 6990, 0.125, 0, 8010, 0.062, \
                      0, 9020, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave3   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2000, 0.667, 0, 3010, 0.444, 0, 4010, 0.296, 0, 4690, 0.198, \
                      0, 5630, 0.132, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave4   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 3932, 0.500, 0, 9538, 0.250, 0, 16688, 0.125, 0, 24566, \
                      0.062, 0, 31147, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave5   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2778, 0.500, 0, 5181, 0.250, 0, 8163, 0.125, 0, 11661, \
                      0.062, 0, 15638, 0.031, 0, 19990, 0.016, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave6   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1027, 1.000, 0, 1422, 1.000, 0, 1448, 1.000, 0, 1466, 1.000, \
                      0, 1499, 1.000, 0, 1789, 1.000, 0, 1877, 1.000, 0, 1965, 1.000, 0, 1979, 1.000, 0, 2033, 1.000, \
                      0, 2145, 1.000, 0, 2156, 1.000, 0, 2253, 1.000, 0, 2291, 1.000, 0, 2333, 1.000, 0, 2457, 1.000, \
                      0, 2493, 1.000, 0, 2566, 1.000, 0, 2606, 1.000, 0, 2669, 1.000, 0, 2714, 1.000, 0
giwave7   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 3200, 0.833, 0, 6230, 0.694, 0, 6270, 0.579, 0, 9920, 0.482, \
                      0, 14150, 0.402, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, \
                      0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave8   ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1470, 0.667, 0, 2090, 0.444, 0, 2560, 0.296, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave9   ftgen     0, 0, giTableSize, 9, 622, 1.000, 0, 1231, 1.000, 0, 2000, 1.000, 0, 2931, 1.000, 0, 4016, 1.000, \
                      0, 5181, 1.000, 0, 6437, 1.000, 0, 7755, 1.000, 0, 11034, 1.000, 0, 12025, 1.000, 0, 0, 0.000, \
                      0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave10  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1470, 1.000, 0, 2110, 1.000, 0, 2570, 1.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave11  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1420, 1.000, 0, 2110, 1.000, 0, 2470, 1.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave12  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2572, 0.667, 0, 4644, 0.444, 0, 6984, 0.296, 0, 9723, 0.198, \
                      0, 0, 0.132, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave13  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2756, 1.000, 0, 5423, 1.000, 0, 8988, 1.000, 0, 13448, \
                      1.000, 0, 18680, 1.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave14  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 3984, 0.500, 0, 10668, 0.250, 0, 17979, 0.125, 0, 23679, \
                      0.062, 0, 33642, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave15  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 3997, 0.500, 0, 9469, 0.250, 0, 15566, 0.125, 0, 20863, \
                      0.062, 0, 29440, 0.031, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave16  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1726, 0.667, 0, 5806, 0.444, 0, 7419, 0.296, 0, 13919, \
                      0.198, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave17  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2662, 0.500, 0, 4838, 0.250, 0, 7516, 0.125, 0, 10640, \
                      0.062, 0, 14210, 0.031, 0, 18140, 0.016, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave18  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2765, 0.500, 0, 5121, 0.250, 0, 7807, 0.125, 0, 10784, \
                      0.062, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave19  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 2320, 1.000, 0, 4250, 1.000, 0, 6630, 1.000, 0, 9380, 1.000, \
                      0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0
giwave20  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1002, 0.833, 0, 1794, 0.694, 0, 1801, 0.579, 0, 2520, 0.482, \
                      0, 2522, 0.402, 0, 2991, 0.335, 0, 2994, 0.279, 0, 3786, 0.233, 0, 3806, 0.194, 0, 4569, 0.162, \
                      0, 4575, 0.135, 0, 5030, 0.112, 0, 5046, 0.093, 0, 6076, 0.078, 0, 5909, 0.065, 0, 6412, 0.054, \
                      0, 6443, 0.045, 0, 7083, 0.038, 0, 7092, 0.031, 0, 7319, 0.026, 0, 7555, 0.022, 0
giwave21  ftgen     0, 0, giTableSize, 9, 2043, 1.000, 0, 1483, 0.909, 0, 1000, 0.826, 0, 3329, 0.751, 0, 4762, 0.683, \
                      0, 1477, 0.621, 0, 612, 0.564, 0, 2661, 0.513, 0, 1003, 0.467, 0, 4024, 0.424, 0, 254, 0.386, 0, \
                      2044, 0.350, 0, 4032, 0.319, 0, 2659, 0.290, 0, 4776, 0.263, 0, 5500, 0.239, 0, 3331, 0.218, 0, \
                      810, 0.198, 0, 2391, 0.180, 0, 254, 0.164, 0, 1901, 0.149, 0, 2367, 0.135, 0
giwave22  ftgen     0, 0, giTableSize, 9, 1000, 1.000, 0, 1683, 0.909, 0, 2036, 0.826, 0, 3401, 0.751, 0, 0, 0.000, 0, \
                      0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, 0.000, 0, 0, \
                      0.000, 0, 0, 0.000, 0, 0, 0.000, 0

gisine    ftgen     0, 0, 4096, 10, 1       ; A SINE WAVE
; FREQUENCY OF AUDIO OSCILLATOR WILL BE DIVIDED BY THIS VALUE
; TOO LOW A VALUE HERE WILL RESULT IN QUANTISATION OF PARTIAL FREQUENCIES
; TOO HIGH A VALUE WILL RESULT IN HIGHER PARTIALS BEING POORLY REPRESENTED IN THE TABLE, LEADING TO ALIASING
gilfoshape ftgen     0, 0, 4096, 19, 0.5, 1, 180, 1 ; U-SHAPE PARABOLA (USED BY THE CHORUS EFFECT)
gidurscal ftgen     0, 0, 128, -16, 3, 128, -4, 0.2 ; A FUNCTION USED TO RESCALE ENVELOPE DURATIONS ACCORDING TO NOTE PLAYED
givelscal ftgen     0, 0, 128, -16, 0, 128, -4, 1 ; A FUNCTION USED TO REMAP MIDI VELOCITY VALUES - THE CURVATURE OF THIS FUNCTION CAN BE CHANGED TO TAKE ACCOUNT OF THE VARYING VELOCITY RESPONSE OF DIFFERENT MIDI KEYBOARDS
gasend    init      0

          instr     CreateGEN09Tables       ; DERIVE GEN09 FUNCTION TABLE WAVEFORMS FROM THE GEN02 FUNCTION TABLES OF MODAL FREQUENCY RATIOS
; A MACRO IS DEFINED THAT READS A SINGLE MODAL FREQUENCY RATIO FROM A TABLE

; A MACRO IS DEFINED THAT CREATES A GEN09 TABLE FROM MODAL FREQUENCY DATA

; EXPAND MACRO FOR EACH WAVEFORM TO BE CREATED
; ARG1 = A COUNTER, SHOULD CORRESPOND TO NUMBER APPENDED TO 'girtos' FOR THE TABLE HANDLE OF THE REQUIRED MODAL FREQUENCIES TABLE
; ARG2 = PARTIAL STRENGTHS SCALING: 1=FLAT >1=HIGHER PARTIALS ARE INCREASINGLY ATTENUATED
inratios  =         ftlen(girtos1)
iampscal  =         1.5
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos1
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos1
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos1
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos1
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos1
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos1
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos1
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos1
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos1
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos1
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos1
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos1
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos1
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos1
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos1
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos1
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos1
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos1
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos1
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos1
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos1
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos1
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave1   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos2)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos2
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos2
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos2
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos2
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos2
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos2
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos2
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos2
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos2
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos2
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos2
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos2
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos2
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos2
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos2
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos2
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos2
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos2
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos2
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos2
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos2
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos2
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave2   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos3)
iampscal  =         1.5
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos3
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos3
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos3
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos3
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos3
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos3
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos3
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos3
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos3
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos3
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos3
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos3
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos3
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos3
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos3
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos3
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos3
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos3
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos3
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos3
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos3
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos3
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave3   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos4)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos4
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos4
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos4
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos4
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos4
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos4
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos4
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos4
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos4
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos4
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos4
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos4
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos4
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos4
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos4
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos4
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos4
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos4
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos4
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos4
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos4
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos4
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave4   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos5)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos5
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos5
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos5
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos5
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos5
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos5
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos5
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos5
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos5
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos5
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos5
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos5
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos5
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos5
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos5
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos5
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos5
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos5
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos5
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos5
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos5
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos5
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave5   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos6)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos6
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos6
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos6
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos6
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos6
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos6
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos6
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos6
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos6
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos6
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos6
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos6
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos6
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos6
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos6
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos6
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos6
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos6
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos6
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos6
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos6
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos6
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave6   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos7)
iampscal  =         1.2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos7
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos7
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos7
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos7
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos7
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos7
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos7
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos7
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos7
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos7
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos7
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos7
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos7
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos7
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos7
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos7
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos7
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos7
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos7
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos7
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos7
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos7
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave7   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos8)
iampscal  =         1.5
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos8
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos8
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos8
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos8
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos8
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos8
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos8
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos8
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos8
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos8
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos8
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos8
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos8
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos8
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos8
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos8
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos8
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos8
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos8
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos8
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos8
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos8
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave8   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos9)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos9
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos9
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos9
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos9
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos9
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos9
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos9
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos9
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos9
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos9
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos9
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos9
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos9
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos9
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos9
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos9
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos9
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos9
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos9
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos9
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos9
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos9
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave9   ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos10)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos10
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos10
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos10
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos10
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos10
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos10
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos10
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos10
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos10
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos10
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos10
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos10
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos10
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos10
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos10
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos10
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos10
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos10
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos10
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos10
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos10
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos10
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave10  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos11)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos11
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos11
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos11
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos11
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos11
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos11
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos11
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos11
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos11
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos11
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos11
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos11
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos11
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos11
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos11
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos11
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos11
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos11
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos11
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos11
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos11
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos11
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave11  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos12)
iampscal  =         1.5
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos12
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos12
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos12
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos12
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos12
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos12
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos12
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos12
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos12
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos12
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos12
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos12
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos12
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos12
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos12
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos12
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos12
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos12
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos12
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos12
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos12
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos12
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave12  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos13)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos13
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos13
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos13
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos13
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos13
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos13
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos13
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos13
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos13
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos13
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos13
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos13
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos13
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos13
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos13
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos13
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos13
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos13
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos13
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos13
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos13
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos13
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave13  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos14)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos14
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos14
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos14
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos14
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos14
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos14
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos14
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos14
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos14
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos14
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos14
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos14
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos14
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos14
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos14
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos14
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos14
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos14
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos14
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos14
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos14
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos14
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave14  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos15)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos15
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos15
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos15
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos15
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos15
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos15
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos15
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos15
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos15
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos15
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos15
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos15
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos15
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos15
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos15
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos15
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos15
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos15
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos15
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos15
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos15
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos15
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave15  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos16)
iampscal  =         1.5
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos16
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos16
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos16
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos16
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos16
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos16
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos16
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos16
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos16
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos16
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos16
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos16
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos16
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos16
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos16
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos16
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos16
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos16
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos16
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos16
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos16
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos16
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave16  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos17)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos17
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos17
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos17
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos17
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos17
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos17
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos17
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos17
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos17
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos17
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos17
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos17
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos17
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos17
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos17
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos17
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos17
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos17
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos17
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos17
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos17
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos17
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave17  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos18)
iampscal  =         2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos18
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos18
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos18
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos18
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos18
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos18
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos18
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos18
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos18
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos18
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos18
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos18
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos18
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos18
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos18
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos18
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos18
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos18
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos18
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos18
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos18
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos18
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave18  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos19)
iampscal  =         1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos19
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos19
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos19
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos19
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos19
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos19
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos19
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos19
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos19
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos19
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos19
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos19
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos19
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos19
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos19
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos19
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos19
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos19
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos19
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos19
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos19
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos19
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave19  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos20)
iampscal  =         1.2
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos20
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos20
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos20
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos20
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos20
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos20
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos20
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos20
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos20
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos20
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos20
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos20
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos20
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos20
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos20
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos20
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos20
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos20
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos20
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos20
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos20
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos20
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave20  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos21)
iampscal  =         1.1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos21
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos21
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos21
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos21
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos21
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos21
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos21
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos21
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos21
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos21
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos21
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos21
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos21
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos21
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos21
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos21
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos21
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos21
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos21
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos21
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos21
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos21
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave21  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
inratios  =         ftlen(girtos22)
iampscal  =         1.1
iamp      =         1
          if 1<=inratios then
irto1     table     1-1, girtos22
irto1     =         round(irto1*giRtosScale)
iamp1     =         iamp/(iampscal^(1-1))
          else
irto1     =         0
iamp1     =         0
          endif
          if 2<=inratios then
irto2     table     2-1, girtos22
irto2     =         round(irto2*giRtosScale)
iamp2     =         iamp/(iampscal^(2-1))
          else
irto2     =         0
iamp2     =         0
          endif
          if 3<=inratios then
irto3     table     3-1, girtos22
irto3     =         round(irto3*giRtosScale)
iamp3     =         iamp/(iampscal^(3-1))
          else
irto3     =         0
iamp3     =         0
          endif
          if 4<=inratios then
irto4     table     4-1, girtos22
irto4     =         round(irto4*giRtosScale)
iamp4     =         iamp/(iampscal^(4-1))
          else
irto4     =         0
iamp4     =         0
          endif
          if 5<=inratios then
irto5     table     5-1, girtos22
irto5     =         round(irto5*giRtosScale)
iamp5     =         iamp/(iampscal^(5-1))
          else
irto5     =         0
iamp5     =         0
          endif
          if 6<=inratios then
irto6     table     6-1, girtos22
irto6     =         round(irto6*giRtosScale)
iamp6     =         iamp/(iampscal^(6-1))
          else
irto6     =         0
iamp6     =         0
          endif
          if 7<=inratios then
irto7     table     7-1, girtos22
irto7     =         round(irto7*giRtosScale)
iamp7     =         iamp/(iampscal^(7-1))
          else
irto7     =         0
iamp7     =         0
          endif
          if 8<=inratios then
irto8     table     8-1, girtos22
irto8     =         round(irto8*giRtosScale)
iamp8     =         iamp/(iampscal^(8-1))
          else
irto8     =         0
iamp8     =         0
          endif
          if 9<=inratios then
irto9     table     9-1, girtos22
irto9     =         round(irto9*giRtosScale)
iamp9     =         iamp/(iampscal^(9-1))
          else
irto9     =         0
iamp9     =         0
          endif
          if 10<=inratios then
irto10    table     10-1, girtos22
irto10    =         round(irto10*giRtosScale)
iamp10    =         iamp/(iampscal^(10-1))
          else
irto10    =         0
iamp10    =         0
          endif
          if 11<=inratios then
irto11    table     11-1, girtos22
irto11    =         round(irto11*giRtosScale)
iamp11    =         iamp/(iampscal^(11-1))
          else
irto11    =         0
iamp11    =         0
          endif
          if 12<=inratios then
irto12    table     12-1, girtos22
irto12    =         round(irto12*giRtosScale)
iamp12    =         iamp/(iampscal^(12-1))
          else
irto12    =         0
iamp12    =         0
          endif
          if 13<=inratios then
irto13    table     13-1, girtos22
irto13    =         round(irto13*giRtosScale)
iamp13    =         iamp/(iampscal^(13-1))
          else
irto13    =         0
iamp13    =         0
          endif
          if 14<=inratios then
irto14    table     14-1, girtos22
irto14    =         round(irto14*giRtosScale)
iamp14    =         iamp/(iampscal^(14-1))
          else
irto14    =         0
iamp14    =         0
          endif
          if 15<=inratios then
irto15    table     15-1, girtos22
irto15    =         round(irto15*giRtosScale)
iamp15    =         iamp/(iampscal^(15-1))
          else
irto15    =         0
iamp15    =         0
          endif
          if 16<=inratios then
irto16    table     16-1, girtos22
irto16    =         round(irto16*giRtosScale)
iamp16    =         iamp/(iampscal^(16-1))
          else
irto16    =         0
iamp16    =         0
          endif
          if 17<=inratios then
irto17    table     17-1, girtos22
irto17    =         round(irto17*giRtosScale)
iamp17    =         iamp/(iampscal^(17-1))
          else
irto17    =         0
iamp17    =         0
          endif
          if 18<=inratios then
irto18    table     18-1, girtos22
irto18    =         round(irto18*giRtosScale)
iamp18    =         iamp/(iampscal^(18-1))
          else
irto18    =         0
iamp18    =         0
          endif
          if 19<=inratios then
irto19    table     19-1, girtos22
irto19    =         round(irto19*giRtosScale)
iamp19    =         iamp/(iampscal^(19-1))
          else
irto19    =         0
iamp19    =         0
          endif
          if 20<=inratios then
irto20    table     20-1, girtos22
irto20    =         round(irto20*giRtosScale)
iamp20    =         iamp/(iampscal^(20-1))
          else
irto20    =         0
iamp20    =         0
          endif
          if 21<=inratios then
irto21    table     21-1, girtos22
irto21    =         round(irto21*giRtosScale)
iamp21    =         iamp/(iampscal^(21-1))
          else
irto21    =         0
iamp21    =         0
          endif
          if 22<=inratios then
irto22    table     22-1, girtos22
irto22    =         round(irto22*giRtosScale)
iamp22    =         iamp/(iampscal^(22-1))
          else
irto22    =         0
iamp22    =         0
          endif

giwave22  ftgen     0, 0, giTableSize, 9, irto1, iamp1, 0, irto2, iamp2, 0, irto3, iamp3, 0, irto4, iamp4, 0, irto5, \
                      iamp5, 0, irto6, iamp6, 0, irto7, iamp7, 0, irto8, iamp8, 0, irto9, iamp9, 0, irto10, iamp10, 0, \
                      irto11, iamp11, 0, irto12, iamp12, 0, irto13, iamp13, 0, irto14, iamp14, 0, irto15, iamp15, 0, \
                      irto16, iamp16, 0, irto17, iamp17, 0, irto18, iamp18, 0, irto19, iamp19, 0, irto20, iamp20, 0, \
                      irto21, iamp21, 0, irto22, iamp22, 0
          endin

          instr     1                       ; Read in widgets
gkInstr   init      5                       ; Instr
gkAAtt    init      0.0001                  ; A: Attack, 0.0001 to 1
gkADec    init      7                       ; A: Decay, 0.001 to 30
gkASus    init      0                       ; A: Sustain, 0 to 1
gkARel    init      7                       ; A: Release, 0.01 to 30
gkLev     init      0.1                     ; Level, 0 to 5
gkFDec    init      7                       ; F: Decay, 0.001 to 30
gkFSus    init      0                       ; F: Sustain, 0 to 1
gkFRel    init      7                       ; F: Release, 0.1 to 30
gkFAmt    init      8                       ; F: Amount, 0 to 10
gkF_OS    init      0                       ; F: Offset, -4 to 10
          endin

          instr     2                       ; SOUND GENERATING INSTRUMENT

icps      =         cpsmidinn(p4)           ; READ CPS VALUE IN FROM MIDI KEYBOARD
inum      =         p4                      ; READ MIDI NOTE NUMBER
ivel      =         0+p5*(1-(0))/127        ; READ MIDI VELOCITY
ivel      table     ivel, givelscal, 1      ; REMAP MIDI VELOCITY - SEE TABLE givelscal ABOVE
iscale    table     inum, gidurscal         ; DURATIONAL RESCALING ACCORDING TO NOTE PLAYED - HIGHER NOTE WILL DECAY QUICKER IN REFLECTION OF REAL-WORLD CHARACTERISTICS

iAAtt     =         i(gkAAtt)*iscale
iADec     =         i(gkADec)*iscale
iARel     =         i(gkARel)*iscale
kenv      linsegr   0, iAAtt, 1, iADec, i(gkASus), iARel, 0 ; AMPLITUDE ENVELOPE WITH MIDI SENSING RELEASE SEGEMENT
kenv      expcurve  kenv, 64
aenv      interp    kenv
asig      poscil3   gkLev*ivel*aenv*0.8, icps/giRtosScale, giwave1+i(gkInstr)-1 ; AUDIO OSCILLATOR poscil3 USED FOR IMPROVED FIDELITY OVER OTHER OSCILLATORS. FREQUENCY IS SCALED DOWN ACCORIND TO THE VALUE OF giRtosScale DEFINED IN THE HEADER

iFDec     =         i(gkFDec)*iscale
iFSus     =         i(gkFSus)
iFRel     =         i(gkFRel)*iscale
iFRel     =         iFRel > iARel ? iARel : iFRel
kcf_env   linsegr   1, iFDec, iFSus, iFRel, 0
kcf_env   expcurve  kcf_env, 8
kcf_oct   limit     octcps(icps*0.25) + gkF_OS + (gkFAmt*kcf_env*ivel), 4, 14
; asig clfilt  asig, cpsoct(kcf_oct), 0, 2     ;LOW PASS FILTER THE SOUND (SUBTRACTIVE SYNTHESIS)
asig      tone      asig, cpsoct(kcf_oct)   ; LOW PASS FILTER THE SOUND (SUBTRACTIVE SYNTHESIS)
gasend    =         gasend+asig

          endin

          instr     3                       ; Chorus Effect
gkChoMix  init      0.5                     ; Chorus: Mix, 0 to 1
gkChoRte  init      0.96                    ; Chorus: Rate, 0 to 20
gkChoDep  init      0.01                    ; Chorus: Depth, 0 to 0.1

          if gkChoMix==0 kgoto SKIP_CHORUS
kporttime linseg    0, 0.001, 1
kporttime =         kporttime/gkChoRte
kdlt1     randomi   ksmps/sr, gkChoDep, gkChoRte, 1
kdlt1     portk     kdlt1, kporttime
adlt1     interp    kdlt1
acho1     vdelay    gasend, adlt1*1000, 1*1000

kdlt2     randomi   ksmps/sr, gkChoDep, gkChoRte, 1
kdlt2     portk     kdlt2, kporttime
adlt2     interp    kdlt2
acho2     vdelay    gasend, adlt2*1000, 1*1000

kpan1     randomi   0, 1, gkChoRte, 1
kpan2     randomi   0, 1, gkChoRte, 1
a1L, a1R  pan2      acho1, kpan1
a2L, a2R  pan2      acho2, kpan2
achoL     =         a1L+a2L
achoR     =         a1R+a2R
          outs      (achoL*gkChoMix)*5.7, (achoR*gkChoMix)*5.7
SKIP_CHORUS:

          outs      gasend*5.7, gasend*5.7  ; SEND UN-CHORUSSED AUDIO TO THE OUTPUTS
          clear     gasend
          endin

          instr     1000                    ; Preset (change sliders when a new instrument is selected)
ktrig     changed   gkInstr
; gkInstr init 5
; ktrig  init 1
          if ktrig==1 then
          reinit    SetPreset
SetPreset:

; (N 'AAtt  'ADec'ASus'ARel'FAmt'FDec'FSus'FRel'F_OS'ChoMix'ChoDep'ChoRte)
          if i(gkInstr)==1 then
          chnset    0.0001, "AAtt"
          chnset    16.0, "ADec"
          chnset    0, "ASus"
          chnset    0.60, "ARel"
          chnset    4.8, "FAmt"
          chnset    2.01, "FDec"
          chnset    0, "FSus"
          chnset    0.60, "FRel"
          chnset    1, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; plucked string
          if i(gkInstr)==2 then
          chnset    0.0001, "AAtt"
          chnset    1.70, "ADec"
          chnset    0, "ASus"
          chnset    1.70, "ARel"
          chnset    2.02, "FAmt"
          chnset    0.27, "FDec"
          chnset    0, "FSus"
          chnset    0.27, "FRel"
          chnset    0, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; dahina
          if i(gkInstr)==3 then
          chnset    0.0001, "AAtt"
          chnset    0.45, "ADec"
          chnset    0, "ASus"
          chnset    0.45, "ARel"
          chnset    0.7, "FAmt"
          chnset    0.45, "FDec"
          chnset    0, "FSus"
          chnset    0.45, "FRel"
          chnset    0, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; banyan
          if i(gkInstr)==4 then
          chnset    0.0050, "AAtt"
          chnset    1.90, "ADec"
          chnset    0, "ASus"
          chnset    1.90, "ARel"
          chnset    3.5, "FAmt"
          chnset    1.27, "FDec"
          chnset    0, "FSus"
          chnset    1.27, "FRel"
          chnset    -2, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; xylophone
          if i(gkInstr)==5 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    3.00, "FDec"
          chnset    0, "FSus"
          chnset    3.00, "FRel"
          chnset    0.3, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; tibetan bowl (180mm)
          if i(gkInstr)==6 then
          chnset    0.0001, "AAtt"
          chnset    0.26, "ADec"
          chnset    0, "ASus"
          chnset    0.26, "ARel"
          chnset    8, "FAmt"
          chnset    0.05, "FDec"
          chnset    0, "FSus"
          chnset    0.05, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; spinel sphere with diameter of 3.6675mm
          if i(gkInstr)==7 then
          chnset    0.0001, "AAtt"
          chnset    7, "ADec"
          chnset    0, "ASus"
          chnset    7, "ARel"
          chnset    7.6, "FAmt"
          chnset    7, "FDec"
          chnset    0, "FSus"
          chnset    7, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; pot lid
          if i(gkInstr)==8 then
          chnset    0.0001, "AAtt"
          chnset    0.70, "ADec"
          chnset    0, "ASus"
          chnset    0.70, "ARel"
          chnset    8, "FAmt"
          chnset    0.47, "FDec"
          chnset    0, "FSus"
          chnset    0.47, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; red cedar wood plate
          if i(gkInstr)==9 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    6.00, "FDec"
          chnset    0, "FSus"
          chnset    6.00, "FRel"
          chnset    2, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; tubular bell
          if i(gkInstr)==10 then
          chnset    0.0001, "AAtt"
          chnset    0.70, "ADec"
          chnset    0, "ASus"
          chnset    0.70, "ARel"
          chnset    8, "FAmt"
          chnset    0.47, "FDec"
          chnset    0, "FSus"
          chnset    0.47, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; redwood wood plate
          if i(gkInstr)==11 then
          chnset    0.0001, "AAtt"
          chnset    0.70, "ADec"
          chnset    0, "ASus"
          chnset    0.70, "ARel"
          chnset    8, "FAmt"
          chnset    0.47, "FDec"
          chnset    0, "FSus"
          chnset    0.47, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; douglas fir wood plate
          if i(gkInstr)==12 then
          chnset    0.0001, "AAtt"
          chnset    0.70, "ADec"
          chnset    0, "ASus"
          chnset    0.70, "ARel"
          chnset    8, "FAmt"
          chnset    0.47, "FDec"
          chnset    0, "FSus"
          chnset    0.47, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; uniform wooden bar
          if i(gkInstr)==13 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    6.00, "FDec"
          chnset    0, "FSus"
          chnset    6.00, "FRel"
          chnset    2, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; uniform aluminum bar
          if i(gkInstr)==14 then
          chnset    0.01, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8.6, "FAmt"
          chnset    6.80, "FDec"
          chnset    0, "FSus"
          chnset    6.80, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; vibraphone 1
          if i(gkInstr)==15 then
          chnset    0.01, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8.6, "FAmt"
          chnset    6.80, "FDec"
          chnset    0, "FSus"
          chnset    6.80, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; vibraphone 2
          if i(gkInstr)==16 then
          chnset    0.0001, "AAtt"
          chnset    3.2, "ADec"
          chnset    0, "ASus"
          chnset    3.2, "ARel"
          chnset    5.6, "FAmt"
          chnset    2.90, "FDec"
          chnset    0, "FSus"
          chnset    2.90, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; Chladni plate
          if i(gkInstr)==17 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    3.00, "FDec"
          chnset    0, "FSus"
          chnset    3.00, "FRel"
          chnset    0.3, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; tibetan bowl (152 mm)
          if i(gkInstr)==18 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    3.00, "FDec"
          chnset    0, "FSus"
          chnset    3.00, "FRel"
          chnset    0.3, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.065, "ChoDep"
          chnset    0.13, "ChoRte"
          endif                             ; tibetan bowl (140 mm)
          if i(gkInstr)==19 then
          chnset    0.0001, "AAtt"
          chnset    7, "ADec"
          chnset    0, "ASus"
          chnset    7, "ARel"
          chnset    5.6, "FAmt"
          chnset    7, "FDec"
          chnset    0, "FSus"
          chnset    7, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; wine glass
          if i(gkInstr)==20 then
          chnset    0.0001, "AAtt"
          chnset    15, "ADec"
          chnset    0, "ASus"
          chnset    15, "ARel"
          chnset    5.6, "FAmt"
          chnset    12, "FDec"
          chnset    0, "FSus"
          chnset    12, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; small handbell
          if i(gkInstr)==21 then
          chnset    0.0001, "AAtt"
          chnset    15.0, "ADec"
          chnset    0, "ASus"
          chnset    15.0, "ARel"
          chnset    8, "FAmt"
          chnset    6.00, "FDec"
          chnset    0, "FSus"
          chnset    6.00, "FRel"
          chnset    2, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; albert clock bell belfast
          if i(gkInstr)==22 then
          chnset    0.0001, "AAtt"
          chnset    0.26, "ADec"
          chnset    0, "ASus"
          chnset    0.26, "ARel"
          chnset    8, "FAmt"
          chnset    0.05, "FDec"
          chnset    0, "FSus"
          chnset    0.05, "FRel"
          chnset    -4, "F_OS"
          chnset    0.5, "ChoMix"
          chnset    0.01, "ChoDep"
          chnset    0.96, "ChoRte"
          endif                             ; wood block
          rireturn
          endif
          endin
</CsInstruments>
<CsScore>
; i "CreateGEN09Tables" 0 0
i 1    0   36
i 3    0   36
i 1000 0.1 36
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
