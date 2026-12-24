<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-binaural-modes.csd: Modes in the Dark
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          seed      100

          instr     30

kjito     jitter    4, 3, 6
kjit      =         kjito+4
kjit2     jitter    10, 5, 6
; kjit2 = kjitu +10
kjiti     jitter    2, 1, 5
kjit3     =         kjiti +2
kjitx     jitter    3, 0.5, 1
kjit4     jitter    10, 2, 3
kjit5     jitter    10, 5, 6
ktrig     metro     kjit

; p4    p5    p6      p7    p8    p9     p10    p11    p12   p13   p14  p15    p16
          schedkwhen ktrig, 3+kjitx, 10, 1, 0, 15, 1000, 1800, 1000, 720, 70, 440, 882, 500, 500, kjit2, kjiti, kjit4, kjit5

          endin

          instr     1  ; 2 modes excitator

; idur    init  p3
ifreq11   init      p4
ifreq12   init      p5
; iQ11    init p6
; iQ12    init p7
iamp      init      ampdb(p8)
ifreq21   init      p9
ifreq22   init      p10
iQ21      init      p11
iQ22      init      p12

          if p14 >= 1 then
          goto BOWED
          elseif p14 < 1 then
          goto STRIKED
          endif

STRIKED:
kamp      linseg    0, .02, 1, .002, 0
klfc      linseg    0, 6, 2000, .002, 0

irand     random    1, 4
ashock    rand      kamp*irand
; ashock butterlp ashocki, klfc
; to simulate the shock between the excitator and the resonator
; ashock  mpulse  2,0

          goto CONTINUE

BOWED:
; ashock  mpulse  2,0
kamp      linseg    0, .02, 1, 3, 1, .002, 0
klfc      linseg    0, 8, 2000, .002, 0

irand     random    1, 4
ashocki   rand      kamp*irand
ashock    butterlp  ashocki, klfc

          goto CONTINUE

CONTINUE:
; ashock1, ashock2 ins
; ashock limit ashock1, 1000, 3000

; Genrate impulse

aexc1     mode      ashock, ifreq11, 10000
aexc1     =         aexc1*iamp
aexc2     mode      ashock, ifreq12, 10000
aexc2     =         aexc2*iamp
aexc3     mode      ashock, 142.5, 1000
aexc3     =         (aexc3*iamp)*0.2

aexc      =         (aexc1+aexc2+aexc3)/3

; "Contact" condition : when aexc reaches 0, the excitator looses
; contact with the resonator, and stops "pushing it"
aexc      limit     aexc, 0, 3*iamp

; 2modes resonator

kjit      jitter    0.3, 2, 3
klfoA     oscil     0.01, 0.3+kjit
klfoB     oscil     0.2, 1.5+kjit

ares1     mode      aexc, 142.5, 100
ares2     mode      aexc, 327.6, 100
ares3     mode      aexc, 820.9, 100
ares4     mode      aexc, 1307, 100
ares5     mode      aexc, 1890, 100
ares6     mode      aexc, 2518, 100
ares7     mode      aexc, 3198, 100
ares8     mode      aexc, 4408, 100
ares9     mode      aexc, 5413, 100
ares10    mode      aexc, 6126, 100
ares11    mode      aexc, 7443, 100
ares12    mode      aexc, 12615, 100

aresA     =         ((ares1)/20)*(1+klfoA)
aresB     =         ((ares2+ares3+ares4)*2)*(0.5+klfoB)
aresC     =         ((ares5*0.6+ares6*0.6+ares7*0.3+ares8*0.3)/4)*(0.5+klfoB)
aresD     =         ((ares9*0.2+ares10*0.2+ares11*0.2+ares12*0.2)/4)*(0.5+klfoB)
ares      =         aresA + aresB + aresC + aresD

; display aexc+ares,p3

kbalenv   linseg    1, 4, 1, 1, 0
abal      oscil     3000, 440

asigu     =         (ares)*0.0005

asig      clip      asigu, 1, 10000

; outs  asig*20,asig*20

gasrc     =         asig*20
; outs ashock1*0.1, ashock1*0.1

; simple path for source
kx        =         p13
ky        =         p15
kz        =         p16

; early reflections, room default 1
aearlyl, aearlyr, irt60low, irt60high, imfp hrtfearly asig*30, kx, ky, kz, 5, 1, 1, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 1

; later reverb, uses outputs from above
arevl, arevr, idel hrtfreverb asig*30, irt60low, irt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 44100, imfp

; delayed and scaled
alatel    delay     arevl * .1, idel
alater    delay     arevr * .1, idel

          outs      (aearlyl + alatel)/1092, (aearlyr + alater)/1092

          endin
</CsInstruments>
<CsScore>
; Play Instrument 1: a simple arpeggio

; I1 1 10 1000  1800  1000  720  70   440   882  500  500 2 1
; I1 2 10 1000  1800  1000  720  70   440   882  500  500 5 2
; I1 3 10 1000  1800  1000  720  70   440   882  500  500 10 1
; I1 4 10000 1000  1800  1000  720  70   440   882  500  500 15 2
; I1 9 10 1000  1800  1000  720  70   440   882  500  500 2 2
; I1 10 10 1000  1800  1000  720  70   440   882  500  500 5 2
; I1 11 10 1000  1800  1000  720  70   440   882  500  500 10 2
; I1 12 10000 1000  1800  1000  720  70   440   882  500  500 15 2

; I1 9 10000 1000  1800  1000  720  70   440   882  500  500
i 30 0 30
</CsScore>
</CsoundSynthesizer>
