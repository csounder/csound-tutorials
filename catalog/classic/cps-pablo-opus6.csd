<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-pablo-opus6.csd: Opus 6
; Frank Pablo. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr =44100
; kr = 4410
; ksmps = 10

garvb     init      0
garvb2    init      0
ga1       init      0                                           ; for instr4
ga2       init      0                                           ; for instr4

          instr     1

; rand envelope
krandamp  linseg    p82, p3*p83, p84, p3*p85, p86, p3*87, p88

; ORIGINAL LINE
kvol      linseg    0, .01, 0, p3*p14, p15, p3*p16, p15, p3*p17, 0, .01, 0
krand1    randi     krandamp, 1, .001
a1        oscil     kvol, p5 + krand1, 1
; FIRST 2 BRANCHES
kvol2     linseg    0, .01, 0, p3*p18, p19, p3*p20, p21, p3*p22, p21, p3*p23, 0, .01, 0
kfreq2    linseg    1, p3*p66, 1, p3*p67*2, p6*.7, p3*p67*.5, p6, .01, p6
; UP
krand2    randi     krandamp, 1, .002
a11       oscil     kvol2, p5 + kfreq2 + krand2, 1
; DOWN
krand3    randi     krandamp, 1, .003
a10       oscil     kvol2, p5 - kfreq2 + krand3, 1

; SECOND 4 BRANCHES
kvol4     linseg    0, .01, 0, p3*p24, p25, p3*p26, p27, p3*p28, p27, p3*p29, 0, .01, 0
kfreq4    linseg    0, p3*p68, 0, p3*p69, p7, 1, p7

; from a11
krand4    randi     krandamp, 1, .004
a111      oscil     kvol4, p5 + kfreq2 + kfreq4, 1
krand5    randi     krandamp, 1, .005
a110      oscil     kvol4, p5 + kfreq2 - kfreq4, 1

; from a10
krand6    randi     krandamp, 1, .006
a101      oscil     kvol4, p5 - kfreq2 + kfreq4, 1
krand7    randi     krandamp, 1, .007
a100      oscil     kvol4, p5 - kfreq2 - kfreq4, 1

; THIRD 8 BRANCHES
kvol8     linseg    0, .01, 0, p3*p30, p31, p3*p32, p33, p3*p34, p33, p3*p35, 0, .01, 0
kfreq8    linseg    0, p3*p70, 0, p3*p71, p8, 1, p8

; from a111
krand8    randi     krandamp, 1, .007
a1111     oscil     kvol8, p5 + kfreq2 + kfreq4 + kfreq8 + krand8, 1
krand9    randi     krandamp, 1, .008
a1110     oscil     kvol8, p5 + kfreq2 + kfreq4 - kfreq8 + krand9, 1
; from a110
krand10   randi     krandamp, 1, .009
a1101     oscil     kvol8, p5 + kfreq2 - kfreq4 + kfreq8 + krand10, 1
krand11   randi     krandamp, 1, .010
a1100     oscil     kvol8, p5 + kfreq2 - kfreq4 - kfreq8 + krand11, 1
; from a101
krand12   randi     krandamp, 1, .011
a1011     oscil     kvol8, p5 - kfreq2 + kfreq4 + kfreq8 + krand12, 1
krand13   randi     krandamp, 1, .012
a1010     oscil     kvol8, p5 - kfreq2 + kfreq4 - kfreq8 + krand13, 1
; from a100
krand14   randi     krandamp, 1, .013
a1001     oscil     kvol8, p5 - kfreq2 - kfreq4 + kfreq8 + krand14, 1
krand15   randi     krandamp, 1, .014
a1000     oscil     kvol8, p5 - kfreq2 - kfreq4 - kfreq8 + krand15, 1

; FOURTH 16 BRANCHES
kvol16    linseg    0, 0.1, 0, p3*p36, p37, p3*p38, p39, p3*p40, p39, p3*p41, 0, .01, 0
kfreq16   linseg    0, p3*p72, 0, p3*p73, p9, 1, p9
; from a1111
krand16   randi     krandamp, 1, .016
a11111    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand16, 1
krand17   randi     krandamp, 1, .017
a11110    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand17, 1

; from a1110
krand18   randi     krandamp, 1, .018
a11101    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand18, 1
krand19   randi     krandamp, 1, .019
a11100    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand19, 1

; from a1101
krand20   randi     krandamp, 1, .020
a11011    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand20, 1
krand21   randi     krandamp, 1, .021
a11010    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand20, 1

; from a1100
krand22   randi     krandamp, 1, .022
a11001    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand22, 1
krand23   randi     krandamp, 1, .023
a11000    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand23, 1

; from a1011
krand24   randi     krandamp, 1, .024
a10111    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand24, 1
krand25   randi     krandamp, 1, .025
a10110    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand25, 1
; from a1010
krand26   randi     krandamp, 1, .026
a10101    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand26, 1
krand27   randi     krandamp, 1, .027
a10100    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand27, 1

; from a1001
krand28   randi     krandamp, 1, .028
a10011    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand28, 1 ; 13
krand29   randi     krandamp, 1, .029
a10010    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand29, 1
; from a1000
krand30   randi     krandamp, 1, .030
a10001    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand30, 1
krand31   randi     krandamp, 1, .031
a10000    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand31, 1

; FIFTH 32 BRANCHES
kvol32    linseg    0, .01, 0, p3*p42, p43, p3*p44, p45, p3*p46, p45, p3*p47, 0, .01, 0
kfreq32   linseg    0, p3*p74, 0, p3*p75, p10, 1, p10

; from a11111
krand32   randi     krandamp, 1, .032
a111111   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand32, 1
krand33   randi     krandamp, 1, .033
a111110   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand33, 1

; from a11110
krand34   randi     krandamp, 1, .034
a111101   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand34, 1
krand35   randi     krandamp, 1, .035
a111100   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand35, 1

; from a11101
krand36   randi     krandamp, 1, .036
a111011   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand36, 1 ; 5
krand37   randi     krandamp, 1, .037
a111010   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand37, 1

; from a11100
krand38   randi     krandamp, 1, .038
a111001   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand38, 1
krand39   randi     krandamp, 1, .039
a111000   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand39, 1

a32a      =         a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

; from a11011
krand40   randi     krandamp, 1, .040
a110111   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand40, 1 ; 9
krand41   randi     krandamp, 1, .041
a110110   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand41, 1

; from a11010
krand42   randi     krandamp, 1, .042
a110101   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand42, 1
krand43   randi     krandamp, 1, .043
a110100   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand43, 1

; from a11001
krand44   randi     krandamp, 1, .044
a110011   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand44, 1 ; 13
krand45   randi     krandamp, 1, .045
a110010   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand45, 1

; from a11000
krand46   randi     krandamp, 1, .046
a110001   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand46, 1 ; 15
krand47   randi     krandamp, 1, .047
a110000   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand47, 1

a32b      =         a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

; from a10111
krand48   randi     krandamp, 1, .048
a101111   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand48, 1
krand49   randi     krandamp, 1, .049
a101110   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand49, 1

; from a10110
krand49   randi     krandamp, 1, .049
a101101   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand49, 1 ; 19
krand50   randi     krandamp, 1, .050
a101100   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand50, 1

; from a10101
krand50   randi     krandamp, 1, .050
a101011   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand50, 1 ; 21
krand51   randi     krandamp, 1, .051
a101010   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand51, 1

; from a10100
krand52   randi     krandamp, 1, .052
a101001   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand52, 1 ; 23
krand53   randi     krandamp, 1, .053
a101000   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand53, 1

a32c      =         a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

; from a10011
krand54   randi     krandamp, 1, .054
a100111   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand54, 1
krand55   randi     krandamp, 1, .055
a100110   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand55, 1

; from a10010
krand56   randi     krandamp, 1, .056
a100101   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand56, 1 ; 27
krand57   randi     krandamp, 1, .057
a100100   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand57, 1

; from a10001
krand58   randi     krandamp, 1, .058
a100011   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand58, 1
krand59   randi     krandamp, 1, .059
a100010   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand59, 1

; from a10000
krand60   randi     krandamp, 1, .060
a100001   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand60, 1
krand61   randi     krandamp, 1, .061
a100000   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand61, 1

a32d      =         a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

; SIXTH 64 BRANCHES
kvol64    linseg    0, .01, 0, p3*p48, p49, p3*p50, p51, p3*p52, p51, p3*p53, 0, .01, 0
kfreq64   linseg    0, p3*p76, 0, p3*p77, p11, 1, p11

; from a111111
krand62   randi     krandamp, 1, .062
a1111111  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand62, 1
krand63   randi     krandamp, 1, .063
a1111110  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand63, 1 ; 2

; from a111110
krand64   randi     krandamp, 1, .064
a1111101  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand64, 1
krand65   randi     krandamp, 1, .065
a1111100  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand65, 1 ; 4

; from a111101
krand66   randi     krandamp, 1, .066
a1111011  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand66, 1
krand67   randi     krandamp, 1, .067
a1111010  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand67, 1 ; 6

; from a111100
krand68   randi     krandamp, 1, .068
a1111001  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand68, 1
krand69   randi     krandamp, 1, .069
a1111000  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand69, 1 ; 8

a64a      =         a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

; from a111011
krand70   randi     krandamp, 1, .070
a1110111  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand70, 1
krand71   randi     krandamp, 1, .071
a1110110  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand71, 1

; from a111010
krand72   randi     krandamp, 1, .072
a1110101  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand72, 1 ; 12
krand73   randi     krandamp, 1, .073
a1110100  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand73, 1

; from a111001
krand74   randi     krandamp, 1, .074
a1110011  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand74, 1
krand75   randi     krandamp, 1, .075
a1110010  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand75, 1

; from a111000
krand76   randi     krandamp, 1, .076
a1110001  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand76, 1 ; 16
krand77   randi     krandamp, 1, .077
a1110000  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand77, 1

a64b      =         a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

; from a110111
krand78   randi     krandamp, 1, .078
a1101111  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand78, 1
krand79   randi     krandamp, 1, .079
a1101110  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand79, 1

; from a110110
krand80   randi     krandamp, 1, .080
a1101101  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand80, 1 ; 20
krand81   randi     krandamp, 1, .081
a1101100  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand81, 1

; from a110101
krand82   randi     krandamp, 1, .082
a1101011  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand82, 1
krand83   randi     krandamp, 1, .083
a1101010  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand83, 1

; from a110100
krand84   randi     krandamp, 1, .084
a1101001  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand84, 1 ; 24
krand85   randi     krandamp, 1, .085
a1101000  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand85, 1

a64c      =         a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

; from a110011
krand86   randi     krandamp, 1, .086
a1100111  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand86, 1
krand87   randi     krandamp, 1, .087
a1100110  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand87, 1 ; 26

; from a110010
krand88   randi     krandamp, 1, .088
a1100101  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand88, 1
krand89   randi     krandamp, 1, .089
a1100100  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand89, 1 ; 28

; from a110001
krand90   randi     krandamp, 1, .090
a1100011  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand90, 1
krand91   randi     krandamp, 1, .091
a1100010  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand91, 1 ; 30

; from a110000
krand92   randi     krandamp, 1, .092
a1100001  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand92, 1
krand93   randi     krandamp, 1, .093
a1100000  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand93, 1 ; 32

a64d      =         a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

; from a101111
krand94   randi     krandamp, 1, .094
a1011111  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand94, 1
krand95   randi     krandamp, 1, .095
a1011110  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand95, 1

; from a101110
krand96   randi     krandamp, 1, .096
a1011101  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand96, 1
krand97   randi     krandamp, 1, .097
a1011100  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand97, 1 ; 36

; from a101101
krand98   randi     krandamp, 1, .098
a1011011  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand98, 1
krand99   randi     krandamp, 1, .099
a1011010  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand99, 1

; from a101100
krand100  randi     krandamp, 1, .100
a1011001  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand100, 1
krand101  randi     krandamp, 1, .101
a1011000  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand101, 1 ; 40

a64e      =         a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

; from a101011
krand102  randi     krandamp, 1, .103
a1010111  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand102, 1
krand103  randi     krandamp, 1, .103
a1010110  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand103, 1

; from a101010
krand104  randi     krandamp, 1, .104
a1010101  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand104, 1
krand105  randi     krandamp, 1, .105
a1010100  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand105, 1 ; 44

; from a101001
krand106  randi     krandamp, 1, .106
a1010011  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand106, 1
krand107  randi     krandamp, 1, .107
a1010010  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand107, 1

; from a101000
krand108  randi     krandamp, 1, .108
a1010001  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand108, 1
krand109  randi     krandamp, 1, .109
a1010000  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand109, 1 ; 48

a64f      =         a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

; from a100111
krand110  randi     krandamp, 1, .110
a1001111  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand110, 1
krand111  randi     krandamp, 1, .111
a1001110  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand111, 1

; from a100110
krand111  randi     krandamp, 1, .111
a1001101  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand111, 1
krand112  randi     krandamp, 1, .112
a1001100  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand112, 1 ; 52

; from a100101
krand113  randi     krandamp, 1, .113
a1001011  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand113, 1
krand114  randi     krandamp, 1, .114
a1001010  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand114, 1

; from a100100
krand115  randi     krandamp, 1, .115
a1001001  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand115, 1
krand116  randi     krandamp, 1, .116
a1001000  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand115, 1 ; 56

a64g      =         a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

; from a100011
krand117  randi     krandamp, 1, .117
a1000111  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand117, 1
krand118  randi     krandamp, 1, .118
a1000110  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand118, 1

; from a100010
krand119  randi     krandamp, 1, .119
a1000101  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand119, 1
krand120  randi     krandamp, 1, .120
a1000100  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand120, 1 ; 60

; from a100001
krand1200 randi     krandamp, 1, .120
a1000011  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand1200, 1
krand121  randi     krandamp, 1, .121
a1000010  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand121, 1

; from a100000
krand122  randi     krandamp, 1, .122
a1000001  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand122, 1
krand123  randi     krandamp, 1, .123
a1000000  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand123, 1 ; 64

a64h      =         a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

; SEVENTH 128 BRANCHES

kvol128   linseg    0, .01, 0, p3*p54, p55, p3*p56, p57, p3*p58, p57, p3*p59, 0, .01, 0
kfreq128  linseg    0, p3*p78, 0, p3*p79, p12, 1, p12

; from a1111111
krand124  randi     krandamp, 1, .124
a11111111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand124, 1
krand125  randi     krandamp, 1, .125
a11111110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand125, 1 ; 2

; from a1111110
krand126  randi     krandamp, 1, .126
a11111101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand126, 1
krand127  randi     krandamp, 1, .127
a11111100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand127, 1 ; 4

; from a1111101
krand128  randi     krandamp, 1, .128
a11111011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand128, 1
krand129  randi     krandamp, 1, .129
a11111010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand129, 1 ; 6

; from a1111100
krand130  randi     krandamp, 1, .130
a11111001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand130, 1
krand131  randi     krandamp, 1, .131
a11111000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand131, 1 ; 8

a128a     =         a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

; from a1111011
krand132  randi     krandamp, 1, .132
a11110111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand132, 1
krand133  randi     krandamp, 1, .133
a11110110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand133, 1 ; 10

; from a1111010
krand134  randi     krandamp, 1, .134
a11110101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand134, 1
krand135  randi     krandamp, 1, .135
a11110100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand135, 1 ; 12

; from a1111001
krand136  randi     krandamp, 1, .136
a11110011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand136, 1
krand137  randi     krandamp, 1, .137
a11110010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand137, 1 ; 14

; from a1111000
krand138  randi     krandamp, 1, .138
a11110001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand138, 1
krand139  randi     krandamp, 1, .139
a11110000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand139, 1 ; 16

a128b     =         a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

; from a1110111
krand140  randi     krandamp, 1, .140
a11101111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand140, 1
krand141  randi     krandamp, 1, .141
a11101110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand141, 1 ; 18

; from a1110110
krand142  randi     krandamp, 1, .142
a11101101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand142, 1
krand143  randi     krandamp, 1, .143
a11101100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand143, 1 ; 20

; from a1110101
krand144  randi     krandamp, 1, .144
a11101011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand144, 1
krand145  randi     krandamp, 1, .145
a11101010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand145, 1 ; 22

; from a1110100
krand146  randi     krandamp, 1, .146
a11101001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand146, 1
krand147  randi     krandamp, 1, .147
a11101000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand147, 1 ; 24

a128c     =         a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

; from a1110011
krand148  randi     krandamp, 1, .148
a11100111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand148, 1
krand149  randi     krandamp, 1, .149
a11100110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand149, 1 ; 26

; from a1110010
krand150  randi     krandamp, 1, .150
a11100101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand150, 1
krand151  randi     krandamp, 1, .151
a11100100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand151, 1 ; 28

; from a1110001
krand152  randi     krandamp, 1, .152
a11100011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand152, 1
krand153  randi     krandamp, 1, .153
a11100010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand153, 1 ; 30

; from a1110000
krand154  randi     krandamp, 1, .154
a11100001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand154, 1
krand155  randi     krandamp, 1, .155
a11100000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand155, 1 ; 32

a128d     =         a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

; from a1101111
krand156  randi     krandamp, 1, .156
a11011111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand156, 1
krand157  randi     krandamp, 1, .157
a11011110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand157, 1 ; 34

; from a1101110
krand158  randi     krandamp, 1, .158
a11011101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand158, 1
krand159  randi     krandamp, 1, .159
a11011100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand159, 1 ; 36

; from a1101101
krand160  randi     krandamp, 1, .160
a11011011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 + kfreq128 + krand160, 1
krand161  randi     krandamp, 1, .161
a11011010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 - kfreq128 + krand161, 1 ; 38

; from a1101100
krand162  randi     krandamp, 1, .162
a11011001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand162, 1
krand163  randi     krandamp, 1, .163
a11011000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand163, 1 ; 40

a128e     =         a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

; from a1101011
krand164  randi     krandamp, 1, .164
a11010111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand164, 1
krand165  randi     krandamp, 1, .165
a11010110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand165, 1 ; 42

; from a1101010
krand166  randi     krandamp, 1, .166
a11010101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand166, 1
krand167  randi     krandamp, 1, .167
a11010100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand167, 1 ; 44

; from a1101001
krand168  randi     krandamp, 1, .168
a11010011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand168, 1
krand169  randi     krandamp, 1, .169
a11010010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand169, 1 ; 46

; from a1101000
krand170  randi     krandamp, 1, .170
a11010001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand170, 1
krand171  randi     krandamp, 1, .171
a11010000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand171, 1 ; 48

a128f     =         a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

; from a1100111
krand172  randi     krandamp, 1, .172
a11001111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand172, 1
krand173  randi     krandamp, 1, .173
a11001110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand173, 1 ; 50

; from a1100110
krand174  randi     krandamp, 1, .174
a11001101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand174, 1
krand175  randi     krandamp, 1, .175
a11001100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand175, 1 ; 52

; from a1100101
krand176  randi     krandamp, 1, .176
a11001011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand176, 1
krand177  randi     krandamp, 1, .177
a11001010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand177, 1 ; 54

; from a1100100
krand178  randi     krandamp, 1, .178
a11001001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand178, 1
krand179  randi     krandamp, 1, .179
a11001000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand179, 1 ; 56

a128g     =         a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

; from a1100011
krand180  randi     krandamp, 1, .180
a11000111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand180, 1
krand181  randi     krandamp, 1, .181
a11000110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand181, 1 ; 58

; from a1100010
krand182  randi     krandamp, 1, .182
a11000101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand182, 1
krand183  randi     krandamp, 1, .183
a11000100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand183, 1 ; 60

; from a1100001
krand184  randi     krandamp, 1, .184
a11000011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand184, 1
krand185  randi     krandamp, 1, .185
a11000010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand185, 1 ; 62

; from a1100000
krand186  randi     krandamp, 1, .186
a11000001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand186, 1
krand187  randi     krandamp, 1, .187
a11000000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand187, 1 ; 64

a128h     =         a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

; from a1011111
krand188  randi     krandamp, 1, .188
a10111111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand188, 1
krand189  randi     krandamp, 1, .189
a10111110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand189, 1 ; 66

; from a1011110
krand190  randi     krandamp, 1, .190
a10111101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand190, 1
krand191  randi     krandamp, 1, .191
a10111100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand191, 1 ; 68

; from a1011101
krand192  randi     krandamp, 1, .192
a10111011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand192, 1
krand193  randi     krandamp, 1, .193
a10111010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand193, 1 ; 70

; from a1011100
krand194  randi     krandamp, 1, .194
a10111001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand194, 1
krand195  randi     krandamp, 1, .195
a10111000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand195, 1 ; 72

a128i     =         a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

; from a1011011
krand196  randi     krandamp, 1, .196
a10110111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand196, 1
krand197  randi     krandamp, 1, .197
a10110110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand197, 1 ; 74

; from a1011010
krand198  randi     krandamp, 1, .198
a10110101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand198, 1
krand199  randi     krandamp, 1, .199
a10110100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand199, 1 ; 76

; from a1011001
krand200  randi     krandamp, 1, .200
a10110011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand200, 1
krand201  randi     krandamp, 1, .201
a10110010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand201, 1 ; 78

; from a1011000
krand202  randi     krandamp, 1, .202
a10110001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand202, 1
krand203  randi     krandamp, 1, .203
a10110000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand203, 1 ; 80

a128j     =         a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

; from a1010111
krand204  randi     krandamp, 1, .204
a10101111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand204, 1
krand205  randi     krandamp, 1, .205
a10101110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand205, 1 ; 82

; from a1010110
krand206  randi     krandamp, 1, .206
a10101101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand206, 1
krand207  randi     krandamp, 1, .207
a10101100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand207, 1 ; 84

; from a1010101
krand207  randi     krandamp, 1, .207
a10101011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand207, 1
krand208  randi     krandamp, 1, .208
a10101010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand208, 1 ; 86

; from a1010100
krand209  randi     krandamp, 1, .209
a10101001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand209, 1
krand210  randi     krandamp, 1, .210
a10101000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand210, 1 ; 88

a128k     =         a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

; from a1010011
krand211  randi     krandamp, 1, .211
a10100111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand211, 1
krand212  randi     krandamp, 1, .212
a10100110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand212, 1 ; 90

; from a1010010
krand213  randi     krandamp, 1, .213
a10100101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand213, 1
krand214  randi     krandamp, 1, .214
a10100100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand214, 1 ; 92

; from a1010001
krand215  randi     krandamp, 1, .215
a10100011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand215, 1
krand216  randi     krandamp, 1, .216
a10100010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand216, 1 ; 94

; from a1010000
krand217  randi     krandamp, 1, .217
a10100001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand217, 1
krand218  randi     krandamp, 1, .218
a10100000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand218, 1 ; 96

a128l     =         a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

; from a1001111
krand219  randi     krandamp, 1, .219
a10011111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand219, 1
krand220  randi     krandamp, 1, .221
a10011110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand220, 1 ; 98

; from a1001110
krand221  randi     krandamp, 1, .221
a10011101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand221, 1
krand222  randi     krandamp, 1, .222
a10011100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand222, 1 ; 100

; from a1001101
krand223  randi     krandamp, 1, .223
a10011011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand223, 1
krand224  randi     krandamp, 1, .224
a10011010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand224, 1 ; 102

; from a1001100
krand224  randi     krandamp, 1, .224
a10011001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand224, 1
krand225  randi     krandamp, 1, .225
a10011000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand225, 1 ; 104

a128m     =         a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

; from a1001011
krand226  randi     krandamp, 1, .226
a10010111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand226, 1
krand227  randi     krandamp, 1, .227
a10010110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand227, 1 ; 106

; from a1001010
krand228  randi     krandamp, 1, .228
a10010101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand228, 1
krand229  randi     krandamp, 1, .229
a10010100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand229, 1 ; 108

; from a1001001
krand230  randi     krandamp, 1, .230
a10010011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand230, 1
krand231  randi     krandamp, 1, .231
a10010010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand231, 1 ; 110

; from a1001000
krand232  randi     krandamp, 1, .232
a10010001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand232, 1
krand233  randi     krandamp, 1, .233
a10010000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand233, 1 ; 112

a128n     =         a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

; from a1000111
krand234  randi     krandamp, 1, .234
a10001111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand234, 1
krand235  randi     krandamp, 1, .235
a10001110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand235, 1 ; 114

; from a1000110
krand236  randi     krandamp, 1, .236
a10001101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand236, 1
krand237  randi     krandamp, 1, .237
a10001100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand237, 1 ; 116

; from a1000101
krand238  randi     krandamp, 1, .238
a10001011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand238, 1
krand239  randi     krandamp, 1, .239
a10001010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand239, 1 ; 118

; from a1000100
krand240  randi     krandamp, 1, .240
a10001001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand240, 1
krand241  randi     krandamp, 1, .241
a10001000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand241, 1 ; 120

a128o     =         a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

; from a1000011
krand242  randi     krandamp, 1, .242
a10000111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand242, 1
krand243  randi     krandamp, 1, .243
a10000110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand243, 1 ; 122

; from a1000010
krand244  randi     krandamp, 1, .244
a10000101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand244, 1
krand245  randi     krandamp, 1, .245
a10000100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand245, 1 ; 124

; from a1000001
krand246  randi     krandamp, 1, .246
a10000011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand246, 1
krand247  randi     krandamp, 1, .247
a10000010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand247, 1 ; 126

; from a1000000
krand247  randi     krandamp, 1, .247
a10000001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand247, 1
krand248  randi     krandamp, 1, .248
a10000000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand248, 1 ; 128

a128p     =         a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000
; EIGHT 256 BRANCHES

kvol256   linseg    0, .01, 0, p3*p60, p61, p3*p62, p63, p3*p64, p63, p3*p65, 0, .01, 0
kfreq256  linseg    0, p3*p80, 0, p3*p81, p13, 1, p13

; from a11111111
krand249  randi     krandamp, 1, .249
a111111111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand249, 1
krand2490 randi     krandamp, 1, .2491
a111111110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand2490, 1 ; 2

; from a11111110
krand250  randi     krandamp, 1, .250
a111111101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand250, 1
krand251  randi     krandamp, 1, .251
a111111100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand251, 1 ; 4

; from a11111101
krand252  randi     krandamp, 1, .252
a111111011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand252, 1
krand253  randi     krandamp, 1, .253
a111111010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand253, 1 ; 6

; from a11111100
krand254  randi     krandamp, 1, .254
a111111001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand254, 1
krand255  randi     krandamp, 1, .255
a111111000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand255, 1 ; 8

a256a     =         a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

; from a11111011
krand256  randi     krandamp, 1, .256
a111110111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand256, 1
krand257  randi     krandamp, 1, .257
a111110110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand257, 1 ; 10

; from a11111010
krand258  randi     krandamp, 1, .258
a111110101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand258, 1
krand259  randi     krandamp, 1, .259
a111110100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand259, 1 ; 12

; from a11111001
krand260  randi     krandamp, 1, .260
a111110011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand260, 1
krand261  randi     krandamp, 1, .261
a111110010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand261, 1 ; 14

; from a11111000
krand262  randi     krandamp, 1, .262
a111110001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand262, 1
krand263  randi     krandamp, 1, .263
a111110000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand263, 1 ; 16

a256b     =         a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

; from a11110111
krand264  randi     krandamp, 1, .264
a111101111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand264, 1
krand265  randi     krandamp, 1, .265
a111101110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand265, 1 ; 18

; from a11110110
krand266  randi     krandamp, 1, .266
a111101101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand266, 1
krand267  randi     krandamp, 1, .267
a111101100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand267, 1 ; 20

; from a11110101
krand268  randi     krandamp, 1, .268
a111101011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand268, 1
krand269  randi     krandamp, 1, .269
a111101010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand269, 1 ; 22

; from a11110100
krand270  randi     krandamp, 1, .270
a111101001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand270, 1
krand271  randi     krandamp, 1, .271
a111101000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand271, 1 ; 24

a256c     =         a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

; from a11110011
krand272  randi     krandamp, 1, .272
a111100111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand272, 1
krand273  randi     krandamp, 1, .273
a111100110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand273, 1 ; 26

; from a11110010
krand274  randi     krandamp, 1, .274
a111100101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand274, 1
krand275  randi     krandamp, 1, .275
a111100100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand275, 1 ; 28

; from a11110001
krand276  randi     krandamp, 1, .276
a111100011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand276, 1
krand2760 randi     krandamp, 1, .2760
a111100010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand2760, 1 ; 30

; from a11110000
krand277  randi     krandamp, 1, .277
a111100001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand277, 1
krand278  randi     krandamp, 1, .278
a111100000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand278, 1 ; 32

a256d     =         a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

; from a11101111
krand279  randi     krandamp, 1, .279
a111011111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand279, 1
krand280  randi     krandamp, 1, .280
a111011110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand280, 1 ; 34

; from a11101110
krand281  randi     krandamp, 1, .281
a111011101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand281, 1
krand282  randi     krandamp, 1, .282
a111011100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand282, 1 ; 36

; from a11101101
krand283  randi     krandamp, 1, .283
a111011011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand283, 1
krand284  randi     krandamp, 1, .284
a111011010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand284, 1 ; 38

; from a11101100
krand285  randi     krandamp, 1, .285
a111011001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand285, 1
krand286  randi     krandamp, 1, .286
a111011000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand286, 1 ; 40

a256e     =         a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

; from a11101011
krand287  randi     krandamp, 1, .287
a111010111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand287, 1
krand288  randi     krandamp, 1, .288
a111010110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand288, 1 ; 42

; from a11101010
krand289  randi     krandamp, 1, .289
a111010101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand289, 1
krand290  randi     krandamp, 1, .290
a111010100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand290, 1 ; 44

; from a11101001
krand291  randi     krandamp, 1, .291
a111010011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand291, 1
krand292  randi     krandamp, 1, .292
a111010010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand292, 1 ; 46

; from a11101000
krand293  randi     krandamp, 1, .293
a111010001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand293, 1
krand294  randi     krandamp, 1, .294
a111010000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand294, 1 ; 48

a256f     =         a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

; from a11100111
krand295  randi     krandamp, 1, .295
a111001111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand295, 1
krand296  randi     krandamp, 1, .296
a111001110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand296, 1 ; 50

; from a11100110
krand297  randi     krandamp, 1, .297
a111001101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand297, 1
krand298  randi     krandamp, 1, .298
a111001100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand298, 1 ; 52

; from a11100101
krand299  randi     krandamp, 1, .299
a111001011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand299, 1
krand300  randi     krandamp, 1, .300
a111001010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand300, 1 ; 54

; from a11100100
krand301  randi     krandamp, 1, .301
a111001001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand301, 1
krand302  randi     krandamp, 1, .302
a111001000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand302, 1 ; 56

a256g     =         a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

; from a11100011
krand303  randi     krandamp, 1, .303
a111000111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand303, 1
krand304  randi     krandamp, 1, .305
a111000110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand304, 1 ; 58

; from a11100010
krand305  randi     krandamp, 1, .305
a111000101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand305, 1
krand306  randi     krandamp, 1, .306
a111000100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand306, 1 ; 60

; from a11100001
krand307  randi     krandamp, 1, .307
a111000011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand307, 1
krand308  randi     krandamp, 1, .308
a111000010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand308, 1 ; 62

; from a11100000
krand309  randi     krandamp, 1, .309
a111000001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand309, 1
krand310  randi     krandamp, 1, .310
a111000000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand310, 1 ; 64

a256h     =         a111000111 + a111000110 + a111000101 + a111000100 + a111000011 + a111000010 + a111000001 + a111000000

; from a11011111
krand311  randi     krandamp, 1, .311
a110111111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand311, 1
krand312  randi     krandamp, 1, .312
a110111110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand312, 1 ; 66

; from a11011110
krand313  randi     krandamp, 1, .313
a110111101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand313, 1
krand314  randi     krandamp, 1, .314
a110111100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand314, 1 ; 68

; from a11011101
krand315  randi     krandamp, 1, .315
a110111011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand315, 1
krand316  randi     krandamp, 1, .316
a110111010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand316, 1 ; 70

; from a11011100
krand317  randi     krandamp, 1, .317
a110111001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand317, 1
krand318  randi     krandamp, 1, .318
a110111000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand318, 1 ; 72

a256i     =         a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

; from a11011011
krand319  randi     krandamp, 1, .319
a110110111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand319, 1
krand320  randi     krandamp, 1, .320
a110110110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand320, 1 ; 74

; from a11011010
krand321  randi     krandamp, 1, .321
a110110101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand321, 1
krand322  randi     krandamp, 1, .322
a110110100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand322, 1 ; 76

; from a11011001
krand323  randi     krandamp, 1, .323
a110110011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand323, 1
krand324  randi     krandamp, 1, .324
a110110010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand324, 1 ; 78

; from a11011000
krand325  randi     krandamp, 1, .325
a110110001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand325, 1
krand326  randi     krandamp, 1, .326
a110110000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand326, 1 ; 80

a256j     =         a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

; from a11010111
krand327  randi     krandamp, 1, .327
a110101111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand327, 1
krand328  randi     krandamp, 1, .328
a110101110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand328, 1 ; 82

; from a11010110
krand329  randi     krandamp, 1, .329
a110101101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand329, 1
krand330  randi     krandamp, 1, .330
a110101100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand330, 1 ; 84

a256k     =         a110101111 + a110101110 + a110101101 + a110101100

; from a11010101
krand331  randi     krandamp, 1, .331
a110101011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand331, 1
krand332  randi     krandamp, 1, .332
a110101010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand332, 1 ; 86

; from a11010100
krand333  randi     krandamp, 1, .333
a110101001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand333, 1
krand334  randi     krandamp, 1, .334
a110101000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand334, 1 ; 88

; from a11010011
krand335  randi     krandamp, 1, .335
a110100111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand335, 1
krand336  randi     krandamp, 1, .336
a110100110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand336, 1 ; 90

; from a11010010
krand337  randi     krandamp, 1, .337
a110100101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand337, 1
krand338  randi     krandamp, 1, .338
a110100100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand338, 1 ; 92

a256l     =         a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

; from a11010001
krand339  randi     krandamp, 1, .339
a110100011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand339, 1
krand341  randi     krandamp, 1, .341
a110100010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand341, 1 ; 94

; from a11010000
krand342  randi     krandamp, 1, .342
a110100001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand342, 1
krand343  randi     krandamp, 1, .343
a110100000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand343, 1 ; 96

; from a11001111
krand344  randi     krandamp, 1, .344
a110011111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand344, 1
krand345  randi     krandamp, 1, .345
a110011110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand345, 1 ; 98

; from a11001110
krand346  randi     krandamp, 1, .346
a110011101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand346, 1
krand347  randi     krandamp, 1, .347
a110011100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand347, 1 ; 100

a256m     =         a110100011 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

; from a11001101
krand348  randi     krandamp, 1, .348
a110011011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand348, 1
krand349  randi     krandamp, 1, .349
a110011010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand349, 1 ; 102

; from a11001100
krand350  randi     krandamp, 1, .350
a110011001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand350, 1
krand351  randi     krandamp, 1, .351
a110011000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand351, 1 ; 104

; from a11001011
krand352  randi     krandamp, 1, .352
a110010111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand352, 1
krand353  randi     krandamp, 1, .353
a110010110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand353, 1 ; 106

; from a11001010
krand354  randi     krandamp, 1, .354
a110010101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand354, 1
krand355  randi     krandamp, 1, .355
a110010100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand355, 1 ; 108

a256n     =         a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

; from a11001001
krand356  randi     krandamp, 1, .356
a110010011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand356, 1
krand357  randi     krandamp, 1, .357
a110010010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand357, 1 ; 110

; from a11001000
krand358  randi     krandamp, 1, .358
a110010001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand358, 1
krand359  randi     krandamp, 1, .359
a110010000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand359, 1 ; 112

; from a11000111
krand360  randi     krandamp, 1, .360
a110001111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand360, 1
krand361  randi     krandamp, 1, .361
a110001110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand361, 1 ; 114

; from a11000110
krand362  randi     krandamp, 1, .362
a110001101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand362, 1
krand3633 randi     krandamp, 1, .3633
a110001100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand3633, 1 ; 116

a256o     =         a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

; from a11000101
krand363  randi     krandamp, 1, .363
a110001011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand363, 1
krand364  randi     krandamp, 1, .364
a110001010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand364, 1 ; 118

; from a11000100
krand365  randi     krandamp, 1, .365
a110001001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand365, 1
krand366  randi     krandamp, 1, .366
a110001000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand366, 1 ; 120

; from a11000011
krand367  randi     krandamp, 1, .367
a110000111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand367, 1
krand368  randi     krandamp, 1, .368
a110000110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand368, 1 ; 122

; from a11000010
krand369  randi     krandamp, 1, .369
a110000101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand369, 1
krand370  randi     krandamp, 1, .370
a110000100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand370, 1 ; 124

a256p     =         a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

; from a11000001
krand371  randi     krandamp, 1, .371
a110000011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand371, 1
krand372  randi     krandamp, 1, .372
a110000010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand372, 1 ; 126

; from a11000000
krand373  randi     krandamp, 1, .373
a110000001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand373, 1
krand374  randi     krandamp, 1, .374
a110000000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand374, 1 ; 128

; from a10111111
krand375  randi     krandamp, 1, .375
a101111111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand375, 1
krand376  randi     krandamp, 1, .376
a101111110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand376, 1 ; 130

; from a10111110
krand377  randi     krandamp, 1, .377
a101111101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand377, 1
krand378  randi     krandamp, 1, .378
a101111100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand378, 1 ; 132

a256q     =         a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

; from a10111101
krand379  randi     krandamp, 1, .379
a101111011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand379, 1
krand380  randi     krandamp, 1, .380
a101111010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand380, 1 ; 134

; from a10111100
krand381  randi     krandamp, 1, .381
a101111001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand381, 1
krand382  randi     krandamp, 1, .382
a101111000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand382, 1 ; 136

; from a10111011
krand383  randi     krandamp, 1, .383
a101110111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand383, 1
krand384  randi     krandamp, 1, .384
a101110110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand384, 1 ; 138

; from a10111010
krand385  randi     krandamp, 1, .385
a101110101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand385, 1
krand386  randi     krandamp, 1, .386
a101110100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand386, 1 ; 140

a256r     =         a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

; from a10111001
krand387  randi     krandamp, 1, .387
a101110011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand387, 1
krand388  randi     krandamp, 1, .388
a101110010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand388, 1 ; 142

; from a10111000
krand389  randi     krandamp, 1, .389
a101110001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand389, 1
krand390  randi     krandamp, 1, .390
a101110000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand390, 1 ; 144

; from a10110111
krand391  randi     krandamp, 1, .391
a101101111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand391, 1
krand392  randi     krandamp, 1, .392
a101101110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand392, 1 ; 146

; from a10110110
krand393  randi     krandamp, 1, .393
a101101101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand393, 1
krand394  randi     krandamp, 1, .394
a101101100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand394, 1 ; 148

a256s     =         a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

; from a10110101
krand395  randi     krandamp, 1, .395
a101101011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand395, 1
krand396  randi     krandamp, 1, .396
a101101010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand396, 1 ; 150

; from a10110100
krand397  randi     krandamp, 1, .397
a101101001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand397, 1
krand398  randi     krandamp, 1, .398
a101101000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand398, 1 ; 152

; from a10110011
krand399  randi     krandamp, 1, .399
a101100111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand399, 1
krand400  randi     krandamp, 1, .400
a101100110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand400, 1 ; 154

; from a10110010
krand401  randi     krandamp, 1, .401
a101100101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand401, 1
krand402  randi     krandamp, 1, .402
a101100100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand402, 1 ; 156

a256t     =         a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

; from a10110001
krand403  randi     krandamp, 1, .403
a101100011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand403, 1
krand404  randi     krandamp, 1, .404
a101100010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand404, 1 ; 158

; from a10110000
krand405  randi     krandamp, 1, .405
a101100001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand405, 1
krand406  randi     krandamp, 1, .406
a101100000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand406, 1 ; 160

; from a10101111
krand407  randi     krandamp, 1, .407
a101011111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand407, 1
krand408  randi     krandamp, 1, .408
a101011110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand408, 1 ; 162

; from a10101110
krand409  randi     krandamp, 1, .409
a101011101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand409, 1
krand410  randi     krandamp, 1, .410
a101011100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand410, 1 ; 164

a256u     =         a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

; from a10101101
krand411  randi     krandamp, 1, .411
a101011011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand411, 1
krand412  randi     krandamp, 1, .412
a101011010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand412, 1 ; 166

; from a10101100
krand413  randi     krandamp, 1, .413
a101011001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand413, 1
krand414  randi     krandamp, 1, .414
a101011000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand414, 1 ; 168

; from a10101011
krand415  randi     krandamp, 1, .415
a101010111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand415, 1
krand416  randi     krandamp, 1, .416
a101010110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand416, 1 ; 170

; from a10101010
krand417  randi     krandamp, 1, .417
a101010101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand417, 1
krand418  randi     krandamp, 1, .418
a101010100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand418, 1 ; 172

a256v     =         a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

; from a10101001
krand419  randi     krandamp, 1, .419
a101010011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand419, 1
krand420  randi     krandamp, 1, .420
a101010010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand420, 1 ; 174

; from a10101000
krand421  randi     krandamp, 1, .421
a101010001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand421, 1
krand423  randi     krandamp, 1, .423
a101010000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand423, 1 ; 176

; from a10100111
krand424  randi     krandamp, 1, .424
a101001111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand424, 1
krand425  randi     krandamp, 1, .425
a101001110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand425, 1 ; 178

; from a10100110
krand426  randi     krandamp, 1, .426
a101001101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand426, 1
krand427  randi     krandamp, 1, .427
a101001100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand427, 1 ; 180

a256w     =         a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

; from a10100101
krand428  randi     krandamp, 1, .428
a101001011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand428, 1
krand429  randi     krandamp, 1, .429
a101001010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand429, 1 ; 182

; from a10100100
krand430  randi     krandamp, 1, .430
a101001001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand430, 1
krand431  randi     krandamp, 1, .431
a101001000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand431, 1 ; 184

; from a10100011
krand432  randi     krandamp, 1, .432
a101000111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand432, 1
krand433  randi     krandamp, 1, .433
a101000110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand433, 1 ; 186

; from a10100010
krand434  randi     krandamp, 1, .434
a101000101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand434, 1
krand435  randi     krandamp, 1, .435
a101000100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand435, 1 ; 188

a256x     =         a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

; from a10100001
krand436  randi     krandamp, 1, .436
a101000011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand436, 1
krand437  randi     krandamp, 1, .437
a101000010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand437, 1 ; 190

; from a10100000
krand438  randi     krandamp, 1, .438
a101000001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand438, 1
krand439  randi     krandamp, 1, .439
a101000000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand439, 1 ; 192

; from a10011111
krand440  randi     krandamp, 1, .440
a100111111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand440, 1
krand441  randi     krandamp, 1, .441
a100111110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand441, 1 ; 194

; from a10011110
krand442  randi     krandamp, 1, .442
a100111101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand442, 1
krand443  randi     krandamp, 1, .443
a100111100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand443, 1 ; 196

a256y     =         a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

; from a10011101
krand444  randi     krandamp, 1, .444
a100111011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand444, 1
krand4444 randi     krandamp, 1, .4444
a100111010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand4444, 1 ; 198

; from a10011100
krand445  randi     krandamp, 1, .445
a100111001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand445, 1
krand446  randi     krandamp, 1, .446
a100111000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand446, 1 ; 200

; from a10011011
krand447  randi     krandamp, 1, .447
a100110111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand447, 1
krand448  randi     krandamp, 1, .448
a100110110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand448, 1 ; 202

; from a10011010
krand449  randi     krandamp, 1, .449
a100110101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand449, 1
krand450  randi     krandamp, 1, .450
a100110100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand450, 1 ; 204

a256z     =         a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

; from a10011001
krand451  randi     krandamp, 1, .451
a100110011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand451, 1
krand452  randi     krandamp, 1, .452
a100110010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand452, 1 ; 206

; from a10011000
krand453  randi     krandamp, 1, .453
a100110001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand453, 1
krand454  randi     krandamp, 1, .454
a100110000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand454, 1 ; 208

; from a10010111
krand455  randi     krandamp, 1, .455
a100101111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand455, 1
krand456  randi     krandamp, 1, .456
a100101110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand456, 1 ; 210

; from a10010110
krand457  randi     krandamp, 1, .457
a100101101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand457, 1
krand458  randi     krandamp, 1, .458
a100101100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand458, 1 ; 212

a256a2    =         a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

; from a10010101
krand459  randi     krandamp, 1, .459
a100101011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand459, 1
krand460  randi     krandamp, 1, .460
a100101010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand460, 1 ; 214

; from a10010100
krand461  randi     krandamp, 1, .461
a100101001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand461, 1
krand462  randi     krandamp, 1, .462
a100101000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand462, 1 ; 216

; from a10010011
krand463  randi     krandamp, 1, .463
a100100111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand463, 1
krand464  randi     krandamp, 1, .464
a100100110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand464, 1 ; 218

; from a10010010
krand465  randi     krandamp, 1, .465
a100100101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand465, 1
krand466  randi     krandamp, 1, .466
a100100100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand466, 1 ; 220

a256b2    =         a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

; from a10010001
krand467  randi     krandamp, 1, .467
a100100011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand467, 1
krand468  randi     krandamp, 1, .468
a100100010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand468, 1 ; 222

; from a10010000
krand469  randi     krandamp, 1, .469
a100100001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand469, 1
krand470  randi     krandamp, 1, .470
a100100000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand470, 1 ; 224

; from a10001111
krand471  randi     krandamp, 1, .471
a100011111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand471, 1
krand472  randi     krandamp, 1, .472
a100011110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand472, 1 ; 226

; from a10001110
krand473  randi     krandamp, 1, .473
a100011101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand473, 1
krand474  randi     krandamp, 1, .474
a100011100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand474, 1 ; 228

a256c2    =         a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

; from a10001101
krand475  randi     krandamp, 1, .475
a100011011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand475, 1
krand476  randi     krandamp, 1, .476
a100011010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand476, 1 ; 230

; from a10001100
krand477  randi     krandamp, 1, .477
a100011001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand477, 1
krand478  randi     krandamp, 1, .478
a100011000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand478, 1 ; 232

; from a10001011
krand479  randi     krandamp, 1, .479
a100010111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand479, 1
krand480  randi     krandamp, 1, .480
a100010110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand480, 1 ; 234

; from a10001010
krand481  randi     krandamp, 1, .481
a100010101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand481, 1
krand482  randi     krandamp, 1, .482
a100010100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand482, 1 ; 236

a256d2    =         a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

; from a10001001
krand483  randi     krandamp, 1, .483
a100010011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand483, 1
krand484  randi     krandamp, 1, .484
a100010010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand484, 1 ; 238

; from a10001000
krand485  randi     krandamp, 1, .485
a100010001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand485, 1
krand486  randi     krandamp, 1, .486
a100010000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand486, 1 ; 240

; from a10000111
krand487  randi     krandamp, 1, .487
a100001111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand487, 1
krand488  randi     krandamp, 1, .488
a100001110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand488, 1 ; 242

; from a10000110
krand489  randi     krandamp, 1, .489
a100001101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand489, 1
krand490  randi     krandamp, 1, .490
a100001100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand490, 1 ; 244

a256e2    =         a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

; from a10000101
krand491  randi     krandamp, 1, .491
a100001011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand491, 1
krand492  randi     krandamp, 1, .492
a100001010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand492, 1 ; 246

; from a10000100
krand493  randi     krandamp, 1, .493
a100001001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand493, 1
krand494  randi     krandamp, 1, .494
a100001000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand494, 1 ; 248

; from a10000011
krand495  randi     krandamp, 1, .495
a100000111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand495, 1
krand496  randi     krandamp, 1, .496
a100000110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand496, 1 ; 250

; from a10000010
krand497  randi     krandamp, 1, .497
a100000101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand497, 1
krand498  randi     krandamp, 1, .498
a100000100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand498, 1 ; 252

a256f2    =         a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

; from a10000001
krand499  randi     krandamp, 1, .499
a100000011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand499, 1
krand500  randi     krandamp, 1, .500
a100000010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand500, 1 ; 254

; from a10000000
krand501  randi     krandamp, 1, .501
a100000001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand501, 1
krand502  randi     krandamp, 1, .502
a100000000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand502, 1 ; 256

a256g2    =         a100000011 + a100000010 + a100000001 + a100000000

; PANNING

; PANNING 2

kvol2p    linseg    p138, p3*p66, p138, p3*p67, p139, p3*p67, p139, .01, p139

aleft     =         a11 * kvol2p + a10                          ; down
aright    =         a10 * kvol2p + a11                          ; up

; PANNING 4
kvol4pl   linseg    1, p3*p68, 1, p3*p69, 0, 1, 0
kvol4pr   linseg    0, p3*p68, 0, p3*p69, 1, 1, 1

aleft4    =         a100 + a101
aright4   =         a111 + a110

; PANNING 8

aleft8    =         a1001 + a1000 + a1011 + a1010
aright8   =         a1111 + a1110  + a1101 + a1100

; PANNING 16

aleft16   =         a10011 + a10010 + a10001 + a10000 + a10111 + a10110 + a10101 + a10100
aright16  =         a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000

; PANNING 32

aleft32a  =         a100111 + a100101 + a100011 + a100001 + a101111 + a101101 + a101011 + a101001
aleft32b  =         a100110 + a100100 + a100010 + a100000 + a101110 + a101100 + a101010 + a101000

aright32a =         a111111 + a111101 + a111011 + a111001 + a110111 + a110101 + a110011 + a110001
aright32b =         a111110 + a111100 + a111010 + a111000 + a110110 + a110100 + a110010 + a110000

; PANNING 64

aleft64a  =         a1001111 + a1001011 + a1000111 + a1000011 + a1011111 + a1011011 + a1010111 + a1010011
aleft64b  =         a1001110 + a1001010 + a1000110 + a1000010 + a1011110 + a1011010 + a1010110 + a1010010

aleft64c  =         a1001101 + a1001001 + a1000101 + a1000001 + a1011101 + a1011001 + a1010101 + a1010001
aleft64d  =         a1001100 + a1001000 + a1000100 + a1000000 + a1011100 + a1011000 + a1010100 + a1010000

aright64e =         a1111111 + a1111011 + a1110111 + a1110011 + a1101111 + a1101011 + a1100111 + a1100011
aright64f =         a1111110 + a1111010 + a1110110 + a1110010 + a1101110 + a1101010 + a1100110 + a1100010

aright64g =         a1111101 + a1111001 + a1110101 + a1110001 + a1101101 + a1101001 + a1100101 + a1100001
aright64h =         a1111100 + a1111000 + a1110100 + a1110000 + a1101100 + a1101000 + a1100100 + a1100000

; PANNING 128

aleft128a =         a10011111 + a10010111 + a10001111 + a10000111 + a10111111 + a10110111 + a10101111 + a10100111
aleft128b =         a10011110 + a10010110 + a10001110 + a10000110 + a10111110 + a10110110 + a10101110 + a10100110

aleft128c =         a10011101 + a10010101 + a10001101 + a10000101 + a10111101 + a10110101 + a10101101 + a10100101
aleft128d =         a10011100 + a10010100 + a10001100 + a10000100 + a10111100 + a10110100 + a10101100 + a10100100

aleft128e =         a10011011 + a10010011 + a10001011 + a10000011 + a10111011 + a10110011 + a10101011 + a10100011
aleft128f =         a10011010 + a10010010 + a10001010 + a10000010 + a10111010 + a10110010 + a10101010 + a10100010

aleft128g =         a10011001 + a10010001 + a10001001 + a10000001 + a10111001 + a10110001 + a10101001 + a10100001
aleft128h =         a10011000 + a10010000 + a10001000 + a10000000 + a10111000 + a10110000 + a10101000 + a10100000

aright128i =         a11111111 + a11110111 + a11101111 + a11100111 + a11011111 + a11010111 + a11001111 + a11000111
aright128j =         a11111110 + a11110110 + a11101110 + a11100110 + a11011110 + a11010110 + a11001110 + a11000110

aright128k =         a11111101 + a11110101 + a11101101 + a11100101 + a11011101 + a11010101 + a11001101 + a11000101
aright128l =         a11111100 + a11110100 + a11101100 + a11100100 + a11011100 + a11010100 + a11001100 + a11000100

aright128m =         a11111011 + a11110011 + a11101011 + a11100011 + a11011011 + a11010011 + a11001011 + a11000011
aright128n =         a11111010 + a11110010 + a11101010 + a11100010 + a11011010 + a11010010 + a11001010 + a11000010

aright128o =         a11111001 + a11110001 + a11101001 + a11100001 + a11011001 + a11010001 + a11001001 + a11000001
aright128p =         a11111000 + a11110000 + a11101000 + a11100000 + a11011000 + a11010000 + a11001000 + a11000000

; PANNING 256

aleft256a =         a100111111 + a100101111 + a100011111 + a100001111 + a101111111 + a101101111 + a101011111 + a101001111
aleft256b =         a100111110 + a100101110 + a100011110 + a100001110 + a101111110 + a101101110 + a101011110 + a101001110

aleft256c =         a100111101 + a100101101 + a100011101 + a100001101 + a101111101 + a101101101 + a101011101 + a101001101
aleft256d =         a100111100 + a100101100 + a100011100 + a100001100 + a101111100 + a101101100 + a101011100 + a101001100

aleft256e =         a100111011 + a100101011 + a100011011 + a100001011 + a101111011 + a101101011 + a101011011 + a101001011
aleft256f =         a100111010 + a100101010 + a100011010 + a100001010 + a101111010 + a101101010 + a101011010 + a101001010

aleft256g =         a100111001 + a100101001 + a100011001 + a100001001 + a101111001 + a101101001 + a101011001 + a101001001
aleft256h =         a100111000 + a100101000 + a100011000 + a100001000 + a101111000 + a101101000 + a101011000 + a101001000

aleft256i =         a100110111 + a100100111 + a100010111 + a100000111 + a101110111 + a101100111 + a101010111 + a101000111
aleft256j =         a100110110 + a100100110 + a100010110 + a100000110 + a101110110 + a101100110 + a101010110 + a101000110

aleft256l =         a100110101 + a100100101 + a100010101 + a100000101 + a101110101 + a101100101 + a101010101 + a101000101
aleft256m =         a100110100 + a100100100 + a100010100 + a100000100 + a101110100 + a101100100 + a101010100 + a101000100

aleft256n =         a100110011 + a100100011 + a100010011 + a100000011 + a101110011 + a101100011 + a101010011 + a101000011
aleft256o =         a100110010 + a100100010 + a100010010 + a100000010 + a101110010 + a101100010 + a101010010 + a101000010

aleft256p =         a100110001 + a100100001 + a100010001 + a100000001 + a101110001 + a101100001 + a101010001 + a101000001
aleft256q =         a100110000 + a100100000 + a100010000 + a100000000 + a101110000 + a101100000 + a101010000 + a101000000

aright256r =         a111111111 + a111101111 + a111011111 + a111001111 + a110111111 + a110101111 + a110011111 + a110001111
aright256s =         a111111110 + a111101110 + a111011110 + a111001110 + a110111110 + a110101110 + a110011110 + a110001110

aright256t =         a111111101 + a111101101 + a111011101 + a111001101 + a110111101 + a110101101 + a110011101 + a110001101
aright256u =         a111111100 + a111101100 + a111011100 + a111001100 + a110111100 + a110101000 + a110011100 + a110001100

aright256v =         a111111011 + a111101011 + a111011011 + a111001011 + a110111011 + a110101011 + a110011011 + a110001011
aright256w =         a111111010 + a111101010 + a111011010 + a111001010 + a110111010 + a110101010 + a110011010 + a110001010

aright256x =         a111111001 + a111101001 + a111011001 + a111001001 + a110111001 + a110101001 + a110011001 + a110001001
aright256y =         a111111000 + a111101000 + a111011000 + a111001000 + a110111000 + a110101000 + a110011000 + a110001000

aright256z =         a111110111 + a111100111 + a111010111 + a111000111 + a110110111 + a110100111 + a110010111 + a110000111
aright256za =         a111110110 + a111100110 + a111010110 + a111000110 + a110110110 + a110100110 + a110010110 + a110000110

aright256zb =         a111110101 + a111100101 + a111010101 + a111000101 + a110110101 + a110100101 + a110010101 + a110000101
aright256zc =         a111110100 + a111100100 + a111010100 + a111000100 + a110110100 + a110100100 + a110010100 + a110000100

aright256zd =         a111110011 + a111100011 + a111010011 + a111000011 + a110110011 + a110100011 + a110010011 + a110000011
aright256ze =         a111110010 + a111100010 + a111010010 + a111000010 + a110110010 + a110100010 + a110010010 + a110000010

aright256zf =         a111110001 + a111100001 + a111010001 + a111000001 + a110110001 + a110100001 + a110010001 + a110000001
aright256zg =         a111110000 + a111100000 + a111010000 + a111000000 + a110110000 + a110100000 + a110010000 + a110000000

afl       =         a1 + aleft  + aleft4  + aleft8  + aleft16  + aleft32a  + aleft32b  + aleft64a  + aleft64b  + aleft64c  + aleft64d
afl128    =         aleft128a + aleft128b + aleft128c + aleft128d + aleft128e + aleft128f + aleft128g + aleft128h
afl256a   =         aleft256a + aleft256b + aleft256c + aleft256d + aleft256e + aleft256f + aleft256g + aleft256h + aleft256i + aleft256j
afl256b   =         aleft256l + aleft256m + aleft256n + aleft256o + aleft256p + aleft256q

afr       =         a1 + aright + aright4 + aright8 + aright16 + aright32a + aright32b + aright64e + aright64f + aright64g + aright64h
afr128    =         aright128i + aright128j + aright128k + aright128l + aright128m + aright128n + aright128o + aright128p
afr256a   =         aright256r + aright256s + aright256t + aright256u + aright256v + aright256x + aright256y
afr256b   =         aright256z + aright256za + aright256zb + aright256zc + aright256zd + aright256ze + aright256zf + aright256zg

          outs ((afl + afl128 + afl256a + afl256b)/6425)*0.06, ((afr + afr128 +  afr256a + afr256b)/6425)*0.06

          endin

          instr     2

; rand envelope
krandamp  linseg    p82, p3*p83, p84, p3*p85, p86, p3*87, p88

; ORIGINAL LINE
kvol      linseg    0, .01, 0, p3*p14, p15, p3*p16, p15, p3*p17, 0, .01, 0
krand1    randi     krandamp, 1, .001
a1        oscil     kvol, p5 + krand1, 1
; FIRST 2 BRANCHES
kvol2     linseg    0, .01, 0, p3*p18, p19, p3*p20, p21, p3*p22, p21, p3*p23, 0, .01, 0
kfreq2    linseg    1, p3*p66, 1, p3*p67, p6, p3*p67, p6, .01, p6
; UP
krand2    randi     krandamp, 1, .002
a11       oscil     kvol2, p5 + kfreq2 + krand2, 1
; DOWN
krand3    randi     krandamp, 1, .003
a10       oscil     kvol2, p5 - kfreq2 + krand3, 1

; SECOND 4 BRANCHES
kvol4     linseg    0, .01, 0, p3*p24, p25, p3*p26, p27, p3*p28, p27, p3*p29, 0, .01, 0
kfreq4    linseg    0, p3*p68, 0, p3*p69, p7, 1, p7

; from a11
krand4    randi     krandamp, 1, .004
a111      oscil     kvol4, p5 + kfreq2 + kfreq4, 1
krand5    randi     krandamp, 1, .005
a110      oscil     kvol4, p5 + kfreq2 - kfreq4, 1

; from a10
krand6    randi     krandamp, 1, .006
a101      oscil     kvol4, p5 - kfreq2 + kfreq4, 1
krand7    randi     krandamp, 1, .007
a100      oscil     kvol4, p5 - kfreq2 - kfreq4, 1

; THIRD 8 BRANCHES
kvol8     linseg    0, .01, 0, p3*p30, p31, p3*p32, p33, p3*p34, p33, p3*p35, 0, .01, 0
kfreq8    linseg    0, p3*p70, 0, p3*p71, p8, 1, p8

; from a111
krand8    randi     krandamp, 1, .007
a1111     oscil     kvol8, p5 + kfreq2 + kfreq4 + kfreq8 + krand8, 1
krand9    randi     krandamp, 1, .008
a1110     oscil     kvol8, p5 + kfreq2 + kfreq4 - kfreq8 + krand9, 1
; from a110
krand10   randi     krandamp, 1, .009
a1101     oscil     kvol8, p5 + kfreq2 - kfreq4 + kfreq8 + krand10, 1
krand11   randi     krandamp, 1, .010
a1100     oscil     kvol8, p5 + kfreq2 - kfreq4 - kfreq8 + krand11, 1
; from a101
krand12   randi     krandamp, 1, .011
a1011     oscil     kvol8, p5 - kfreq2 + kfreq4 + kfreq8 + krand12, 1
krand13   randi     krandamp, 1, .012
a1010     oscil     kvol8, p5 - kfreq2 + kfreq4 - kfreq8 + krand13, 1
; from a100
krand14   randi     krandamp, 1, .013
a1001     oscil     kvol8, p5 - kfreq2 - kfreq4 + kfreq8 + krand14, 1
krand15   randi     krandamp, 1, .014
a1000     oscil     kvol8, p5 - kfreq2 - kfreq4 - kfreq8 + krand15, 1

; FOURTH 16 BRANCHES
kvol16    linseg    0, 0.1, 0, p3*p36, p37, p3*p38, p39, p3*p40, p39, p3*p41, 0, .01, 0
kfreq16   linseg    0, p3*p72, 0, p3*p73, p9, 1, p9
; from a1111
krand16   randi     krandamp, 1, .016
a11111    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand16, 1
krand17   randi     krandamp, 1, .017
a11110    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand17, 1

; from a1110
krand18   randi     krandamp, 1, .018
a11101    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand18, 1
krand19   randi     krandamp, 1, .019
a11100    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand19, 1

; from a1101
krand20   randi     krandamp, 1, .020
a11011    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand20, 1
krand21   randi     krandamp, 1, .021
a11010    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand20, 1

; from a1100
krand22   randi     krandamp, 1, .022
a11001    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand22, 1
krand23   randi     krandamp, 1, .023
a11000    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand23, 1

; from a1011
krand24   randi     krandamp, 1, .024
a10111    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand24, 1
krand25   randi     krandamp, 1, .025
a10110    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand25, 1
; from a1010
krand26   randi     krandamp, 1, .026
a10101    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand26, 1
krand27   randi     krandamp, 1, .027
a10100    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand27, 1

; from a1001
krand28   randi     krandamp, 1, .028
a10011    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand28, 1 ; 13
krand29   randi     krandamp, 1, .029
a10010    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand29, 1
; from a1000
krand30   randi     krandamp, 1, .030
a10001    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand30, 1
krand31   randi     krandamp, 1, .031
a10000    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand31, 1

; FIFTH 32 BRANCHES
kvol32    linseg    0, .01, 0, p3*p42, p43, p3*p44, p45, p3*p46, p45, p3*p47, 0, .01, 0
kfreq32   linseg    0, p3*p74, 0, p3*p75, p10, 1, p10

; from a11111
krand32   randi     krandamp, 1, .032
a111111   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand32, 1
krand33   randi     krandamp, 1, .033
a111110   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand33, 1

; from a11110
krand34   randi     krandamp, 1, .034
a111101   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand34, 1
krand35   randi     krandamp, 1, .035
a111100   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand35, 1

; from a11101
krand36   randi     krandamp, 1, .036
a111011   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand36, 1 ; 5
krand37   randi     krandamp, 1, .037
a111010   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand37, 1

; from a11100
krand38   randi     krandamp, 1, .038
a111001   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand38, 1
krand39   randi     krandamp, 1, .039
a111000   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand39, 1

a32a      =         a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

; from a11011
krand40   randi     krandamp, 1, .040
a110111   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand40, 1 ; 9
krand41   randi     krandamp, 1, .041
a110110   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand41, 1

; from a11010
krand42   randi     krandamp, 1, .042
a110101   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand42, 1
krand43   randi     krandamp, 1, .043
a110100   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand43, 1

; from a11001
krand44   randi     krandamp, 1, .044
a110011   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand44, 1 ; 13
krand45   randi     krandamp, 1, .045
a110010   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand45, 1

; from a11000
krand46   randi     krandamp, 1, .046
a110001   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand46, 1 ; 15
krand47   randi     krandamp, 1, .047
a110000   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand47, 1

a32b      =         a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

; from a10111
krand48   randi     krandamp, 1, .048
a101111   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand48, 1
krand49   randi     krandamp, 1, .049
a101110   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand49, 1

; from a10110
krand49   randi     krandamp, 1, .049
a101101   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand49, 1 ; 19
krand50   randi     krandamp, 1, .050
a101100   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand50, 1

; from a10101
krand50   randi     krandamp, 1, .050
a101011   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand50, 1 ; 21
krand51   randi     krandamp, 1, .051
a101010   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand51, 1

; from a10100
krand52   randi     krandamp, 1, .052
a101001   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand52, 1 ; 23
krand53   randi     krandamp, 1, .053
a101000   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand53, 1

a32c      =         a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

; from a10011
krand54   randi     krandamp, 1, .054
a100111   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand54, 1
krand55   randi     krandamp, 1, .055
a100110   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand55, 1

; from a10010
krand56   randi     krandamp, 1, .056
a100101   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand56, 1 ; 27
krand57   randi     krandamp, 1, .057
a100100   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand57, 1

; from a10001
krand58   randi     krandamp, 1, .058
a100011   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand58, 1
krand59   randi     krandamp, 1, .059
a100010   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand59, 1

; from a10000
krand60   randi     krandamp, 1, .060
a100001   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand60, 1
krand61   randi     krandamp, 1, .061
a100000   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand61, 1

a32d      =         a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

; SIXTH 64 BRANCHES
kvol64    linseg    0, .01, 0, p3*p48, p49, p3*p50, p51, p3*p52, p51, p3*p53, 0, .01, 0
kfreq64   linseg    0, p3*p76, 0, p3*p77, p11, 1, p11

; from a111111
krand62   randi     krandamp, 1, .062
a1111111  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand62, 1
krand63   randi     krandamp, 1, .063
a1111110  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand63, 1 ; 2

; from a111110
krand64   randi     krandamp, 1, .064
a1111101  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand64, 1
krand65   randi     krandamp, 1, .065
a1111100  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand65, 1 ; 4

; from a111101
krand66   randi     krandamp, 1, .066
a1111011  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand66, 1
krand67   randi     krandamp, 1, .067
a1111010  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand67, 1 ; 6

; from a111100
krand68   randi     krandamp, 1, .068
a1111001  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand68, 1
krand69   randi     krandamp, 1, .069
a1111000  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand69, 1 ; 8

a64a      =         a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

; from a111011
krand70   randi     krandamp, 1, .070
a1110111  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand70, 1
krand71   randi     krandamp, 1, .071
a1110110  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand71, 1

; from a111010
krand72   randi     krandamp, 1, .072
a1110101  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand72, 1 ; 12
krand73   randi     krandamp, 1, .073
a1110100  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand73, 1

; from a111001
krand74   randi     krandamp, 1, .074
a1110011  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand74, 1
krand75   randi     krandamp, 1, .075
a1110010  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand75, 1

; from a111000
krand76   randi     krandamp, 1, .076
a1110001  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand76, 1 ; 16
krand77   randi     krandamp, 1, .077
a1110000  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand77, 1

a64b      =         a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

; from a110111
krand78   randi     krandamp, 1, .078
a1101111  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand78, 1
krand79   randi     krandamp, 1, .079
a1101110  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand79, 1

; from a110110
krand80   randi     krandamp, 1, .080
a1101101  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand80, 1 ; 20
krand81   randi     krandamp, 1, .081
a1101100  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand81, 1

; from a110101
krand82   randi     krandamp, 1, .082
a1101011  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand82, 1
krand83   randi     krandamp, 1, .083
a1101010  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand83, 1

; from a110100
krand84   randi     krandamp, 1, .084
a1101001  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand84, 1 ; 24
krand85   randi     krandamp, 1, .085
a1101000  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand85, 1

a64c      =         a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

; from a110011
krand86   randi     krandamp, 1, .086
a1100111  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand86, 1
krand87   randi     krandamp, 1, .087
a1100110  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand87, 1 ; 26

; from a110010
krand88   randi     krandamp, 1, .088
a1100101  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand88, 1
krand89   randi     krandamp, 1, .089
a1100100  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand89, 1 ; 28

; from a110001
krand90   randi     krandamp, 1, .090
a1100011  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand90, 1
krand91   randi     krandamp, 1, .091
a1100010  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand91, 1 ; 30

; from a110000
krand92   randi     krandamp, 1, .092
a1100001  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand92, 1
krand93   randi     krandamp, 1, .093
a1100000  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand93, 1 ; 32

a64d      =         a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

; from a101111
krand94   randi     krandamp, 1, .094
a1011111  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand94, 1
krand95   randi     krandamp, 1, .095
a1011110  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand95, 1

; from a101110
krand96   randi     krandamp, 1, .096
a1011101  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand96, 1
krand97   randi     krandamp, 1, .097
a1011100  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand97, 1 ; 36

; from a101101
krand98   randi     krandamp, 1, .098
a1011011  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand98, 1
krand99   randi     krandamp, 1, .099
a1011010  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand99, 1

; from a101100
krand100  randi     krandamp, 1, .100
a1011001  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand100, 1
krand101  randi     krandamp, 1, .101
a1011000  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand101, 1 ; 40

a64e      =         a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

; from a101011
krand102  randi     krandamp, 1, .103
a1010111  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand102, 1
krand103  randi     krandamp, 1, .103
a1010110  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand103, 1

; from a101010
krand104  randi     krandamp, 1, .104
a1010101  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand104, 1
krand105  randi     krandamp, 1, .105
a1010100  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand105, 1 ; 44

; from a101001
krand106  randi     krandamp, 1, .106
a1010011  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand106, 1
krand107  randi     krandamp, 1, .107
a1010010  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand107, 1

; from a101000
krand108  randi     krandamp, 1, .108
a1010001  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand108, 1
krand109  randi     krandamp, 1, .109
a1010000  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand109, 1 ; 48

a64f      =         a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

; from a100111
krand110  randi     krandamp, 1, .110
a1001111  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand110, 1
krand111  randi     krandamp, 1, .111
a1001110  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand111, 1

; from a100110
krand111  randi     krandamp, 1, .111
a1001101  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand111, 1
krand112  randi     krandamp, 1, .112
a1001100  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand112, 1 ; 52

; from a100101
krand113  randi     krandamp, 1, .113
a1001011  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand113, 1
krand114  randi     krandamp, 1, .114
a1001010  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand114, 1

; from a100100
krand115  randi     krandamp, 1, .115
a1001001  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand115, 1
krand116  randi     krandamp, 1, .116
a1001000  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand115, 1 ; 56

a64g      =         a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

; from a100011
krand117  randi     krandamp, 1, .117
a1000111  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand117, 1
krand118  randi     krandamp, 1, .118
a1000110  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand118, 1

; from a100010
krand119  randi     krandamp, 1, .119
a1000101  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand119, 1
krand120  randi     krandamp, 1, .120
a1000100  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand120, 1 ; 60

; from a100001
krand1200 randi     krandamp, 1, .120
a1000011  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand1200, 1
krand121  randi     krandamp, 1, .121
a1000010  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand121, 1

; from a100000
krand122  randi     krandamp, 1, .122
a1000001  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand122, 1
krand123  randi     krandamp, 1, .123
a1000000  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand123, 1 ; 64

a64h      =         a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

; SEVENTH 128 BRANCHES

kvol128   linseg    0, .01, 0, p3*p54, p55, p3*p56, p57, p3*p58, p57, p3*p59, 0, .01, 0
kfreq128  linseg    0, p3*p78, 0, p3*p79, p12, 1, p12

; from a1111111
krand124  randi     krandamp, 1, .124
a11111111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand124, 1
krand125  randi     krandamp, 1, .125
a11111110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand125, 1 ; 2

; from a1111110
krand126  randi     krandamp, 1, .126
a11111101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand126, 1
krand127  randi     krandamp, 1, .127
a11111100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand127, 1 ; 4

; from a1111101
krand128  randi     krandamp, 1, .128
a11111011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand128, 1
krand129  randi     krandamp, 1, .129
a11111010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand129, 1 ; 6

; from a1111100
krand130  randi     krandamp, 1, .130
a11111001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand130, 1
krand131  randi     krandamp, 1, .131
a11111000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand131, 1 ; 8

a128a     =         a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

; from a1111011
krand132  randi     krandamp, 1, .132
a11110111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand132, 1
krand133  randi     krandamp, 1, .133
a11110110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand133, 1 ; 10

; from a1111010
krand134  randi     krandamp, 1, .134
a11110101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand134, 1
krand135  randi     krandamp, 1, .135
a11110100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand135, 1 ; 12

; from a1111001
krand136  randi     krandamp, 1, .136
a11110011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand136, 1
krand137  randi     krandamp, 1, .137
a11110010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand137, 1 ; 14

; from a1111000
krand138  randi     krandamp, 1, .138
a11110001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand138, 1
krand139  randi     krandamp, 1, .139
a11110000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand139, 1 ; 16

a128b     =         a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

; from a1110111
krand140  randi     krandamp, 1, .140
a11101111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand140, 1
krand141  randi     krandamp, 1, .141
a11101110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand141, 1 ; 18

; from a1110110
krand142  randi     krandamp, 1, .142
a11101101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand142, 1
krand143  randi     krandamp, 1, .143
a11101100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand143, 1 ; 20

; from a1110101
krand144  randi     krandamp, 1, .144
a11101011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand144, 1
krand145  randi     krandamp, 1, .145
a11101010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand145, 1 ; 22

; from a1110100
krand146  randi     krandamp, 1, .146
a11101001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand146, 1
krand147  randi     krandamp, 1, .147
a11101000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand147, 1 ; 24

a128c     =         a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

; from a1110011
krand148  randi     krandamp, 1, .148
a11100111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand148, 1
krand149  randi     krandamp, 1, .149
a11100110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand149, 1 ; 26

; from a1110010
krand150  randi     krandamp, 1, .150
a11100101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand150, 1
krand151  randi     krandamp, 1, .151
a11100100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand151, 1 ; 28

; from a1110001
krand152  randi     krandamp, 1, .152
a11100011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand152, 1
krand153  randi     krandamp, 1, .153
a11100010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand153, 1 ; 30

; from a1110000
krand154  randi     krandamp, 1, .154
a11100001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand154, 1
krand155  randi     krandamp, 1, .155
a11100000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand155, 1 ; 32

a128d     =         a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

; from a1101111
krand156  randi     krandamp, 1, .156
a11011111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand156, 1
krand157  randi     krandamp, 1, .157
a11011110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand157, 1 ; 34

; from a1101110
krand158  randi     krandamp, 1, .158
a11011101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand158, 1
krand159  randi     krandamp, 1, .159
a11011100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand159, 1 ; 36

; from a1101101
krand160  randi     krandamp, 1, .160
a11011011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 + kfreq128 + krand160, 1
krand161  randi     krandamp, 1, .161
a11011010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 - kfreq128 + krand161, 1 ; 38

; from a1101100
krand162  randi     krandamp, 1, .162
a11011001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand162, 1
krand163  randi     krandamp, 1, .163
a11011000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand163, 1 ; 40

a128e     =         a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

; from a1101011
krand164  randi     krandamp, 1, .164
a11010111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand164, 1
krand165  randi     krandamp, 1, .165
a11010110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand165, 1 ; 42

; from a1101010
krand166  randi     krandamp, 1, .166
a11010101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand166, 1
krand167  randi     krandamp, 1, .167
a11010100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand167, 1 ; 44

; from a1101001
krand168  randi     krandamp, 1, .168
a11010011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand168, 1
krand169  randi     krandamp, 1, .169
a11010010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand169, 1 ; 46

; from a1101000
krand170  randi     krandamp, 1, .170
a11010001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand170, 1
krand171  randi     krandamp, 1, .171
a11010000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand171, 1 ; 48

a128f     =         a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

; from a1100111
krand172  randi     krandamp, 1, .172
a11001111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand172, 1
krand173  randi     krandamp, 1, .173
a11001110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand173, 1 ; 50

; from a1100110
krand174  randi     krandamp, 1, .174
a11001101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand174, 1
krand175  randi     krandamp, 1, .175
a11001100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand175, 1 ; 52

; from a1100101
krand176  randi     krandamp, 1, .176
a11001011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand176, 1
krand177  randi     krandamp, 1, .177
a11001010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand177, 1 ; 54

; from a1100100
krand178  randi     krandamp, 1, .178
a11001001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand178, 1
krand179  randi     krandamp, 1, .179
a11001000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand179, 1 ; 56

a128g     =         a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

; from a1100011
krand180  randi     krandamp, 1, .180
a11000111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand180, 1
krand181  randi     krandamp, 1, .181
a11000110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand181, 1 ; 58

; from a1100010
krand182  randi     krandamp, 1, .182
a11000101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand182, 1
krand183  randi     krandamp, 1, .183
a11000100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand183, 1 ; 60

; from a1100001
krand184  randi     krandamp, 1, .184
a11000011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand184, 1
krand185  randi     krandamp, 1, .185
a11000010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand185, 1 ; 62

; from a1100000
krand186  randi     krandamp, 1, .186
a11000001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand186, 1
krand187  randi     krandamp, 1, .187
a11000000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand187, 1 ; 64

a128h     =         a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

; from a1011111
krand188  randi     krandamp, 1, .188
a10111111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand188, 1
krand189  randi     krandamp, 1, .189
a10111110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand189, 1 ; 66

; from a1011110
krand190  randi     krandamp, 1, .190
a10111101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand190, 1
krand191  randi     krandamp, 1, .191
a10111100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand191, 1 ; 68

; from a1011101
krand192  randi     krandamp, 1, .192
a10111011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand192, 1
krand193  randi     krandamp, 1, .193
a10111010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand193, 1 ; 70

; from a1011100
krand194  randi     krandamp, 1, .194
a10111001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand194, 1
krand195  randi     krandamp, 1, .195
a10111000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand195, 1 ; 72

a128i     =         a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

; from a1011011
krand196  randi     krandamp, 1, .196
a10110111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand196, 1
krand197  randi     krandamp, 1, .197
a10110110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand197, 1 ; 74

; from a1011010
krand198  randi     krandamp, 1, .198
a10110101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand198, 1
krand199  randi     krandamp, 1, .199
a10110100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand199, 1 ; 76

; from a1011001
krand200  randi     krandamp, 1, .200
a10110011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand200, 1
krand201  randi     krandamp, 1, .201
a10110010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand201, 1 ; 78

; from a1011000
krand202  randi     krandamp, 1, .202
a10110001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand202, 1
krand203  randi     krandamp, 1, .203
a10110000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand203, 1 ; 80

a128j     =         a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

; from a1010111
krand204  randi     krandamp, 1, .204
a10101111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand204, 1
krand205  randi     krandamp, 1, .205
a10101110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand205, 1 ; 82

; from a1010110
krand206  randi     krandamp, 1, .206
a10101101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand206, 1
krand207  randi     krandamp, 1, .207
a10101100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand207, 1 ; 84

; from a1010101
krand207  randi     krandamp, 1, .207
a10101011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand207, 1
krand208  randi     krandamp, 1, .208
a10101010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand208, 1 ; 86

; from a1010100
krand209  randi     krandamp, 1, .209
a10101001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand209, 1
krand210  randi     krandamp, 1, .210
a10101000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand210, 1 ; 88

a128k     =         a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

; from a1010011
krand211  randi     krandamp, 1, .211
a10100111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand211, 1
krand212  randi     krandamp, 1, .212
a10100110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand212, 1 ; 90

; from a1010010
krand213  randi     krandamp, 1, .213
a10100101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand213, 1
krand214  randi     krandamp, 1, .214
a10100100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand214, 1 ; 92

; from a1010001
krand215  randi     krandamp, 1, .215
a10100011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand215, 1
krand216  randi     krandamp, 1, .216
a10100010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand216, 1 ; 94

; from a1010000
krand217  randi     krandamp, 1, .217
a10100001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand217, 1
krand218  randi     krandamp, 1, .218
a10100000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand218, 1 ; 96

a128l     =         a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

; from a1001111
krand219  randi     krandamp, 1, .219
a10011111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand219, 1
krand220  randi     krandamp, 1, .221
a10011110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand220, 1 ; 98

; from a1001110
krand221  randi     krandamp, 1, .221
a10011101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand221, 1
krand222  randi     krandamp, 1, .222
a10011100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand222, 1 ; 100

; from a1001101
krand223  randi     krandamp, 1, .223
a10011011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand223, 1
krand224  randi     krandamp, 1, .224
a10011010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand224, 1 ; 102

; from a1001100
krand224  randi     krandamp, 1, .224
a10011001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand224, 1
krand225  randi     krandamp, 1, .225
a10011000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand225, 1 ; 104

a128m     =         a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

; from a1001011
krand226  randi     krandamp, 1, .226
a10010111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand226, 1
krand227  randi     krandamp, 1, .227
a10010110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand227, 1 ; 106

; from a1001010
krand228  randi     krandamp, 1, .228
a10010101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand228, 1
krand229  randi     krandamp, 1, .229
a10010100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand229, 1 ; 108

; from a1001001
krand230  randi     krandamp, 1, .230
a10010011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand230, 1
krand231  randi     krandamp, 1, .231
a10010010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand231, 1 ; 110

; from a1001000
krand232  randi     krandamp, 1, .232
a10010001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand232, 1
krand233  randi     krandamp, 1, .233
a10010000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand233, 1 ; 112

a128n     =         a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

; from a1000111
krand234  randi     krandamp, 1, .234
a10001111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand234, 1
krand235  randi     krandamp, 1, .235
a10001110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand235, 1 ; 114

; from a1000110
krand236  randi     krandamp, 1, .236
a10001101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand236, 1
krand237  randi     krandamp, 1, .237
a10001100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand237, 1 ; 116

; from a1000101
krand238  randi     krandamp, 1, .238
a10001011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand238, 1
krand239  randi     krandamp, 1, .239
a10001010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand239, 1 ; 118

; from a1000100
krand240  randi     krandamp, 1, .240
a10001001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand240, 1
krand241  randi     krandamp, 1, .241
a10001000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand241, 1 ; 120

a128o     =         a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

; from a1000011
krand242  randi     krandamp, 1, .242
a10000111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand242, 1
krand243  randi     krandamp, 1, .243
a10000110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand243, 1 ; 122

; from a1000010
krand244  randi     krandamp, 1, .244
a10000101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand244, 1
krand245  randi     krandamp, 1, .245
a10000100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand245, 1 ; 124

; from a1000001
krand246  randi     krandamp, 1, .246
a10000011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand246, 1
krand247  randi     krandamp, 1, .247
a10000010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand247, 1 ; 126

; from a1000000
krand247  randi     krandamp, 1, .247
a10000001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand247, 1
krand248  randi     krandamp, 1, .248
a10000000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand248, 1 ; 128

a128p     =         a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000

; EIGHT 256 BRANCHES

kvol256   linseg    0, .01, 0, p3*p60, p61, p3*p62, p63, p3*p64, p63, p3*p65, 0, .01, 0
kfreq256  linseg    0, p3*p80, 0, p3*p81, p13, 1, p13

; from a11111111
krand249  randi     krandamp, 1, .249
a111111111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand249, 1
krand2490 randi     krandamp, 1, .2491
a111111110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand2490, 1 ; 2

; from a11111110
krand250  randi     krandamp, 1, .250
a111111101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand250, 1
krand251  randi     krandamp, 1, .251
a111111100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand251, 1 ; 4

; from a11111101
krand252  randi     krandamp, 1, .252
a111111011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand252, 1
krand253  randi     krandamp, 1, .253
a111111010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand253, 1 ; 6

; from a11111100
krand254  randi     krandamp, 1, .254
a111111001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand254, 1
krand255  randi     krandamp, 1, .255
a111111000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand255, 1 ; 8

a256a     =         a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

; from a11111011
krand256  randi     krandamp, 1, .256
a111110111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand256, 1
krand257  randi     krandamp, 1, .257
a111110110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand257, 1 ; 10

; from a11111010
krand258  randi     krandamp, 1, .258
a111110101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand258, 1
krand259  randi     krandamp, 1, .259
a111110100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand259, 1 ; 12

; from a11111001
krand260  randi     krandamp, 1, .260
a111110011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand260, 1
krand261  randi     krandamp, 1, .261
a111110010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand261, 1 ; 14

; from a11111000
krand262  randi     krandamp, 1, .262
a111110001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand262, 1
krand263  randi     krandamp, 1, .263
a111110000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand263, 1 ; 16

a256b     =         a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

; from a11110111
krand264  randi     krandamp, 1, .264
a111101111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand264, 1
krand265  randi     krandamp, 1, .265
a111101110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand265, 1 ; 18

; from a11110110
krand266  randi     krandamp, 1, .266
a111101101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand266, 1
krand267  randi     krandamp, 1, .267
a111101100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand267, 1 ; 20

; from a11110101
krand268  randi     krandamp, 1, .268
a111101011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand268, 1
krand269  randi     krandamp, 1, .269
a111101010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand269, 1 ; 22

; from a11110100
krand270  randi     krandamp, 1, .270
a111101001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand270, 1
krand271  randi     krandamp, 1, .271
a111101000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand271, 1 ; 24

a256c     =         a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

; from a11110011
krand272  randi     krandamp, 1, .272
a111100111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand272, 1
krand273  randi     krandamp, 1, .273
a111100110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand273, 1 ; 26

; from a11110010
krand274  randi     krandamp, 1, .274
a111100101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand274, 1
krand275  randi     krandamp, 1, .275
a111100100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand275, 1 ; 28

; from a11110001
krand276  randi     krandamp, 1, .276
a111100011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand276, 1
krand2760 randi     krandamp, 1, .2760
a111100010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand2760, 1 ; 30

; from a11110000
krand277  randi     krandamp, 1, .277
a111100001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand277, 1
krand278  randi     krandamp, 1, .278
a111100000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand278, 1 ; 32

a256d     =         a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

; from a11101111
krand279  randi     krandamp, 1, .279
a111011111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand279, 1
krand280  randi     krandamp, 1, .280
a111011110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand280, 1 ; 34

; from a11101110
krand281  randi     krandamp, 1, .281
a111011101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand281, 1
krand282  randi     krandamp, 1, .282
a111011100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand282, 1 ; 36

; from a11101101
krand283  randi     krandamp, 1, .283
a111011011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand283, 1
krand284  randi     krandamp, 1, .284
a111011010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand284, 1 ; 38

; from a11101100
krand285  randi     krandamp, 1, .285
a111011001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand285, 1
krand286  randi     krandamp, 1, .286
a111011000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand286, 1 ; 40

a256e     =         a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

; from a11101011
krand287  randi     krandamp, 1, .287
a111010111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand287, 1
krand288  randi     krandamp, 1, .288
a111010110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand288, 1 ; 42

; from a11101010
krand289  randi     krandamp, 1, .289
a111010101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand289, 1
krand290  randi     krandamp, 1, .290
a111010100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand290, 1 ; 44

; from a11101001
krand291  randi     krandamp, 1, .291
a111010011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand291, 1
krand292  randi     krandamp, 1, .292
a111010010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand292, 1 ; 46

; from a11101000
krand293  randi     krandamp, 1, .293
a111010001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand293, 1
krand294  randi     krandamp, 1, .294
a111010000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand294, 1 ; 48

a256f     =         a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

; from a11100111
krand295  randi     krandamp, 1, .295
a111001111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand295, 1
krand296  randi     krandamp, 1, .296
a111001110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand296, 1 ; 50

; from a11100110
krand297  randi     krandamp, 1, .297
a111001101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand297, 1
krand298  randi     krandamp, 1, .298
a111001100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand298, 1 ; 52

; from a11100101
krand299  randi     krandamp, 1, .299
a111001011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand299, 1
krand300  randi     krandamp, 1, .300
a111001010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand300, 1 ; 54

; from a11100100
krand301  randi     krandamp, 1, .301
a111001001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand301, 1
krand302  randi     krandamp, 1, .302
a111001000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand302, 1 ; 56

a256g     =         a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

; from a11100011
krand303  randi     krandamp, 1, .303
a111000111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand303, 1
krand304  randi     krandamp, 1, .305
a111000110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand304, 1 ; 58

; from a11100010
krand305  randi     krandamp, 1, .305
a111000101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand305, 1
krand306  randi     krandamp, 1, .306
a111000100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand306, 1 ; 60

; from a11100011
krand307  randi     krandamp, 1, .307
a111000111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand307, 1
krand308  randi     krandamp, 1, .308
a111000110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand308, 1 ; 62

; from a11100000
krand309  randi     krandamp, 1, .309
a111000001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand309, 1
krand310  randi     krandamp, 1, .310
a111000000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand310, 1 ; 64

a256h     =         a111000111 + a111000110 + a111000101 + a111000100 + a111000111 + a111000110 + a111000001 + a111000000

; from a11011111
krand311  randi     krandamp, 1, .311
a110111111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand311, 1
krand312  randi     krandamp, 1, .312
a110111110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand312, 1 ; 66

; from a11011110
krand313  randi     krandamp, 1, .313
a110111101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand313, 1
krand314  randi     krandamp, 1, .314
a110111100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand314, 1 ; 68

; from a11011101
krand315  randi     krandamp, 1, .315
a110111011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand315, 1
krand316  randi     krandamp, 1, .316
a110111010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand316, 1 ; 70

; from a11011100
krand317  randi     krandamp, 1, .317
a110111001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand317, 1
krand318  randi     krandamp, 1, .318
a110111000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand318, 1 ; 72

a256i     =         a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

; from a11011011
krand319  randi     krandamp, 1, .319
a110110111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand319, 1
krand320  randi     krandamp, 1, .320
a110110110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand320, 1 ; 74

; from a11011010
krand321  randi     krandamp, 1, .321
a110110101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand321, 1
krand322  randi     krandamp, 1, .322
a110110100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand322, 1 ; 76

; from a11011001
krand323  randi     krandamp, 1, .323
a110110011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand323, 1
krand324  randi     krandamp, 1, .324
a110110010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand324, 1 ; 78

; from a11011000
krand325  randi     krandamp, 1, .325
a110110001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand325, 1
krand326  randi     krandamp, 1, .326
a110110000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand326, 1 ; 80

a256j     =         a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

; from a11010111
krand327  randi     krandamp, 1, .327
a110101111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand327, 1
krand328  randi     krandamp, 1, .328
a110101110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand328, 1 ; 82

; from a11010110
krand329  randi     krandamp, 1, .329
a110101101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand329, 1
krand330  randi     krandamp, 1, .330
a110101100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand330, 1 ; 84

a256k     =         a110101111 + a110101110 + a110101101 + a110101100

; from a11010101
krand331  randi     krandamp, 1, .331
a110101011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand331, 1
krand332  randi     krandamp, 1, .332
a110101010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand332, 1 ; 86

; from a11010100
krand333  randi     krandamp, 1, .333
a110101001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand333, 1
krand334  randi     krandamp, 1, .334
a110101000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand334, 1 ; 88

; from a11010011
krand335  randi     krandamp, 1, .335
a110100111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand335, 1
krand336  randi     krandamp, 1, .336
a110100110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand336, 1 ; 90

; from a11010010
krand337  randi     krandamp, 1, .337
a110100101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand337, 1
krand338  randi     krandamp, 1, .338
a110100100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand338, 1 ; 92

a256l     =         a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

; from a11010001
krand339  randi     krandamp, 1, .339
a110100011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand339, 1
krand341  randi     krandamp, 1, .341
a110100010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand341, 1 ; 94

; from a11010000
krand342  randi     krandamp, 1, .342
a110100001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand342, 1
krand343  randi     krandamp, 1, .343
a110100000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand343, 1 ; 96

; from a11001111
krand344  randi     krandamp, 1, .344
a110011111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand344, 1
krand345  randi     krandamp, 1, .345
a110011110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand345, 1 ; 98

; from a11001110
krand346  randi     krandamp, 1, .346
a110011101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand346, 1
krand347  randi     krandamp, 1, .347
a110011100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand347, 1 ; 100

a256m     =         a110100010 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

; from a11001101
krand348  randi     krandamp, 1, .348
a110011011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand348, 1
krand349  randi     krandamp, 1, .349
a110011010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand349, 1 ; 102

; from a11001100
krand350  randi     krandamp, 1, .350
a110011001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand350, 1
krand351  randi     krandamp, 1, .351
a110011000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand351, 1 ; 104

; from a11001011
krand352  randi     krandamp, 1, .352
a110010111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand352, 1
krand353  randi     krandamp, 1, .353
a110010110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand353, 1 ; 106

; from a11001010
krand354  randi     krandamp, 1, .354
a110010101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand354, 1
krand355  randi     krandamp, 1, .355
a110010100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand355, 1 ; 108

a256n     =         a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

; from a11001001
krand356  randi     krandamp, 1, .356
a110010011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand356, 1
krand357  randi     krandamp, 1, .357
a110010010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand357, 1 ; 110

; from a11001000
krand358  randi     krandamp, 1, .358
a110010001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand358, 1
krand359  randi     krandamp, 1, .359
a110010000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand359, 1 ; 112

; from a11000111
krand360  randi     krandamp, 1, .360
a110001111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand360, 1
krand361  randi     krandamp, 1, .361
a110001110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand361, 1 ; 114

; from a11000110
krand362  randi     krandamp, 1, .362
a110001101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand362, 1
krand3633 randi     krandamp, 1, .3633
a110001100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand3633, 1 ; 116

a256o     =         a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

; from a11000101
krand363  randi     krandamp, 1, .363
a110001011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand363, 1
krand364  randi     krandamp, 1, .364
a110001010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand364, 1 ; 118

; from a11000100
krand365  randi     krandamp, 1, .365
a110001001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand365, 1
krand366  randi     krandamp, 1, .366
a110001000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand366, 1 ; 120

; from a11000011
krand367  randi     krandamp, 1, .367
a110000111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand367, 1
krand368  randi     krandamp, 1, .368
a110000110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand368, 1 ; 122

; from a11000010
krand369  randi     krandamp, 1, .369
a110000101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand369, 1
krand370  randi     krandamp, 1, .370
a110000100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand370, 1 ; 124

a256p     =         a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

; from a11000001
krand371  randi     krandamp, 1, .371
a110000011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand371, 1
krand372  randi     krandamp, 1, .372
a110000010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand372, 1 ; 126

; from a11000000
krand373  randi     krandamp, 1, .373
a110000001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand373, 1
krand374  randi     krandamp, 1, .374
a110000000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand374, 1 ; 128

; from a10111111
krand375  randi     krandamp, 1, .375
a101111111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand375, 1
krand376  randi     krandamp, 1, .376
a101111110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand376, 1 ; 130

; from a10111110
krand377  randi     krandamp, 1, .377
a101111101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand377, 1
krand378  randi     krandamp, 1, .378
a101111100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand378, 1 ; 132

a256q     =         a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

; from a10111101
krand379  randi     krandamp, 1, .379
a101111011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand379, 1
krand380  randi     krandamp, 1, .380
a101111010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand380, 1 ; 134

; from a10111100
krand381  randi     krandamp, 1, .381
a101111001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand381, 1
krand382  randi     krandamp, 1, .382
a101111000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand382, 1 ; 136

; from a10111011
krand383  randi     krandamp, 1, .383
a101110111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand383, 1
krand384  randi     krandamp, 1, .384
a101110110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand384, 1 ; 138

; from a10111010
krand385  randi     krandamp, 1, .385
a101110101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand385, 1
krand386  randi     krandamp, 1, .386
a101110100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand386, 1 ; 140

a256r     =         a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

; from a10111001
krand387  randi     krandamp, 1, .387
a101110011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand387, 1
krand388  randi     krandamp, 1, .388
a101110010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand388, 1 ; 142

; from a10111000
krand389  randi     krandamp, 1, .389
a101110001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand389, 1
krand390  randi     krandamp, 1, .390
a101110000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand390, 1 ; 144

; from a10110111
krand391  randi     krandamp, 1, .391
a101101111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand391, 1
krand392  randi     krandamp, 1, .392
a101101110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand392, 1 ; 146

; from a10110110
krand393  randi     krandamp, 1, .393
a101101101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand393, 1
krand394  randi     krandamp, 1, .394
a101101100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand394, 1 ; 148

a256s     =         a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

; from a10110101
krand395  randi     krandamp, 1, .395
a101101011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand395, 1
krand396  randi     krandamp, 1, .396
a101101010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand396, 1 ; 150

; from a10110100
krand397  randi     krandamp, 1, .397
a101101001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand397, 1
krand398  randi     krandamp, 1, .398
a101101000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand398, 1 ; 152

; from a10110011
krand399  randi     krandamp, 1, .399
a101100111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand399, 1
krand400  randi     krandamp, 1, .400
a101100110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand400, 1 ; 154

; from a10110010
krand401  randi     krandamp, 1, .401
a101100101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand401, 1
krand402  randi     krandamp, 1, .402
a101100100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand402, 1 ; 156

a256t     =         a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

; from a10110001
krand403  randi     krandamp, 1, .403
a101100011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand403, 1
krand404  randi     krandamp, 1, .404
a101100010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand404, 1 ; 158

; from a10110000
krand405  randi     krandamp, 1, .405
a101100001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand405, 1
krand406  randi     krandamp, 1, .406
a101100000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand406, 1 ; 160

; from a10101111
krand407  randi     krandamp, 1, .407
a101011111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand407, 1
krand408  randi     krandamp, 1, .408
a101011110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand408, 1 ; 162

; from a10101110
krand409  randi     krandamp, 1, .409
a101011101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand409, 1
krand410  randi     krandamp, 1, .410
a101011100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand410, 1 ; 164

a256u     =         a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

; from a10101101
krand411  randi     krandamp, 1, .411
a101011011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand411, 1
krand412  randi     krandamp, 1, .412
a101011010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand412, 1 ; 166

; from a10101100
krand413  randi     krandamp, 1, .413
a101011001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand413, 1
krand414  randi     krandamp, 1, .414
a101011000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand414, 1 ; 168

; from a10101011
krand415  randi     krandamp, 1, .415
a101010111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand415, 1
krand416  randi     krandamp, 1, .416
a101010110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand416, 1 ; 170

; from a10101010
krand417  randi     krandamp, 1, .417
a101010101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand417, 1
krand418  randi     krandamp, 1, .418
a101010100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand418, 1 ; 172

a256v     =         a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

; from a10101001
krand419  randi     krandamp, 1, .419
a101010011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand419, 1
krand420  randi     krandamp, 1, .420
a101010010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand420, 1 ; 174

; from a10101000
krand421  randi     krandamp, 1, .421
a101010001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand421, 1
krand423  randi     krandamp, 1, .423
a101010000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand423, 1 ; 176

; from a10100111
krand424  randi     krandamp, 1, .424
a101001111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand424, 1
krand425  randi     krandamp, 1, .425
a101001110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand425, 1 ; 178

; from a10100110
krand426  randi     krandamp, 1, .426
a101001101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand426, 1
krand427  randi     krandamp, 1, .427
a101001100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand427, 1 ; 180

a256w     =         a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

; from a10100101
krand428  randi     krandamp, 1, .428
a101001011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand428, 1
krand429  randi     krandamp, 1, .429
a101001010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand429, 1 ; 182

; from a10100100
krand430  randi     krandamp, 1, .430
a101001001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand430, 1
krand431  randi     krandamp, 1, .431
a101001000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand431, 1 ; 184

; from a10100011
krand432  randi     krandamp, 1, .432
a101000111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand432, 1
krand433  randi     krandamp, 1, .433
a101000110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand433, 1 ; 186

; from a10100010
krand434  randi     krandamp, 1, .434
a101000101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand434, 1
krand435  randi     krandamp, 1, .435
a101000100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand435, 1 ; 188

a256x     =         a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

; from a10100001
krand436  randi     krandamp, 1, .436
a101000011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand436, 1
krand437  randi     krandamp, 1, .437
a101000010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand437, 1 ; 190

; from a10100000
krand438  randi     krandamp, 1, .438
a101000001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand438, 1
krand439  randi     krandamp, 1, .439
a101000000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand439, 1 ; 192

; from a10011111
krand440  randi     krandamp, 1, .440
a100111111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand440, 1
krand441  randi     krandamp, 1, .441
a100111110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand441, 1 ; 194

; from a10011110
krand442  randi     krandamp, 1, .442
a100111101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand442, 1
krand443  randi     krandamp, 1, .443
a100111100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand443, 1 ; 196

a256y     =         a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

; from a10011101
krand444  randi     krandamp, 1, .444
a100111011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand444, 1
krand4444 randi     krandamp, 1, .4444
a100111010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand4444, 1 ; 198

; from a10011100
krand445  randi     krandamp, 1, .445
a100111001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand445, 1
krand446  randi     krandamp, 1, .446
a100111000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand446, 1 ; 200

; from a10011011
krand447  randi     krandamp, 1, .447
a100110111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand447, 1
krand448  randi     krandamp, 1, .448
a100110110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand448, 1 ; 202

; from a10011010
krand449  randi     krandamp, 1, .449
a100110101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand449, 1
krand450  randi     krandamp, 1, .450
a100110100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand450, 1 ; 204

a256z     =         a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

; from a10011001
krand451  randi     krandamp, 1, .451
a100110011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand451, 1
krand452  randi     krandamp, 1, .452
a100110010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand452, 1 ; 206

; from a10011000
krand453  randi     krandamp, 1, .453
a100110001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand453, 1
krand454  randi     krandamp, 1, .454
a100110000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand454, 1 ; 208

; from a10010111
krand455  randi     krandamp, 1, .455
a100101111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand455, 1
krand456  randi     krandamp, 1, .456
a100101110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand456, 1 ; 210

; from a10010110
krand457  randi     krandamp, 1, .457
a100101101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand457, 1
krand458  randi     krandamp, 1, .458
a100101100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand458, 1 ; 212

a256a2    =         a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

; from a10010101
krand459  randi     krandamp, 1, .459
a100101011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand459, 1
krand460  randi     krandamp, 1, .460
a100101010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand460, 1 ; 214

; from a10010100
krand461  randi     krandamp, 1, .461
a100101001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand461, 1
krand462  randi     krandamp, 1, .462
a100101000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand462, 1 ; 216

; from a10010011
krand463  randi     krandamp, 1, .463
a100100111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand463, 1
krand464  randi     krandamp, 1, .464
a100100110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand464, 1 ; 218

; from a10010010
krand465  randi     krandamp, 1, .465
a100100101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand465, 1
krand466  randi     krandamp, 1, .466
a100100100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand466, 1 ; 220

a256b2    =         a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

; from a10010001
krand467  randi     krandamp, 1, .467
a100100011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand467, 1
krand468  randi     krandamp, 1, .468
a100100010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand468, 1 ; 222

; from a10010000
krand469  randi     krandamp, 1, .469
a100100001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand469, 1
krand470  randi     krandamp, 1, .470
a100100000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand470, 1 ; 224

; from a10001111
krand471  randi     krandamp, 1, .471
a100011111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand471, 1
krand472  randi     krandamp, 1, .472
a100011110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand472, 1 ; 226

; from a10001110
krand473  randi     krandamp, 1, .473
a100011101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand473, 1
krand474  randi     krandamp, 1, .474
a100011100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand474, 1 ; 228

a256c2    =         a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

; from a10001101
krand475  randi     krandamp, 1, .475
a100011011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand475, 1
krand476  randi     krandamp, 1, .476
a100011010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand476, 1 ; 230

; from a10001100
krand477  randi     krandamp, 1, .477
a100011001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand477, 1
krand478  randi     krandamp, 1, .478
a100011000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand478, 1 ; 232

; from a10001011
krand479  randi     krandamp, 1, .479
a100010111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand479, 1
krand480  randi     krandamp, 1, .480
a100010110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand480, 1 ; 234

; from a10001010
krand481  randi     krandamp, 1, .481
a100010101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand481, 1
krand482  randi     krandamp, 1, .482
a100010100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand482, 1 ; 236

a256d2    =         a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

; from a10001001
krand483  randi     krandamp, 1, .483
a100010011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand483, 1
krand484  randi     krandamp, 1, .484
a100010010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand484, 1 ; 238

; from a10001000
krand485  randi     krandamp, 1, .485
a100010001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand485, 1
krand486  randi     krandamp, 1, .486
a100010000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand486, 1 ; 240

; from a10000111
krand487  randi     krandamp, 1, .487
a100001111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand487, 1
krand488  randi     krandamp, 1, .488
a100001110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand488, 1 ; 242

; from a10000110
krand489  randi     krandamp, 1, .489
a100001101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand489, 1
krand490  randi     krandamp, 1, .490
a100001100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand490, 1 ; 244

a256e2    =         a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

; from a10000101
krand491  randi     krandamp, 1, .491
a100001011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand491, 1
krand492  randi     krandamp, 1, .492
a100001010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand492, 1 ; 246

; from a10000100
krand493  randi     krandamp, 1, .493
a100001001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand493, 1
krand494  randi     krandamp, 1, .494
a100001000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand494, 1 ; 248

; from a10000011
krand495  randi     krandamp, 1, .495
a100000111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand495, 1
krand496  randi     krandamp, 1, .496
a100000110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand496, 1 ; 250

; from a10000010
krand497  randi     krandamp, 1, .497
a100000101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand497, 1
krand498  randi     krandamp, 1, .498
a100000100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand498, 1 ; 252

a256f2    =         a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

; from a10000001
krand499  randi     krandamp, 1, .499
a100000011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand499, 1
krand500  randi     krandamp, 1, .500
a100000010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand500, 1 ; 254

; from a10000000
krand501  randi     krandamp, 1, .501
a100000001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand501, 1
krand502  randi     krandamp, 1, .502
a100000000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand502, 1 ; 256

a256g2    =         a100000011 + a100000010 + a100000001 + a100000000

a3        =         a1 + a11 + a10
kvol3     linseg    p89, p3*p90, p91, p3*p92, p93, p3*p94, p93

a7        =         a111 + a110 + a101 + a100
kvol7     linseg    p95, p3*p96, p97, p3*p98, p99, p3*p100, p99

a8        =         a1111 + a1110 + a1101 + a1100 + a1011 + a1010 + a1001 + a1000
kvol8     linseg    p101, p3*p102, p103, p3*p104, p105, p3*p106, p105

a16a      =         a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000
a16b      =         a10111 + a10110 + a10101 + a10100 + a10011 + a10010 + a10001 + a10000
kvol16    linseg    p107, p3*p108, p109, p3*p110, p111, p3*p112, p111

a32       =         a32a + a32b + a32c + a32d
kvol32    linseg    p113, p3*p114, p115, p3*p116, p117, p3*p118, p117

a64       =         a64a + a64b + a64c + a64d + a64e + a64f + a64g  + a64h
kvol64    linseg    p119, p3*p120, p121, p3*p122, p123, p3*p124, p123

a128F     =         a128a + a128b + a128c + a128d + a128e + a128f + a128g + a128h
a128S     =         a128i + a128j + a128k + a128l + a128m + a128n + a128o + a128p
a128      =         a128S + a128F
kvol128   linseg    p125, p3*p126, p127, p3*p128, p129, p3*p130, p129

a256      =         a256a + a256b + a256c + a256d + a256e + a256f + a256g + a256h + a256i
a256ss    =         a256j + a256k + a256l + a256m + a256n + a256o + a256p +a256q + a256r + a256s + a256t + a256u + a256v
a256sss   =         a256w + a256x + a256y + a256z + a256a2 + a256b2 + a256c2 + a256d2 + a256g2

a256fff   =         a256 + a256ss + a256sss
kvol256   linseg    p131, p3*p132, p133, p3*p134, p135, p3*p136, p135

af        =         a3*kvol3 + a7*kvol7 + a8*kvol8 + a16a*kvol16 + a16b*kvol16 + a32*kvol32 + a64*kvol64 + a128*kvol128 + a256fff*kvol256

; OVERALL VOLUME

koverall  linseg    0, p137, 1, .1, 1                           ; <----------p137 is not relative time, not p3*whatever fraction, but seconds

          outs ((af*koverall *p138)/6425)*0.06, ((af*koverall*p139)/6425)*0.06

; garvb   =      garvb + af*koverall*.2
          endin

          instr     33

; rand envelope
krandamp  linseg    p82, p3*p83, p84, p3*p85, p86, p3*87, p88

; ORIGINAL LINE
kvol      linseg    0, .01, 0, p3*p14, p15, p3*p16, p15, p3*p17, 0, .01, 0
krand1    randi     krandamp, 1, .001
a1        oscil     kvol, p5 + krand1, 1
; FIRST 2 BRANCHES
kvol2     linseg    0, .01, 0, p3*p18, p19, p3*p20, p21, p3*p22, p21, p3*p23, 0, .01, 0
kfreq2    linseg    1, p3*p66, 1, p3*p67, p6, p3*p67, p6, .01, p6
; UP
krand2    randi     krandamp, 1, .002
a11       oscil     kvol2, p5 + kfreq2 + krand2, 1
; DOWN
krand3    randi     krandamp, 1, .003
a10       oscil     kvol2, p5 - kfreq2 + krand3, 1

; SECOND 4 BRANCHES
kvol4     linseg    0, .01, 0, p3*p24, p25, p3*p26, p27, p3*p28, p27, p3*p29, 0, .01, 0
kfreq4    linseg    0, p3*p68, 0, p3*p69, p7, 1, p7

; from a11
krand4    randi     krandamp, 1, .004
a111      oscil     kvol4, p5 + kfreq2 + kfreq4, 1
krand5    randi     krandamp, 1, .005
a110      oscil     kvol4, p5 + kfreq2 - kfreq4, 1

; from a10
krand6    randi     krandamp, 1, .006
a101      oscil     kvol4, p5 - kfreq2 + kfreq4, 1
krand7    randi     krandamp, 1, .007
a100      oscil     kvol4, p5 - kfreq2 - kfreq4, 1

; THIRD 8 BRANCHES
kvol8     linseg    0, .01, 0, p3*p30, p31, p3*p32, p33, p3*p34, p33, p3*p35, 0, .01, 0
kfreq8    linseg    0, p3*p70, 0, p3*p71, p8, 1, p8

; from a111
krand8    randi     krandamp, 1, .007
a1111     oscil     kvol8, p5 + kfreq2 + kfreq4 + kfreq8 + krand8, 1
krand9    randi     krandamp, 1, .008
a1110     oscil     kvol8, p5 + kfreq2 + kfreq4 - kfreq8 + krand9, 1
; from a110
krand10   randi     krandamp, 1, .009
a1101     oscil     kvol8, p5 + kfreq2 - kfreq4 + kfreq8 + krand10, 1
krand11   randi     krandamp, 1, .010
a1100     oscil     kvol8, p5 + kfreq2 - kfreq4 - kfreq8 + krand11, 1
; from a101
krand12   randi     krandamp, 1, .011
a1011     oscil     kvol8, p5 - kfreq2 + kfreq4 + kfreq8 + krand12, 1
krand13   randi     krandamp, 1, .012
a1010     oscil     kvol8, p5 - kfreq2 + kfreq4 - kfreq8 + krand13, 1
; from a100
krand14   randi     krandamp, 1, .013
a1001     oscil     kvol8, p5 - kfreq2 - kfreq4 + kfreq8 + krand14, 1
krand15   randi     krandamp, 1, .014
a1000     oscil     kvol8, p5 - kfreq2 - kfreq4 - kfreq8 + krand15, 1

; FOURTH 16 BRANCHES
kvol16    linseg    0, 0.1, 0, p3*p36, p37, p3*p38, p39, p3*p40, p39, p3*p41, 0, .01, 0
kfreq16   linseg    0, p3*p72, 0, p3*p73, p9, 1, p9
; from a1111
krand16   randi     krandamp, 1, .016
a11111    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand16, 1
krand17   randi     krandamp, 1, .017
a11110    oscil     kvol16, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand17, 1

; from a1110
krand18   randi     krandamp, 1, .018
a11101    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand18, 1
krand19   randi     krandamp, 1, .019
a11100    oscil     kvol16, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand19, 1

; from a1101
krand20   randi     krandamp, 1, .020
a11011    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand20, 1
krand21   randi     krandamp, 1, .021
a11010    oscil     kvol16, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand20, 1

; from a1100
krand22   randi     krandamp, 1, .022
a11001    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand22, 1
krand23   randi     krandamp, 1, .023
a11000    oscil     kvol16, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand23, 1

; from a1011
krand24   randi     krandamp, 1, .024
a10111    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + krand24, 1
krand25   randi     krandamp, 1, .025
a10110    oscil     kvol16, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + krand25, 1
; from a1010
krand26   randi     krandamp, 1, .026
a10101    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + krand26, 1
krand27   randi     krandamp, 1, .027
a10100    oscil     kvol16, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + krand27, 1

; from a1001
krand28   randi     krandamp, 1, .028
a10011    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + krand28, 1 ; 13
krand29   randi     krandamp, 1, .029
a10010    oscil     kvol16, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + krand29, 1
; from a1000
krand30   randi     krandamp, 1, .030
a10001    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + krand30, 1
krand31   randi     krandamp, 1, .031
a10000    oscil     kvol16, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + krand31, 1

; FIFTH 32 BRANCHES
kvol32    linseg    0, .01, 0, p3*p42, p43, p3*p44, p45, p3*p46, p45, p3*p47, 0, .01, 0
kfreq32   linseg    0, p3*p74, 0, p3*p75, p10, 1, p10

; from a11111
krand32   randi     krandamp, 1, .032
a111111   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand32, 1
krand33   randi     krandamp, 1, .033
a111110   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand33, 1

; from a11110
krand34   randi     krandamp, 1, .034
a111101   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand34, 1
krand35   randi     krandamp, 1, .035
a111100   oscil     kvol32, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand35, 1

; from a11101
krand36   randi     krandamp, 1, .036
a111011   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand36, 1 ; 5
krand37   randi     krandamp, 1, .037
a111010   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand37, 1

; from a11100
krand38   randi     krandamp, 1, .038
a111001   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand38, 1
krand39   randi     krandamp, 1, .039
a111000   oscil     kvol32, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand39, 1

a32a      =         a111111 + a111110 + a111101 + a111100 + a111011 + a111010 + a111001 + a111000

; from a11011
krand40   randi     krandamp, 1, .040
a110111   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand40, 1 ; 9
krand41   randi     krandamp, 1, .041
a110110   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand41, 1

; from a11010
krand42   randi     krandamp, 1, .042
a110101   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand42, 1
krand43   randi     krandamp, 1, .043
a110100   oscil     kvol32, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand43, 1

; from a11001
krand44   randi     krandamp, 1, .044
a110011   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand44, 1 ; 13
krand45   randi     krandamp, 1, .045
a110010   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand45, 1

; from a11000
krand46   randi     krandamp, 1, .046
a110001   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand46, 1 ; 15
krand47   randi     krandamp, 1, .047
a110000   oscil     kvol32, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand47, 1

a32b      =         a110111 + a110110 + a110101 + a110100 + a110011 + a110010 + a110001 + a110000

; from a10111
krand48   randi     krandamp, 1, .048
a101111   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand48, 1
krand49   randi     krandamp, 1, .049
a101110   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand49, 1

; from a10110
krand49   randi     krandamp, 1, .049
a101101   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand49, 1 ; 19
krand50   randi     krandamp, 1, .050
a101100   oscil     kvol32, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand50, 1

; from a10101
krand50   randi     krandamp, 1, .050
a101011   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand50, 1 ; 21
krand51   randi     krandamp, 1, .051
a101010   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand51, 1

; from a10100
krand52   randi     krandamp, 1, .052
a101001   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand52, 1 ; 23
krand53   randi     krandamp, 1, .053
a101000   oscil     kvol32, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand53, 1

a32c      =         a101111 + a101110 + a101101 + a101100 + a101101 + a101100 + a101001 + a101000

; from a10011
krand54   randi     krandamp, 1, .054
a100111   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + krand54, 1
krand55   randi     krandamp, 1, .055
a100110   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + krand55, 1

; from a10010
krand56   randi     krandamp, 1, .056
a100101   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + krand56, 1 ; 27
krand57   randi     krandamp, 1, .057
a100100   oscil     kvol32, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + krand57, 1

; from a10001
krand58   randi     krandamp, 1, .058
a100011   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + krand58, 1
krand59   randi     krandamp, 1, .059
a100010   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + krand59, 1

; from a10000
krand60   randi     krandamp, 1, .060
a100001   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + krand60, 1
krand61   randi     krandamp, 1, .061
a100000   oscil     kvol32, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + krand61, 1

a32d      =         a100111 + a100110 + a100101 + a100100 + a100011 + a100010 + a100001 + a100000

; SIXTH 64 BRANCHES
kvol64    linseg    0, .01, 0, p3*p48, p49, p3*p50, p51, p3*p52, p51, p3*p53, 0, .01, 0
kfreq64   linseg    0, p3*p76, 0, p3*p77, p11, 1, p11

; from a111111
krand62   randi     krandamp, 1, .062
a1111111  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand62, 1
krand63   randi     krandamp, 1, .063
a1111110  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand63, 1 ; 2

; from a111110
krand64   randi     krandamp, 1, .064
a1111101  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand64, 1
krand65   randi     krandamp, 1, .065
a1111100  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand65, 1 ; 4

; from a111101
krand66   randi     krandamp, 1, .066
a1111011  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand66, 1
krand67   randi     krandamp, 1, .067
a1111010  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand67, 1 ; 6

; from a111100
krand68   randi     krandamp, 1, .068
a1111001  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand68, 1
krand69   randi     krandamp, 1, .069
a1111000  oscil     kvol64, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand69, 1 ; 8

a64a      =         a1111111 + a1111110 + a1111101 + a1111100 + a1111011 + a1111010 + a1111001 + a1111000

; from a111011
krand70   randi     krandamp, 1, .070
a1110111  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand70, 1
krand71   randi     krandamp, 1, .071
a1110110  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand71, 1

; from a111010
krand72   randi     krandamp, 1, .072
a1110101  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand72, 1 ; 12
krand73   randi     krandamp, 1, .073
a1110100  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand73, 1

; from a111001
krand74   randi     krandamp, 1, .074
a1110011  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand74, 1
krand75   randi     krandamp, 1, .075
a1110010  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand75, 1

; from a111000
krand76   randi     krandamp, 1, .076
a1110001  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand76, 1 ; 16
krand77   randi     krandamp, 1, .077
a1110000  oscil     kvol64, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand77, 1

a64b      =         a1110111 + a1110110 + a1110101 + a1110100 + a1110011 + a1110010 + a1110001 + a1110000

; from a110111
krand78   randi     krandamp, 1, .078
a1101111  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand78, 1
krand79   randi     krandamp, 1, .079
a1101110  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand79, 1

; from a110110
krand80   randi     krandamp, 1, .080
a1101101  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand80, 1 ; 20
krand81   randi     krandamp, 1, .081
a1101100  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand81, 1

; from a110101
krand82   randi     krandamp, 1, .082
a1101011  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand82, 1
krand83   randi     krandamp, 1, .083
a1101010  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand83, 1

; from a110100
krand84   randi     krandamp, 1, .084
a1101001  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand84, 1 ; 24
krand85   randi     krandamp, 1, .085
a1101000  oscil     kvol64, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand85, 1

a64c      =         a1101111 + a1101110 + a1101101 + a1101100 + a1101011 + a1101010 + a1101001 + a1101000

; from a110011
krand86   randi     krandamp, 1, .086
a1100111  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand86, 1
krand87   randi     krandamp, 1, .087
a1100110  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand87, 1 ; 26

; from a110010
krand88   randi     krandamp, 1, .088
a1100101  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand88, 1
krand89   randi     krandamp, 1, .089
a1100100  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand89, 1 ; 28

; from a110001
krand90   randi     krandamp, 1, .090
a1100011  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand90, 1
krand91   randi     krandamp, 1, .091
a1100010  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand91, 1 ; 30

; from a110000
krand92   randi     krandamp, 1, .092
a1100001  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand92, 1
krand93   randi     krandamp, 1, .093
a1100000  oscil     kvol64, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand93, 1 ; 32

a64d      =         a1100111 + a1100110 + a1100101 + a1100100 + a1100001 + a1100000 + a1100001 + a1100000

; from a101111
krand94   randi     krandamp, 1, .094
a1011111  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand94, 1
krand95   randi     krandamp, 1, .095
a1011110  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand95, 1

; from a101110
krand96   randi     krandamp, 1, .096
a1011101  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand96, 1
krand97   randi     krandamp, 1, .097
a1011100  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand97, 1 ; 36

; from a101101
krand98   randi     krandamp, 1, .098
a1011011  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand98, 1
krand99   randi     krandamp, 1, .099
a1011010  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand99, 1

; from a101100
krand100  randi     krandamp, 1, .100
a1011001  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand100, 1
krand101  randi     krandamp, 1, .101
a1011000  oscil     kvol64, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand101, 1 ; 40

a64e      =         a1011111 + a1011110 + a1011101 + a1011100 + a1011011 + a1011010 + a1011001 + a1011000

; from a101011
krand102  randi     krandamp, 1, .103
a1010111  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand102, 1
krand103  randi     krandamp, 1, .103
a1010110  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand103, 1

; from a101010
krand104  randi     krandamp, 1, .104
a1010101  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand104, 1
krand105  randi     krandamp, 1, .105
a1010100  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand105, 1 ; 44

; from a101001
krand106  randi     krandamp, 1, .106
a1010011  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand106, 1
krand107  randi     krandamp, 1, .107
a1010010  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand107, 1

; from a101000
krand108  randi     krandamp, 1, .108
a1010001  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand108, 1
krand109  randi     krandamp, 1, .109
a1010000  oscil     kvol64, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand109, 1 ; 48

a64f      =         a1010111 + a1010110 + a1010101 + a1010100 + a1010011 + a1010010 + a1010001 + a1010000

; from a100111
krand110  randi     krandamp, 1, .110
a1001111  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand110, 1
krand111  randi     krandamp, 1, .111
a1001110  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand111, 1

; from a100110
krand111  randi     krandamp, 1, .111
a1001101  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand111, 1
krand112  randi     krandamp, 1, .112
a1001100  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand112, 1 ; 52

; from a100101
krand113  randi     krandamp, 1, .113
a1001011  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand113, 1
krand114  randi     krandamp, 1, .114
a1001010  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand114, 1

; from a100100
krand115  randi     krandamp, 1, .115
a1001001  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand115, 1
krand116  randi     krandamp, 1, .116
a1001000  oscil     kvol64, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand115, 1 ; 56

a64g      =         a1001111 + a1001110 + a1001101 + a1001100 + a1001011 + a1001010 + a1001001 + a1001000

; from a100011
krand117  randi     krandamp, 1, .117
a1000111  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + krand117, 1
krand118  randi     krandamp, 1, .118
a1000110  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + krand118, 1

; from a100010
krand119  randi     krandamp, 1, .119
a1000101  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + krand119, 1
krand120  randi     krandamp, 1, .120
a1000100  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + krand120, 1 ; 60

; from a100001
krand1200 randi     krandamp, 1, .120
a1000011  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + krand1200, 1
krand121  randi     krandamp, 1, .121
a1000010  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + krand121, 1

; from a100000
krand122  randi     krandamp, 1, .122
a1000001  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + krand122, 1
krand123  randi     krandamp, 1, .123
a1000000  oscil     kvol64, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + krand123, 1 ; 64

a64h      =         a1000111 + a1000111 + a1000101 + a1000100 + a1000011 + a1000010 + a1000001 + a1000000

; SEVENTH 128 BRANCHES

kvol128   linseg    0, .01, 0, p3*p54, p55, p3*p56, p57, p3*p58, p57, p3*p59, 0, .01, 0
kfreq128  linseg    0, p3*p78, 0, p3*p79, p12, 1, p12

; from a1111111
krand124  randi     krandamp, 1, .124
a11111111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand124, 1
krand125  randi     krandamp, 1, .125
a11111110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand125, 1 ; 2

; from a1111110
krand126  randi     krandamp, 1, .126
a11111101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand126, 1
krand127  randi     krandamp, 1, .127
a11111100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand127, 1 ; 4

; from a1111101
krand128  randi     krandamp, 1, .128
a11111011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand128, 1
krand129  randi     krandamp, 1, .129
a11111010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand129, 1 ; 6

; from a1111100
krand130  randi     krandamp, 1, .130
a11111001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand130, 1
krand131  randi     krandamp, 1, .131
a11111000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand131, 1 ; 8

a128a     =         a11111111 + a11111110 + a11111101 + a11111100 + a11111011 + a11111010 + a11111001 + a11111000

; from a1111011
krand132  randi     krandamp, 1, .132
a11110111 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand132, 1
krand133  randi     krandamp, 1, .133
a11110110 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand133, 1 ; 10

; from a1111010
krand134  randi     krandamp, 1, .134
a11110101 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand134, 1
krand135  randi     krandamp, 1, .135
a11110100 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand135, 1 ; 12

; from a1111001
krand136  randi     krandamp, 1, .136
a11110011 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand136, 1
krand137  randi     krandamp, 1, .137
a11110010 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand137, 1 ; 14

; from a1111000
krand138  randi     krandamp, 1, .138
a11110001 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand138, 1
krand139  randi     krandamp, 1, .139
a11110000 oscil     kvol128, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand139, 1 ; 16

a128b     =         a11110111 + a11110110 + a11110101 + a11110100 + a11110011 + a11110010 + a11110001 + a11110000

; from a1110111
krand140  randi     krandamp, 1, .140
a11101111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand140, 1
krand141  randi     krandamp, 1, .141
a11101110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand141, 1 ; 18

; from a1110110
krand142  randi     krandamp, 1, .142
a11101101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand142, 1
krand143  randi     krandamp, 1, .143
a11101100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand143, 1 ; 20

; from a1110101
krand144  randi     krandamp, 1, .144
a11101011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand144, 1
krand145  randi     krandamp, 1, .145
a11101010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand145, 1 ; 22

; from a1110100
krand146  randi     krandamp, 1, .146
a11101001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand146, 1
krand147  randi     krandamp, 1, .147
a11101000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand147, 1 ; 24

a128c     =         a11101111 + a11101110 + a11101101 + a11101100 + a11101011 + a11101010 + a11101001 + a11101000

; from a1110011
krand148  randi     krandamp, 1, .148
a11100111 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand148, 1
krand149  randi     krandamp, 1, .149
a11100110 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand149, 1 ; 26

; from a1110010
krand150  randi     krandamp, 1, .150
a11100101 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand150, 1
krand151  randi     krandamp, 1, .151
a11100100 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand151, 1 ; 28

; from a1110001
krand152  randi     krandamp, 1, .152
a11100011 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand152, 1
krand153  randi     krandamp, 1, .153
a11100010 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand153, 1 ; 30

; from a1110000
krand154  randi     krandamp, 1, .154
a11100001 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand154, 1
krand155  randi     krandamp, 1, .155
a11100000 oscil     kvol128, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand155, 1 ; 32

a128d     =         a11100111 + a11100110 + a11100101 + a11100100 + a11100011 + a11100010 + a11100001 + a11100000

; from a1101111
krand156  randi     krandamp, 1, .156
a11011111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand156, 1
krand157  randi     krandamp, 1, .157
a11011110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand157, 1 ; 34

; from a1101110
krand158  randi     krandamp, 1, .158
a11011101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand158, 1
krand159  randi     krandamp, 1, .159
a11011100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand159, 1 ; 36

; from a1101101
krand160  randi     krandamp, 1, .160
a11011011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 + kfreq128 + krand160, 1
krand161  randi     krandamp, 1, .161
a11011010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq128 - kfreq128 + krand161, 1 ; 38

; from a1101100
krand162  randi     krandamp, 1, .162
a11011001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand162, 1
krand163  randi     krandamp, 1, .163
a11011000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand163, 1 ; 40

a128e     =         a11011111 + a11011110 + a11011101 + a11011100 + a11011011 + a11011010 + a11011001 + a11011000

; from a1101011
krand164  randi     krandamp, 1, .164
a11010111 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand164, 1
krand165  randi     krandamp, 1, .165
a11010110 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand165, 1 ; 42

; from a1101010
krand166  randi     krandamp, 1, .166
a11010101 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand166, 1
krand167  randi     krandamp, 1, .167
a11010100 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand167, 1 ; 44

; from a1101001
krand168  randi     krandamp, 1, .168
a11010011 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand168, 1
krand169  randi     krandamp, 1, .169
a11010010 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand169, 1 ; 46

; from a1101000
krand170  randi     krandamp, 1, .170
a11010001 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand170, 1
krand171  randi     krandamp, 1, .171
a11010000 oscil     kvol128, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand171, 1 ; 48

a128f     =         a11010111 + a11010110 + a11010101 + a11010100 + a11010011 + a11010010 + a11010001 + a11010000

; from a1100111
krand172  randi     krandamp, 1, .172
a11001111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand172, 1
krand173  randi     krandamp, 1, .173
a11001110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand173, 1 ; 50

; from a1100110
krand174  randi     krandamp, 1, .174
a11001101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand174, 1
krand175  randi     krandamp, 1, .175
a11001100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand175, 1 ; 52

; from a1100101
krand176  randi     krandamp, 1, .176
a11001011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand176, 1
krand177  randi     krandamp, 1, .177
a11001010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand177, 1 ; 54

; from a1100100
krand178  randi     krandamp, 1, .178
a11001001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand178, 1
krand179  randi     krandamp, 1, .179
a11001000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand179, 1 ; 56

a128g     =         a11001111 + a11001110 + a11001101 + a11001100 + a11001011 + a11001010 + a11001001 + a11001000

; from a1100011
krand180  randi     krandamp, 1, .180
a11000111 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand180, 1
krand181  randi     krandamp, 1, .181
a11000110 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand181, 1 ; 58

; from a1100010
krand182  randi     krandamp, 1, .182
a11000101 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand182, 1
krand183  randi     krandamp, 1, .183
a11000100 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand183, 1 ; 60

; from a1100001
krand184  randi     krandamp, 1, .184
a11000011 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand184, 1
krand185  randi     krandamp, 1, .185
a11000010 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand185, 1 ; 62

; from a1100000
krand186  randi     krandamp, 1, .186
a11000001 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand186, 1
krand187  randi     krandamp, 1, .187
a11000000 oscil     kvol128, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand187, 1 ; 64

a128h     =         a11000111 + a11000110 + a11000101 + a11000100 + a11000011 + a11000010 + a11000001 + a11000000

; from a1011111
krand188  randi     krandamp, 1, .188
a10111111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand188, 1
krand189  randi     krandamp, 1, .189
a10111110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand189, 1 ; 66

; from a1011110
krand190  randi     krandamp, 1, .190
a10111101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand190, 1
krand191  randi     krandamp, 1, .191
a10111100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand191, 1 ; 68

; from a1011101
krand192  randi     krandamp, 1, .192
a10111011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand192, 1
krand193  randi     krandamp, 1, .193
a10111010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand193, 1 ; 70

; from a1011100
krand194  randi     krandamp, 1, .194
a10111001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand194, 1
krand195  randi     krandamp, 1, .195
a10111000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand195, 1 ; 72

a128i     =         a10111111 + a10111110 + a10111101 + a10111100 + a10111011 + a10111010 + a10111001 + a10111000

; from a1011011
krand196  randi     krandamp, 1, .196
a10110111 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand196, 1
krand197  randi     krandamp, 1, .197
a10110110 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand197, 1 ; 74

; from a1011010
krand198  randi     krandamp, 1, .198
a10110101 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand198, 1
krand199  randi     krandamp, 1, .199
a10110100 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand199, 1 ; 76

; from a1011001
krand200  randi     krandamp, 1, .200
a10110011 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand200, 1
krand201  randi     krandamp, 1, .201
a10110010 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand201, 1 ; 78

; from a1011000
krand202  randi     krandamp, 1, .202
a10110001 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand202, 1
krand203  randi     krandamp, 1, .203
a10110000 oscil     kvol128, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand203, 1 ; 80

a128j     =         a10110111 + a10110110 + a10110101 + a10110100 + a10110011 + a10110010 + a10110001 + a10110000

; from a1010111
krand204  randi     krandamp, 1, .204
a10101111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand204, 1
krand205  randi     krandamp, 1, .205
a10101110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand205, 1 ; 82

; from a1010110
krand206  randi     krandamp, 1, .206
a10101101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand206, 1
krand207  randi     krandamp, 1, .207
a10101100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand207, 1 ; 84

; from a1010101
krand207  randi     krandamp, 1, .207
a10101011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand207, 1
krand208  randi     krandamp, 1, .208
a10101010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand208, 1 ; 86

; from a1010100
krand209  randi     krandamp, 1, .209
a10101001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand209, 1
krand210  randi     krandamp, 1, .210
a10101000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand210, 1 ; 88

a128k     =         a10101111 + a10101110 + a10101101 + a10101100 + a10101011 + a10101010 + a10101001 + a10101000

; from a1010011
krand211  randi     krandamp, 1, .211
a10100111 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand211, 1
krand212  randi     krandamp, 1, .212
a10100110 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand212, 1 ; 90

; from a1010010
krand213  randi     krandamp, 1, .213
a10100101 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand213, 1
krand214  randi     krandamp, 1, .214
a10100100 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand214, 1 ; 92

; from a1010001
krand215  randi     krandamp, 1, .215
a10100011 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand215, 1
krand216  randi     krandamp, 1, .216
a10100010 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand216, 1 ; 94

; from a1010000
krand217  randi     krandamp, 1, .217
a10100001 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand217, 1
krand218  randi     krandamp, 1, .218
a10100000 oscil     kvol128, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand218, 1 ; 96

a128l     =         a10100111 + a10100110 + a10100101 + a10100100 + a10100011 + a10100010 + a10100001 + a10100000

; from a1001111
krand219  randi     krandamp, 1, .219
a10011111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand219, 1
krand220  randi     krandamp, 1, .221
a10011110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand220, 1 ; 98

; from a1001110
krand221  randi     krandamp, 1, .221
a10011101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand221, 1
krand222  randi     krandamp, 1, .222
a10011100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand222, 1 ; 100

; from a1001101
krand223  randi     krandamp, 1, .223
a10011011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand223, 1
krand224  randi     krandamp, 1, .224
a10011010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand224, 1 ; 102

; from a1001100
krand224  randi     krandamp, 1, .224
a10011001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand224, 1
krand225  randi     krandamp, 1, .225
a10011000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand225, 1 ; 104

a128m     =         a10011111 + a10011110 + a10011101 + a10011100 + a10011011 + a10011010 + a10011001 + a10011000

; from a1001011
krand226  randi     krandamp, 1, .226
a10010111 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand226, 1
krand227  randi     krandamp, 1, .227
a10010110 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand227, 1 ; 106

; from a1001010
krand228  randi     krandamp, 1, .228
a10010101 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand228, 1
krand229  randi     krandamp, 1, .229
a10010100 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand229, 1 ; 108

; from a1001001
krand230  randi     krandamp, 1, .230
a10010011 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand230, 1
krand231  randi     krandamp, 1, .231
a10010010 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand231, 1 ; 110

; from a1001000
krand232  randi     krandamp, 1, .232
a10010001 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand232, 1
krand233  randi     krandamp, 1, .233
a10010000 oscil     kvol128, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand233, 1 ; 112

a128n     =         a10010111 + a10010110 + a10010101 + a10010100 + a10010011 + a10010010 + a10010001 + a10010000

; from a1000111
krand234  randi     krandamp, 1, .234
a10001111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand234, 1
krand235  randi     krandamp, 1, .235
a10001110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand235, 1 ; 114

; from a1000110
krand236  randi     krandamp, 1, .236
a10001101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand236, 1
krand237  randi     krandamp, 1, .237
a10001100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand237, 1 ; 116

; from a1000101
krand238  randi     krandamp, 1, .238
a10001011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand238, 1
krand239  randi     krandamp, 1, .239
a10001010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand239, 1 ; 118

; from a1000100
krand240  randi     krandamp, 1, .240
a10001001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand240, 1
krand241  randi     krandamp, 1, .241
a10001000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand241, 1 ; 120

a128o     =         a10001111 + a10001110 + a10001101 + a10001100 + a10001011 + a10001010 + a10001001 + a10001000

; from a1000011
krand242  randi     krandamp, 1, .242
a10000111 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + krand242, 1
krand243  randi     krandamp, 1, .243
a10000110 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + krand243, 1 ; 122

; from a1000010
krand244  randi     krandamp, 1, .244
a10000101 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + krand244, 1
krand245  randi     krandamp, 1, .245
a10000100 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + krand245, 1 ; 124

; from a1000001
krand246  randi     krandamp, 1, .246
a10000011 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + krand246, 1
krand247  randi     krandamp, 1, .247
a10000010 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + krand247, 1 ; 126

; from a1000000
krand247  randi     krandamp, 1, .247
a10000001 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + krand247, 1
krand248  randi     krandamp, 1, .248
a10000000 oscil     kvol128, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + krand248, 1 ; 128

a128p     =         a10000111 + a10000110 + a10000101 + a10000100 + a10000011 + a10000010 + a10000001 + a10000000

; EIGHT 256 BRANCHES

kvol256   linseg    0, .01, 0, p3*p60, p61, p3*p62, p63, p3*p64, p63, p3*p65, 0, .01, 0
kfreq256  linseg    0, p3*p80, 0, p3*p81, p13, 1, p13

; from a11111111
krand249  randi     krandamp, 1, .249
a111111111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand249, 1
krand2490 randi     krandamp, 1, .2491
a111111110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand2490, 1 ; 2

; from a11111110
krand250  randi     krandamp, 1, .250
a111111101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand250, 1
krand251  randi     krandamp, 1, .251
a111111100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand251, 1 ; 4

; from a11111101
krand252  randi     krandamp, 1, .252
a111111011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand252, 1
krand253  randi     krandamp, 1, .253
a111111010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand253, 1 ; 6

; from a11111100
krand254  randi     krandamp, 1, .254
a111111001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand254, 1
krand255  randi     krandamp, 1, .255
a111111000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand255, 1 ; 8

a256a     =         a111111111 + a111111110 + a111111101 + a111111100 + a111111011 + a111111010 + a111111001 + a111111000

; from a11111011
krand256  randi     krandamp, 1, .256
a111110111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand256, 1
krand257  randi     krandamp, 1, .257
a111110110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand257, 1 ; 10

; from a11111010
krand258  randi     krandamp, 1, .258
a111110101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand258, 1
krand259  randi     krandamp, 1, .259
a111110100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand259, 1 ; 12

; from a11111001
krand260  randi     krandamp, 1, .260
a111110011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand260, 1
krand261  randi     krandamp, 1, .261
a111110010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand261, 1 ; 14

; from a11111000
krand262  randi     krandamp, 1, .262
a111110001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand262, 1
krand263  randi     krandamp, 1, .263
a111110000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand263, 1 ; 16

a256b     =         a111110111 + a111110110 + a111110101 + a111110100 + a111110011 + a111110010 + a111110001 + a111110000

; from a11110111
krand264  randi     krandamp, 1, .264
a111101111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand264, 1
krand265  randi     krandamp, 1, .265
a111101110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand265, 1 ; 18

; from a11110110
krand266  randi     krandamp, 1, .266
a111101101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand266, 1
krand267  randi     krandamp, 1, .267
a111101100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand267, 1 ; 20

; from a11110101
krand268  randi     krandamp, 1, .268
a111101011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand268, 1
krand269  randi     krandamp, 1, .269
a111101010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand269, 1 ; 22

; from a11110100
krand270  randi     krandamp, 1, .270
a111101001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand270, 1
krand271  randi     krandamp, 1, .271
a111101000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand271, 1 ; 24

a256c     =         a111101111 + a111101110 + a111101101 + a111101100 + a111101011 + a111101010 + a111101001 + a111101000

; from a11110011
krand272  randi     krandamp, 1, .272
a111100111 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand272, 1
krand273  randi     krandamp, 1, .273
a111100110 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand273, 1 ; 26

; from a11110010
krand274  randi     krandamp, 1, .274
a111100101 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand274, 1
krand275  randi     krandamp, 1, .275
a111100100 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand275, 1 ; 28

; from a11110001
krand276  randi     krandamp, 1, .276
a111100011 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand276, 1
krand2760 randi     krandamp, 1, .2760
a111100010 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand2760, 1 ; 30

; from a11110000
krand277  randi     krandamp, 1, .277
a111100001 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand277, 1
krand278  randi     krandamp, 1, .278
a111100000 oscil     kvol256, p5 + kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand278, 1 ; 32

a256d     =         a111100111 + a111100110 + a111100101 + a111100100 + a111100011 + a111100010 + a111100001 + a111100000

; from a11101111
krand279  randi     krandamp, 1, .279
a111011111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand279, 1
krand280  randi     krandamp, 1, .280
a111011110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand280, 1 ; 34

; from a11101110
krand281  randi     krandamp, 1, .281
a111011101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand281, 1
krand282  randi     krandamp, 1, .282
a111011100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand282, 1 ; 36

; from a11101101
krand283  randi     krandamp, 1, .283
a111011011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand283, 1
krand284  randi     krandamp, 1, .284
a111011010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand284, 1 ; 38

; from a11101100
krand285  randi     krandamp, 1, .285
a111011001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand285, 1
krand286  randi     krandamp, 1, .286
a111011000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand286, 1 ; 40

a256e     =         a111011111 + a111011110 + a111011101 + a111011100 + a111011011 + a111011010 + a111011001 + a111011000

; from a11101011
krand287  randi     krandamp, 1, .287
a111010111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand287, 1
krand288  randi     krandamp, 1, .288
a111010110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand288, 1 ; 42

; from a11101010
krand289  randi     krandamp, 1, .289
a111010101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand289, 1
krand290  randi     krandamp, 1, .290
a111010100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand290, 1 ; 44

; from a11101001
krand291  randi     krandamp, 1, .291
a111010011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand291, 1
krand292  randi     krandamp, 1, .292
a111010010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand292, 1 ; 46

; from a11101000
krand293  randi     krandamp, 1, .293
a111010001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand293, 1
krand294  randi     krandamp, 1, .294
a111010000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand294, 1 ; 48

a256f     =         a111010111 + a111010110 + a111010101 + a111010100 + a111010011 + a111010010 + a111010001 + a111010000

; from a11100111
krand295  randi     krandamp, 1, .295
a111001111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand295, 1
krand296  randi     krandamp, 1, .296
a111001110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand296, 1 ; 50

; from a11100110
krand297  randi     krandamp, 1, .297
a111001101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand297, 1
krand298  randi     krandamp, 1, .298
a111001100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand298, 1 ; 52

; from a11100101
krand299  randi     krandamp, 1, .299
a111001011 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand299, 1
krand300  randi     krandamp, 1, .300
a111001010 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand300, 1 ; 54

; from a11100100
krand301  randi     krandamp, 1, .301
a111001001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand301, 1
krand302  randi     krandamp, 1, .302
a111001000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand302, 1 ; 56

a256g     =         a111001111 + a111001110 + a111001101 + a111001100 + a111001011 + a111001010 + a111001001 + a111001000

; from a11100011
krand303  randi     krandamp, 1, .303
a111000111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand303, 1
krand304  randi     krandamp, 1, .305
a111000110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand304, 1 ; 58

; from a11100010
krand305  randi     krandamp, 1, .305
a111000101 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand305, 1
krand306  randi     krandamp, 1, .306
a111000100 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand306, 1 ; 60

; from a11100011
krand307  randi     krandamp, 1, .307
a111000111 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand307, 1
krand308  randi     krandamp, 1, .308
a111000110 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand308, 1 ; 62

; from a11100000
krand309  randi     krandamp, 1, .309
a111000001 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand309, 1
krand310  randi     krandamp, 1, .310
a111000000 oscil     kvol256, p5 + kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand310, 1 ; 64

a256h     =         a111000111 + a111000110 + a111000101 + a111000100 + a111000111 + a111000110 + a111000001 + a111000000

; from a11011111
krand311  randi     krandamp, 1, .311
a110111111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand311, 1
krand312  randi     krandamp, 1, .312
a110111110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand312, 1 ; 66

; from a11011110
krand313  randi     krandamp, 1, .313
a110111101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand313, 1
krand314  randi     krandamp, 1, .314
a110111100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand314, 1 ; 68

; from a11011101
krand315  randi     krandamp, 1, .315
a110111011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand315, 1
krand316  randi     krandamp, 1, .316
a110111010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand316, 1 ; 70

; from a11011100
krand317  randi     krandamp, 1, .317
a110111001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand317, 1
krand318  randi     krandamp, 1, .318
a110111000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand318, 1 ; 72

a256i     =         a110111111 + a110111110 + a110111101 + a110111100 + a110111011 + a110111010 + a110111001 + a110111000

; from a11011011
krand319  randi     krandamp, 1, .319
a110110111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand319, 1
krand320  randi     krandamp, 1, .320
a110110110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand320, 1 ; 74

; from a11011010
krand321  randi     krandamp, 1, .321
a110110101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand321, 1
krand322  randi     krandamp, 1, .322
a110110100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand322, 1 ; 76

; from a11011001
krand323  randi     krandamp, 1, .323
a110110011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand323, 1
krand324  randi     krandamp, 1, .324
a110110010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand324, 1 ; 78

; from a11011000
krand325  randi     krandamp, 1, .325
a110110001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand325, 1
krand326  randi     krandamp, 1, .326
a110110000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand326, 1 ; 80

a256j     =         a110110111 + a110110110 + a110110101 + a110110100 + a110110011 + a110110010 + a110110001 + a110110000

; from a11010111
krand327  randi     krandamp, 1, .327
a110101111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand327, 1
krand328  randi     krandamp, 1, .328
a110101110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand328, 1 ; 82

; from a11010110
krand329  randi     krandamp, 1, .329
a110101101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand329, 1
krand330  randi     krandamp, 1, .330
a110101100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand330, 1 ; 84

a256k     =         a110101111 + a110101110 + a110101101 + a110101100

; from a11010101
krand331  randi     krandamp, 1, .331
a110101011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand331, 1
krand332  randi     krandamp, 1, .332
a110101010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand332, 1 ; 86

; from a11010100
krand333  randi     krandamp, 1, .333
a110101001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand333, 1
krand334  randi     krandamp, 1, .334
a110101000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand334, 1 ; 88

; from a11010011
krand335  randi     krandamp, 1, .335
a110100111 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand335, 1
krand336  randi     krandamp, 1, .336
a110100110 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand336, 1 ; 90

; from a11010010
krand337  randi     krandamp, 1, .337
a110100101 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand337, 1
krand338  randi     krandamp, 1, .338
a110100100 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand338, 1 ; 92

a256l     =         a110101011 + a110101010 + a110101001 + a110101000 + a110100111 + a110100110 + a110100101 + a110100100

; from a11010001
krand339  randi     krandamp, 1, .339
a110100011 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand339, 1
krand341  randi     krandamp, 1, .341
a110100010 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand341, 1 ; 94

; from a11010000
krand342  randi     krandamp, 1, .342
a110100001 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand342, 1
krand343  randi     krandamp, 1, .343
a110100000 oscil     kvol256, p5 + kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand343, 1 ; 96

; from a11001111
krand344  randi     krandamp, 1, .344
a110011111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand344, 1
krand345  randi     krandamp, 1, .345
a110011110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand345, 1 ; 98

; from a11001110
krand346  randi     krandamp, 1, .346
a110011101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand346, 1
krand347  randi     krandamp, 1, .347
a110011100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand347, 1 ; 100

a256m     =         a110100010 + a110100010 + a110100001 + a110100000 + a110011111 + a110011110 + a110011101 + a110011100

; from a11001101
krand348  randi     krandamp, 1, .348
a110011011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand348, 1
krand349  randi     krandamp, 1, .349
a110011010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand349, 1 ; 102

; from a11001100
krand350  randi     krandamp, 1, .350
a110011001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand350, 1
krand351  randi     krandamp, 1, .351
a110011000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand351, 1 ; 104

; from a11001011
krand352  randi     krandamp, 1, .352
a110010111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand352, 1
krand353  randi     krandamp, 1, .353
a110010110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand353, 1 ; 106

; from a11001010
krand354  randi     krandamp, 1, .354
a110010101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand354, 1
krand355  randi     krandamp, 1, .355
a110010100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand355, 1 ; 108

a256n     =         a110011011 + a110011010 + a110011001 + a110011000 + a110010111 + a110010110 + a110010101 + a110010100

; from a11001001
krand356  randi     krandamp, 1, .356
a110010011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand356, 1
krand357  randi     krandamp, 1, .357
a110010010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand357, 1 ; 110

; from a11001000
krand358  randi     krandamp, 1, .358
a110010001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand358, 1
krand359  randi     krandamp, 1, .359
a110010000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand359, 1 ; 112

; from a11000111
krand360  randi     krandamp, 1, .360
a110001111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand360, 1
krand361  randi     krandamp, 1, .361
a110001110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand361, 1 ; 114

; from a11000110
krand362  randi     krandamp, 1, .362
a110001101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand362, 1
krand3633 randi     krandamp, 1, .3633
a110001100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand3633, 1 ; 116

a256o     =         a110010011 + a110010010 + a110010001 + a110010000 + a110001111 + a110001110 + a110001101 + a110001100

; from a11000101
krand363  randi     krandamp, 1, .363
a110001011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand363, 1
krand364  randi     krandamp, 1, .364
a110001010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand364, 1 ; 118

; from a11000100
krand365  randi     krandamp, 1, .365
a110001001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand365, 1
krand366  randi     krandamp, 1, .366
a110001000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand366, 1 ; 120

; from a11000011
krand367  randi     krandamp, 1, .367
a110000111 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand367, 1
krand368  randi     krandamp, 1, .368
a110000110 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand368, 1 ; 122

; from a11000010
krand369  randi     krandamp, 1, .369
a110000101 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand369, 1
krand370  randi     krandamp, 1, .370
a110000100 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand370, 1 ; 124

a256p     =         a110001011 + a110001010 + a110001001 + a110001000 + a110000111 + a110000110 + a110000101 + a110000100

; from a11000001
krand371  randi     krandamp, 1, .371
a110000011 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand371, 1
krand372  randi     krandamp, 1, .372
a110000010 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand372, 1 ; 126

; from a11000000
krand373  randi     krandamp, 1, .373
a110000001 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand373, 1
krand374  randi     krandamp, 1, .374
a110000000 oscil     kvol256, p5 + kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand374, 1 ; 128

; from a10111111
krand375  randi     krandamp, 1, .375
a101111111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand375, 1
krand376  randi     krandamp, 1, .376
a101111110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand376, 1 ; 130

; from a10111110
krand377  randi     krandamp, 1, .377
a101111101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand377, 1
krand378  randi     krandamp, 1, .378
a101111100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand378, 1 ; 132

a256q     =         a110000011 + a110000010 + a110000001 + a110000000 + a101111111 + a101111110 + a101111101 + a101111100

; from a10111101
krand379  randi     krandamp, 1, .379
a101111011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand379, 1
krand380  randi     krandamp, 1, .380
a101111010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand380, 1 ; 134

; from a10111100
krand381  randi     krandamp, 1, .381
a101111001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand381, 1
krand382  randi     krandamp, 1, .382
a101111000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand382, 1 ; 136

; from a10111011
krand383  randi     krandamp, 1, .383
a101110111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand383, 1
krand384  randi     krandamp, 1, .384
a101110110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand384, 1 ; 138

; from a10111010
krand385  randi     krandamp, 1, .385
a101110101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand385, 1
krand386  randi     krandamp, 1, .386
a101110100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand386, 1 ; 140

a256r     =         a101111011 + a101111010 + a101111001 + a101111000 + a101110111 + a101110110 + a101110101 + a101110100

; from a10111001
krand387  randi     krandamp, 1, .387
a101110011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand387, 1
krand388  randi     krandamp, 1, .388
a101110010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand388, 1 ; 142

; from a10111000
krand389  randi     krandamp, 1, .389
a101110001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand389, 1
krand390  randi     krandamp, 1, .390
a101110000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand390, 1 ; 144

; from a10110111
krand391  randi     krandamp, 1, .391
a101101111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand391, 1
krand392  randi     krandamp, 1, .392
a101101110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand392, 1 ; 146

; from a10110110
krand393  randi     krandamp, 1, .393
a101101101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand393, 1
krand394  randi     krandamp, 1, .394
a101101100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand394, 1 ; 148

a256s     =         a101110011 + a101110010 + a101110001 + a101110000 + a101101111 + a101101110 + a101101101 + a101101100

; from a10110101
krand395  randi     krandamp, 1, .395
a101101011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand395, 1
krand396  randi     krandamp, 1, .396
a101101010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand396, 1 ; 150

; from a10110100
krand397  randi     krandamp, 1, .397
a101101001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand397, 1
krand398  randi     krandamp, 1, .398
a101101000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand398, 1 ; 152

; from a10110011
krand399  randi     krandamp, 1, .399
a101100111 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand399, 1
krand400  randi     krandamp, 1, .400
a101100110 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand400, 1 ; 154

; from a10110010
krand401  randi     krandamp, 1, .401
a101100101 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand401, 1
krand402  randi     krandamp, 1, .402
a101100100 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand402, 1 ; 156

a256t     =         a101101011 + a101101010 + a101101001 + a101101000 + a101100111 + a101100110 + a101100101 + a101100100

; from a10110001
krand403  randi     krandamp, 1, .403
a101100011 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand403, 1
krand404  randi     krandamp, 1, .404
a101100010 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand404, 1 ; 158

; from a10110000
krand405  randi     krandamp, 1, .405
a101100001 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand405, 1
krand406  randi     krandamp, 1, .406
a101100000 oscil     kvol256, p5 - kfreq2 + kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand406, 1 ; 160

; from a10101111
krand407  randi     krandamp, 1, .407
a101011111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand407, 1
krand408  randi     krandamp, 1, .408
a101011110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand408, 1 ; 162

; from a10101110
krand409  randi     krandamp, 1, .409
a101011101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand409, 1
krand410  randi     krandamp, 1, .410
a101011100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand410, 1 ; 164

a256u     =         a101100011 + a101100010 + a101100001 + a101100000 + a101011111 + a101011110 + a101011101 + a101011100

; from a10101101
krand411  randi     krandamp, 1, .411
a101011011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand411, 1
krand412  randi     krandamp, 1, .412
a101011010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand412, 1 ; 166

; from a10101100
krand413  randi     krandamp, 1, .413
a101011001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand413, 1
krand414  randi     krandamp, 1, .414
a101011000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand414, 1 ; 168

; from a10101011
krand415  randi     krandamp, 1, .415
a101010111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand415, 1
krand416  randi     krandamp, 1, .416
a101010110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand416, 1 ; 170

; from a10101010
krand417  randi     krandamp, 1, .417
a101010101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand417, 1
krand418  randi     krandamp, 1, .418
a101010100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand418, 1 ; 172

a256v     =         a101011001 + a101011000 + a101011001 + a101011000 + a101010111 + a101010110 + a101010101 + a101010100

; from a10101001
krand419  randi     krandamp, 1, .419
a101010011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand419, 1
krand420  randi     krandamp, 1, .420
a101010010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand420, 1 ; 174

; from a10101000
krand421  randi     krandamp, 1, .421
a101010001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand421, 1
krand423  randi     krandamp, 1, .423
a101010000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand423, 1 ; 176

; from a10100111
krand424  randi     krandamp, 1, .424
a101001111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand424, 1
krand425  randi     krandamp, 1, .425
a101001110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand425, 1 ; 178

; from a10100110
krand426  randi     krandamp, 1, .426
a101001101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand426, 1
krand427  randi     krandamp, 1, .427
a101001100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand427, 1 ; 180

a256w     =         a101010011 + a101010010 + a101010001 + a101010000 + a101001111 + a101001110 + a101001101 + a101001100

; from a10100101
krand428  randi     krandamp, 1, .428
a101001011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand428, 1
krand429  randi     krandamp, 1, .429
a101001010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand429, 1 ; 182

; from a10100100
krand430  randi     krandamp, 1, .430
a101001001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand430, 1
krand431  randi     krandamp, 1, .431
a101001000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand431, 1 ; 184

; from a10100011
krand432  randi     krandamp, 1, .432
a101000111 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand432, 1
krand433  randi     krandamp, 1, .433
a101000110 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand433, 1 ; 186

; from a10100010
krand434  randi     krandamp, 1, .434
a101000101 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand434, 1
krand435  randi     krandamp, 1, .435
a101000100 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand435, 1 ; 188

a256x     =         a101001011 + a101001010 + a101001001 + a101001000 + a101000111 + a101000110 + a101000101 + a101000100

; from a10100001
krand436  randi     krandamp, 1, .436
a101000011 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand436, 1
krand437  randi     krandamp, 1, .437
a101000010 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand437, 1 ; 190

; from a10100000
krand438  randi     krandamp, 1, .438
a101000001 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand438, 1
krand439  randi     krandamp, 1, .439
a101000000 oscil     kvol256, p5 - kfreq2 + kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand439, 1 ; 192

; from a10011111
krand440  randi     krandamp, 1, .440
a100111111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand440, 1
krand441  randi     krandamp, 1, .441
a100111110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand441, 1 ; 194

; from a10011110
krand442  randi     krandamp, 1, .442
a100111101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand442, 1
krand443  randi     krandamp, 1, .443
a100111100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand443, 1 ; 196

a256y     =         a101000011 + a101000010 + a101000001 + a101000000 + a100111111 + a100111110 + a100111101 + a100111100

; from a10011101
krand444  randi     krandamp, 1, .444
a100111011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand444, 1
krand4444 randi     krandamp, 1, .4444
a100111010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand4444, 1 ; 198

; from a10011100
krand445  randi     krandamp, 1, .445
a100111001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand445, 1
krand446  randi     krandamp, 1, .446
a100111000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand446, 1 ; 200

; from a10011011
krand447  randi     krandamp, 1, .447
a100110111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand447, 1
krand448  randi     krandamp, 1, .448
a100110110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand448, 1 ; 202

; from a10011010
krand449  randi     krandamp, 1, .449
a100110101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand449, 1
krand450  randi     krandamp, 1, .450
a100110100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand450, 1 ; 204

a256z     =         a100111011 + a100111010 + a100111001 + a100111000 + a100110111 + a100110110 + a100110101 + a100110100

; from a10011001
krand451  randi     krandamp, 1, .451
a100110011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand451, 1
krand452  randi     krandamp, 1, .452
a100110010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand452, 1 ; 206

; from a10011000
krand453  randi     krandamp, 1, .453
a100110001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand453, 1
krand454  randi     krandamp, 1, .454
a100110000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand454, 1 ; 208

; from a10010111
krand455  randi     krandamp, 1, .455
a100101111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand455, 1
krand456  randi     krandamp, 1, .456
a100101110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand456, 1 ; 210

; from a10010110
krand457  randi     krandamp, 1, .457
a100101101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand457, 1
krand458  randi     krandamp, 1, .458
a100101100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand458, 1 ; 212

a256a2    =         a100110011 + a100110010 + a100110001 + a100110000 + a100101111 + a100101110 + a100101101 + a100101100

; from a10010101
krand459  randi     krandamp, 1, .459
a100101011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand459, 1
krand460  randi     krandamp, 1, .460
a100101010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand460, 1 ; 214

; from a10010100
krand461  randi     krandamp, 1, .461
a100101001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand461, 1
krand462  randi     krandamp, 1, .462
a100101000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand462, 1 ; 216

; from a10010011
krand463  randi     krandamp, 1, .463
a100100111 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand463, 1
krand464  randi     krandamp, 1, .464
a100100110 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand464, 1 ; 218

; from a10010010
krand465  randi     krandamp, 1, .465
a100100101 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand465, 1
krand466  randi     krandamp, 1, .466
a100100100 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand466, 1 ; 220

a256b2    =         a100101011 + a100101010 + a100101001 + a100101000 + a100100111 + a100100110 + a100100101 + a100100100

; from a10010001
krand467  randi     krandamp, 1, .467
a100100011 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand467, 1
krand468  randi     krandamp, 1, .468
a100100010 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand468, 1 ; 222

; from a10010000
krand469  randi     krandamp, 1, .469
a100100001 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand469, 1
krand470  randi     krandamp, 1, .470
a100100000 oscil     kvol256, p5 - kfreq2 - kfreq4 + kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand470, 1 ; 224

; from a10001111
krand471  randi     krandamp, 1, .471
a100011111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand471, 1
krand472  randi     krandamp, 1, .472
a100011110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand472, 1 ; 226

; from a10001110
krand473  randi     krandamp, 1, .473
a100011101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand473, 1
krand474  randi     krandamp, 1, .474
a100011100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand474, 1 ; 228

a256c2    =         a100100011 + a100100010 + a100100001 + a100100000 + a100011111 + a100011110 + a100011101 + a100011100

; from a10001101
krand475  randi     krandamp, 1, .475
a100011011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand475, 1
krand476  randi     krandamp, 1, .476
a100011010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand476, 1 ; 230

; from a10001100
krand477  randi     krandamp, 1, .477
a100011001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand477, 1
krand478  randi     krandamp, 1, .478
a100011000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand478, 1 ; 232

; from a10001011
krand479  randi     krandamp, 1, .479
a100010111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand479, 1
krand480  randi     krandamp, 1, .480
a100010110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand480, 1 ; 234

; from a10001010
krand481  randi     krandamp, 1, .481
a100010101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand481, 1
krand482  randi     krandamp, 1, .482
a100010100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand482, 1 ; 236

a256d2    =         a100011011 + a100011010 + a100011001 + a100011000 + a100010111 + a100010110 + a100010101 + a100010100

; from a10001001
krand483  randi     krandamp, 1, .483
a100010011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand483, 1
krand484  randi     krandamp, 1, .484
a100010010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand484, 1 ; 238

; from a10001000
krand485  randi     krandamp, 1, .485
a100010001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand485, 1
krand486  randi     krandamp, 1, .486
a100010000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 + kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand486, 1 ; 240

; from a10000111
krand487  randi     krandamp, 1, .487
a100001111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand487, 1
krand488  randi     krandamp, 1, .488
a100001110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand488, 1 ; 242

; from a10000110
krand489  randi     krandamp, 1, .489
a100001101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand489, 1
krand490  randi     krandamp, 1, .490
a100001100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand490, 1 ; 244

a256e2    =         a100010011 + a100010010 + a100010001 + a100010000 + a100001111 + a100001110 + a100001101 + a100001100

; from a10000101
krand491  randi     krandamp, 1, .491
a100001011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand491, 1
krand492  randi     krandamp, 1, .492
a100001010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand492, 1 ; 246

; from a10000100
krand493  randi     krandamp, 1, .493
a100001001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand493, 1
krand494  randi     krandamp, 1, .494
a100001000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 + kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand494, 1 ; 248

; from a10000011
krand495  randi     krandamp, 1, .495
a100000111 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 + kfreq256 + krand495, 1
krand496  randi     krandamp, 1, .496
a100000110 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 + kfreq128 - kfreq256 + krand496, 1 ; 250

; from a10000010
krand497  randi     krandamp, 1, .497
a100000101 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 + kfreq256 + krand497, 1
krand498  randi     krandamp, 1, .498
a100000100 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 + kfreq64 - kfreq128 - kfreq256 + krand498, 1 ; 252

a256f2    =         a100001011 + a100001010 + a100001001 + a100001000 + a100000111 + a100000110 + a100000101 + a100000100

; from a10000001
krand499  randi     krandamp, 1, .499
a100000011 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 + kfreq256 + krand499, 1
krand500  randi     krandamp, 1, .500
a100000010 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 + kfreq128 - kfreq256 + krand500, 1 ; 254

; from a10000000
krand501  randi     krandamp, 1, .501
a100000001 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 + kfreq256 + krand501, 1
krand502  randi     krandamp, 1, .502
a100000000 oscil     kvol256, p5 - kfreq2 - kfreq4 - kfreq8 - kfreq16 - kfreq32 - kfreq64 - kfreq128 - kfreq256 + krand502, 1 ; 256

a256g2    =         a100000011 + a100000010 + a100000001 + a100000000

a3        =         a1 + a11 + a10
kvol3     linseg    p89, p3*p90, p91, p3*p92, p93, p3*p94, p93

a7        =         a111 + a110 + a101 + a100
kvol7     linseg    p95, p3*p96, p97, p3*p98, p99, p3*p100, p99

a8        =         a1111 + a1110 + a1101 + a1100 + a1011 + a1010 + a1001 + a1000
kvol8     linseg    p101, p3*p102, p103, p3*p104, p105, p3*p106, p105

a16a      =         a11111 + a11110 + a11101 + a11100 + a11011 + a11010 + a11001 + a11000
a16b      =         a10111 + a10110 + a10101 + a10100 + a10011 + a10010 + a10001 + a10000
kvol16    linseg    p107, p3*p108, p109, p3*p110, p111, p3*p112, p111

a32       =         a32a + a32b + a32c + a32d
kvol32    linseg    p113, p3*p114, p115, p3*p116, p117, p3*p118, p117

a64       =         a64a + a64b + a64c + a64d + a64e + a64f + a64g  + a64h
kvol64    linseg    p119, p3*p120, p121, p3*p122, p123, p3*p124, p123

a128F     =         a128a + a128b + a128c + a128d + a128e + a128f + a128g + a128h
a128S     =         a128i + a128j + a128k + a128l + a128m + a128n + a128o + a128p
a128      =         a128S + a128F
kvol128   linseg    p125, p3*p126, p127, p3*p128, p129, p3*p130, p129

a256      =         a256a + a256b + a256c + a256d + a256e + a256f + a256g + a256h + a256i
a256ss    =         a256j + a256k + a256l + a256m + a256n + a256o + a256p +a256q + a256r + a256s + a256t + a256u + a256v
a256sss   =         a256w + a256x + a256y + a256z + a256a2 + a256b2 + a256c2 + a256d2 + a256g2

a256fff   =         a256 + a256ss + a256sss
kvol256   linseg    p131, p3*p132, p133, p3*p134, p135, p3*p136, p135

af        =         a3*kvol3 + a7*kvol7 + a8*kvol8 + a16a*kvol16 + a16b*kvol16 + a32*kvol32 + a64*kvol64 + a128*kvol128 + a256fff*kvol256

; OVERALL VOLUME

koverall  linseg    0, p137, 1, .1, 1                           ; <----------p137 is not relative time, not p3*whatever fraction, but seconds

          outs ((af*koverall *p138*.5)/6425)*0.06, ((af*koverall*p139*.5)/6425)*0.06

; garvb   =      garvb + af*koverall*.2
          endin

          instr     4

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
; Vibrato

inote     =         p9
kvibdepth linseg    0, 1, 1, p3 - 1, 0
kvib      oscil     .006*inote, 5, 1
; kvibdepth
; rand's vibrato

krand1    randi     .006* inote, 14, p4*.001
krand2    randi     .006 * inote, 1.6, p4*.002
krand3    randi     .006*inote, 125
kvibrand  =         krand1 + krand2 + krand3

kvibrato  =         kvib + kvibrand
; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

; BAND  FORMANT MODULATOR

kband     linseg    p21, .01, p21, p3*p22, p23, p3*p24, p25, p3*p26, p25

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

kris      =         p32*.5
kdec      =         p32*.5

; ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
kvar1     randi     p9*.01, p15, .01
ar1       fof       ampdb(p4), p9 +kvibrato, p16, 0, kband*p27, kris, p32, kdec, 500, 1, 2, p3, 0
kvar2     randi     p10*.01, p15, .02
ar2       fof       ampdb(p5), p10 +kvibrato, p17, 0, kband*p28, kris, p32, kdec, 500, 1, 2, p3, 0
kvar3     randi     p11*.01, p15, .03
ar3       fof       ampdb(p6), p11 +kvibrato, p18, 0, kband*p29, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p12*.01, p15, .04
ar4       fof       ampdb(p7), p12 +kvibrato, p19, 0, kband*p30, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p13*.01, p15, .05
ar5       fof       ampdb(p8), p13 +kvibrato, p20, 0, kband*p31, kris, p32, kdec, 500, 1, 2, p3, 0

arf       =         ar1 + ar2 + ar3 + ar4 + ar5
kvolf     linseg    0, p3*p34, 1, p3-(2*p3*p34), 1, p3*p34, 0
; PANNING
apanright =         p33
apanleft  =         1 - p33
; GENERAL VOLUME

          outs ((arf*kvolf*apanleft)/6425)*0.06, ((arf*kvolf*apanright)/6425)*0.06

; reverb modulator
klinseg   linseg    1, p3*.5, 1, p3*.5, .01
ga1       =         ga1 + arf*kvolf*apanleft*.1                 ; *klinseg
ga2       =         ga2 + arf*kvolf*apanright*.1                ; *klinseg
          endin

          instr     5

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
; Vibrato

inote     =         p9
kvibdepth linseg    0, 1, 1, p3 - 1, 0
kvib      oscil     .006*inote, 5, 1
; kvibdepth
; rand's vibrato

krand1    randi     .006 * inote, 14, p4*.001
krand2    randi     .006 * inote, 1.6, p4*.002
krand3    randi     .006*inote, 125
kvibrand  =         krand1 + krand2 + krand3

kvibrato  =         kvib + kvibrand
; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

; BAND  FORMANT MODULATOR

kband     linseg    p21, .01, p21, p3*p22, p23, p3*p24, p25, p3*p26, p25

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

kris      =         p32*.5
kdec      =         p32*.5

; ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
kvar1     randi     p9*.01, p15, .01
ar1       fof       ampdb(p4), p9 +kvibrato, p16, 0, kband*p27, kris, p32, kdec, 500, 1, 2, p3, 0
kvar2     randi     p10*.01, p15, .02
ar2       fof       ampdb(p5), p10 +kvibrato, p17, 0, kband*p28, kris, p32, kdec, 500, 1, 2, p3, 0
kvar3     randi     p11*.01, p15, .03
ar3       fof       ampdb(p6), p11 +kvibrato, p18, 0, kband*p29, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p12*.01, p15, .04
ar4       fof       ampdb(p7), p12 +kvibrato, p19, 0, kband*p30, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p13*.01, p15, .05
ar5       fof       ampdb(p8), p13 +kvibrato, p20, 0, kband*p31, kris, p32, kdec, 500, 1, 2, p3, 0

arf       =         ar1 + ar2 + ar3 + ar4 + ar5
kvolf     linseg    0, p3*.1, 1, p3*.5, 1, p3*.4, 0
          outs ((arf*kvolf)/6425)*0.06, ((arf*kvolf)/6425)*0.06

; ga1  = ga1

          endin

          instr     6

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
; Vibrato

inote     =         p9
kvibdepth linseg    0, 1, 1, p3 - 1, 0
kvib      oscil     .006*inote, 5, 1
; kvibdepth
; rand's vibrato

krand1    randi     .006 *inote, 14, p4*.001
krand2    randi     .006 * inote, 1.6, p4*.002
krand3    randi     .006*inote, 125
kvibrand  =         krand1 + krand2 + krand3

kvibrato  =         kvib + kvibrand
kvibratomod linseg    1, p3*.4, 1, p3*.2, 1, p3*.4, 0

kvibf     =         kvibrato                                    ; *kvibratomod ;amplitude vibrato modulator
; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

; BAND  FORMANT MODULATOR

kband     linseg    p21, .01, p21, p3*p22, p23, p3*p24, p25, p3*p26, p25

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

kris      =         p32*.5
kdec      =         p32*.5

; XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
; Volume modulator
kmod      expseg    1, p3*.1, 1, p3*.5, 0.01, p3*.2, 0.01
kmodmain  expseg    1, p3*.1, 1, p3*.6, .15, p3*.3, .05
; ar fof amp  ,freq   ,form   ,koct   ,kband  ,kris        ,kdur    ,kdec    ,50   ,1    ,2   , p3
kvar1     randi     p9*.01, p15, .01
ar1       fof       ampdb(p4)*kmod, p9 +kvibf, p16, 0, kband*p27, kris, p32, kdec, 500, 1, 2, p3, 0
kvar2     randi     p10*.01, p15, .02
ar2       fof       ampdb(p5)*kmodmain, p10 +kvibf, p17, 0, kband*p28, kris, p32, kdec, 500, 1, 2, p3, 0
kvar3     randi     p11*.01, p15, .03
ar3       fof       ampdb(p6)*kmod, p11 +kvibf, p18, 0, kband*p29, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p12*.01, p15, .04
ar4       fof       ampdb(p7)*kmod, p12 +kvibf, p19, 0, kband*p30, kris, p32, kdec, 500, 1, 2, p3, 0
kvar4     randi     p13*.01, p15, .05
ar5       fof       ampdb(p8)*kmod, p13 +kvibf, p20, 0, kband*p31, kris, p32, kdec, 500, 1, 2, p3, 0

arf       =         ar1 + ar2 + ar3 + ar4 + ar5
kvolf     linseg    0, p3*.1, 1, p3*.8, 1, p3*.1, 0
          outs ((arf*kvolf)/6425)*0.06, ((arf*kvolf)/6425)*0.06

; ga1  = ga1

          endin

          instr     10                                          ; NO USAR EXPSEG EN CANTIDAD DE ARMONICOS!!!!!!!!!!!!!!!!!
amp       expseg    10, p3*.3, p10, p3*.1, p11, p3*.2, p12, p3*.2, p13, p3*.19, p14, p3*.01, 1 ; amplitude envelope

kfundenv  =         p4                                          ; fund env
kfundrand randi     p16, p16, p16*.01
kquanthar =         p5                                          ; quantity of harmonics
kposition =         p6
kbright   =         1                                           ; linseg p7,p3/2,p8,p3/2,p9
a1        gbuzz     amp, kfundenv + kfundrand, kquanthar, kposition, kbright, 3

afilter   butterlp  a1, p6*50
afilter2  butterlp  afilter, p6*50
afilter3  butterlp  afilter2, p6*50

afilter4  butterhp  afilter3, 25
afilter5  butterhp  afilter4, 25
afilter6  butterhp  afilter5, 25
; overal volume
; klinseg
kfvol     linseg    1, 50, 1, 10, 0
          outs ((afilter6*kfvol)/6425)*0.06, ((afilter6*kfvol)/6425)*0.06

          endin

          instr     99

asig      nreverb   garvb + ga1, 2, 1
asig      dcblock   asig

afilter   butterlp  asig, 2100
afilter1  butterlp  asig, 4200
afilter2  butterlp  afilter1, 4200
afilter3  butterlp  afilter2, 4200
afilter4  butterlp  afilter3, 4200
afilter5  butterlp  afilter4, 4200
afilter6  butterlp  afilter5, 4200
afilter7  butterlp  afilter6, 4200
afilter8  butterlp  afilter7, 4200
afilter9  butterlp  afilter8, 4200
afilter10 butterlp  afilter9, 4200
afilter11 butterlp  afilter10, 4200
afilter12 butterlp  afilter11, 4200
afilter13 butterlp  afilter12, 4200
afilter14 butterlp  afilter13, 4200
afilter15 butterlp  afilter14, 4200
afilter16 butterlp  afilter15, 4200
afilter17 butterlp  afilter16, 4200
garvb     =         0
; volume
klinseg   linseg    0, 20, 1, 1, 1
          outs ((afilter17*klinseg)/6425)*0.06, ((afilter17*klinseg)/6425)*0.06
          endin

          instr     100

asig      nreverb   garvb2 + ga2, 2, 1
asig      dcblock   asig

afilter   butterlp  asig, 2100
afilter1  butterlp  asig, 2100
afilter2  butterlp  afilter1, 4200
afilter3  butterlp  afilter2, 4200
afilter4  butterlp  afilter3, 4200
afilter5  butterlp  afilter4, 4200
afilter6  butterlp  afilter5, 4200
afilter7  butterlp  afilter6, 4200
afilter8  butterlp  afilter7, 4200
afilter9  butterlp  afilter8, 4200
afilter10 butterlp  afilter9, 4200
afilter11 butterlp  afilter10, 4200
afilter12 butterlp  afilter11, 4200
afilter13 butterlp  afilter12, 4200
afilter14 butterlp  afilter13, 4200
afilter15 butterlp  afilter14, 4200
afilter16 butterlp  afilter15, 4200
afilter17 butterlp  afilter16, 4200
klinseg   linseg    0, 20, 1, 1, 1

          outs ((afilter17*klinseg)/6425)*0.06, ((afilter17*klinseg)/6425)*0.06
garvb2    =         0
          endin

          instr     45
          endin
</CsInstruments>
<CsScore>
f 1 0. 4096. 10. 1.
f 2 0. 8192. 7. 0. 8192. 1.
f 3 0. 8192. 9. 1. 1. 90

; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
; rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
;      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256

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

; instr 4 ;bass
; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35
; |volume |freq | | |formant freq |band formant modulator |width band formant |g.size |pann. |vol.attack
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

; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26
; :soprano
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

; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26
; voice to fractal  1.4 sec overlap with bass,15 sec overlap with soprano
i 6 225 40 50. 53. 28. 40. 20. 355. 355. 355. 355. 355. 1. 5. 500. 710. 1714. 2300. 2930. 1 .4 1 .3
    1 .2 80. 90. 120. 130. 140. 0.02

; come back to fractal
; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139
; rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
;      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256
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

; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
; rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
;      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256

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

; Bridge to the end
; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29 p30 p31 p32 p33 p34 p35 p36 p37 p38 p39 p40 p41 p42 p43 p44 p45 p46 p47 p48 p49 p50 p51 p52 p53 p54 p55 p56 p57 p58 p59 p60 p61 p62 p63 p64 p65 p66 p67 p68 p69 p70 p71 p72 p73 p74 p75 p76 p77 p78 p79 p80 p81 p82 p83 p84 p85 p86 p87 p88 p89 p90 p91 p92 p93 p94 p95 p96 p97 p98 p99 p100 p101 p102 p103 p104 p105 p106 p107 p108 p109 p110 p111 p112 p113 p114 p115 p116 p117 p118 p119 p120 p121 p122 p123 p124 p125 p126 p127 p128 p129 p130 p131 p132 p133 p134 p135 p136 p137 p138 p139 p140 p141
; rand-t freq |branch's freq distance from main line |volume's envelope (time and weight)>>>>>>>|frequencies|rand envelope|band's volume envelop
;      2 4 8 16 32 64 128 256 |main line   |2 branches     |4 branches     |8 branches     |16 branches     |32 branches     |64 branches     |128 branches     |256 branches     |2   4  8  16  32  64  128  256  |              |kvol3      |kvol7      |kvol8      |kvol16      |kvol32      |kvol64      |kvol128     |kvol256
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
