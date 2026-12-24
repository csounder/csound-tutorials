<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bass-vox.csd: A Bass Voice That Changes Vowels
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    bassvox, a, kkk

imorf     ftgentmp  0, 0, 16, 10, 1                             ; must be 16 elements long because vowels are in tables of length 16

ifenv     ftgentmp  0, 0, 4096, 19, .5, .5, 270, .5

ivib      ftgentmp  0, 0, 4096, 10, 1

ibassa    ftgentmp  0, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 0, -7, -9, -9, -20, 60, 70, 110, 120, 130 ; bass a

ibasse    ftgentmp  0, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 0, -12, -9, -12, -18, 40, 80, 100, 120, 120 ; bass e

ibassi    ftgentmp  0, 0, 16, -2, 250, 1750, 2600, 3050, 3340, 0, -30, -16, -22, -28, 60, 90, 100, 120, 120 ; bass i

ibasso    ftgentmp  0, 0, 16, -2, 400, 750, 2400, 2600, 2900, 0, -11, -21, -20, -40, 40, 80, 100, 120, 120 ; bass o

ibassu    ftgentmp  0, 0, 16, -2, 350, 600, 2400, 2675, 2950, 0, -20, -32, -28, -36, 40, 80, 100, 120, 120 ; bass u

index     ftgentmp  0, 0, 16, -2, ibassa, ibasse, ibassi, ibassa, ibasso, ibassu, ibasse, ibasso, ibassi, ibassu, \
                      ibassa, ibasso, ibassa, ibassa, ibassa, ibassa, ibassa

kfund, kmorf, koct xin

          ftmorf    kmorf, index, imorf

kfx       =         0

kform1    table     kfx, imorf

kform2    table     kfx+1, imorf

kform3    table     kfx+2, imorf

kform4    table     kfx+3, imorf

kform5    table     kfx+4, imorf

kamp1     table     kfx+5, imorf

kamp2     table     kfx+6, imorf

kamp3     table     kfx+7, imorf

kamp4     table     kfx+8, imorf

kamp5     table     kfx+9, imorf

kbw1      table     kfx+10, imorf

kbw2      table     kfx+11, imorf

kbw3      table     kfx+12, imorf

kbw4      table     kfx+13, imorf

kbw5      table     kfx+14, imorf

iolaps    =         200

a1        fof       ampdbfs(kamp1), kfund, kform1, koct, kbw1, .003, .02, .007, iolaps, ivib, ifenv, p3

a2        fof       ampdbfs(kamp2), kfund, kform2, koct, kbw2, .003, .02, .007, iolaps, ivib, ifenv, p3

a3        fof       ampdbfs(kamp3), kfund, kform3, koct, kbw3, .003, .02, .007, iolaps, ivib, ifenv, p3

a4        fof       ampdbfs(kamp4), kfund, kform4, koct, kbw4, .003, .02, .007, iolaps, ivib, ifenv, p3

a5        fof       ampdbfs(kamp5), kfund, kform5, koct, kbw5, .003, .02, .007, iolaps, ivib, ifenv, p3

asig      =         a1+a2+a3+a4+a5

          xout      asig

          endop

          instr     1                                           ; untitled
kfund     linseg    p4, 2*p3/3, p5, p3/3, p5
kmorf     linseg    p6, p3/3, p7, 2*p3/3, p7
koct      line      p8, p3, p9
asig      bassvox   kfund, kmorf, koct
          outs      asig*.38, asig*.38
          endin
</CsInstruments>
<CsScore>
i 1 0.0 2.0 100 150 9 10 0 0
i 1 2.5 2.0 200 188 9 8  1 0
i 1 5.0 2.0 400 400 3 4  0 3
e
</CsScore>
</CsoundSynthesizer>
