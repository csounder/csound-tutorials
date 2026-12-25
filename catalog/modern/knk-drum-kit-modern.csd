<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-drum-kit-modern.csd: Drum Kit for Live Coding
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ifrq      =         263
gicym1    ftgen     0, 0, 8, -2, 1.0000, 1.4471, 1.6170, 1.9265, 2.5028, 2.6637
gicym2    ftgen     0, 0, 32768, -27, 0, 0dbfs, 1, 0, 16383, 0, 16384, -0dbfs, 16385, 0 // , -32768, 0, 0, 32767, 0
// x    y   x y  x    y  x      y     x    y
ifrq      =         340
itrns[]   init      6
itrndx    =         0
          until (itrndx >= lenarray(itrns)) do
itr       =         int(0.5 + (ftlen(gicym2) * 2) / (sr / (ifrq * table(itrndx, gicym1))))
itrns[itrndx] =         itr
itrndx    +=        1
          od
gicym3    ftgen     0, 0, 65536, -31, gicym2, itrns[0], 1, 0, itrns[1], 1, 0, itrns[2], 1, 0, itrns[3], 1, 0, itrns[4], 1, 0, itrns[5], 1, 0
gicym4    ftgen     0, 0, 4096, 16, 1, 4096, -2, 0.0001

          opcode    rescale, i, iiiii
ival, ioldmin, ioldmax, inewmin, inewmax xin

ioldrange =         ioldmax - ioldmin
inewrange =         inewmax - inewmin
ioldsize  =         ival - ioldmin

          xout      (inewrange / ioldrange) * ioldsize + inewmin
          endop

          opcode    declickr, a, ajjoj
itie      tival
ain, irisetime, idectime, itype, iinvert xin
irisetm   =         (irisetime == -1 ? 0.003 : irisetime)
idectm    =         (idectime == -1 ? 0.08 : idectime)
          if (iinvert != -1) then
aenv1     transegr  itie, 0.003, 0, 1, irisetm, -itype, iinvert, 0, 0, iinvert, idectm, itype, 1
aenv2     linseg    1, abs(p3)+idectm-0.004, 1, 0.004, (p3 < 0 ? 1 : 0) // transegr 1,0,0,1,0.08,0,0
aenv      =         aenv2 * aenv1
          else
aenv      transegr  itie, irisetm, itype, 1, 0, 0, 1, idectm, itype, 0
          endif
          xout      ain * aenv
          endop

giSnrcombs ftgen     0, 0, 16, -2, 0.003, 0.003 * (7/4), 0.003 * (4/5) * 2, 0.003 * (11/16)*3, 1, 0.3, 0.2, 0.1 // 

giSnralps ftgen     0, 0, 16, -2, 0.0023, 0.005, 0.008, 0.0095, 0.011, 0.013, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0

// just a wrapper around declickr with predefined shapes
// fadeout: ishape >= 1,  fadein: ishape <= -1, fadein+out: 1 > ishape > 0, fadeout+in: -1 < ishape < 0
// ishape == 0 == default: just declick the signal.
// iinvdec and iinvrise only mean something when using a u-shape envelope (-1 < ishape < 0)
// iinvdec specifies decaytime in seconds. iinvrise is a multiple of p3 for the attack time (ususally between 0 and 1)
// uses p3 and release segments, so be careful with other r units.
          opcode    envr, a, aooo
ain, ishape, iinvdec, iinvrise xin
          if (ishape == 0) then
irise, idec, itype, iinvert =         -1, -1, 0, -1             // --
          elseif (ishape >= 1) then                             // ->
irise, idec, itype, iinvert =         -1, abs(p3)+(ishape - 1), -(ishape - 1), -1
          elseif (ishape <= -1) then                            // <-
irise, idec, itype, iinvert =         abs(p3), 0.004, abs(ishape) - 1, -1
          elseif (ishape > 0) then                              // <>
irise, idec, itype, iinvert =         abs(p3)*ishape, abs(p3)*ishape, ishape*7, -1
          elseif (ishape < 0) then                              // ><
irise, idec, itype, iinvert =         abs(p3 * (iinvrise == 0 ? 0.5 : iinvrise)), \
                      (iinvdec == 0 ? abs(p3)*0.5 : iinvdec), (1 - abs(ishape)) * 7, abs(ishape) // 
          else
          endif

ares      declickr  ain, irise, idec, itype, iinvert
          xout      ares
          endop

// ; Slightly modified toms from Hans Mickelson, 1999
          opcode    tomfm, a, iijjj
iamp, ifqc, ihit0, ifco0, irez0 xin
ihit      =         ihit0
ifco      =         ifco0
irez      =         irez0

ihit      =         ((ihit == -1) ? 0.18 : ihit)
ihit      =         ihit + 0.01
ifco      =         ((ifco == -1) ? 371 : 3000*tanh(tanh(ifco)))
irez      =         ((irez == -1) ? 0.5 : irez)
irez      =         rescale(irez, 0, 1, 5, 70)

ihamp     =         120 * tanh(iamp)

afqc1     expseg    1.9, ihit*0.5*abs(p3), 1.11, 0.2, 1         // Pitch bend
afqc      =         afqc1*afqc1                                 // Pitch bend squared
aamp1     expseg    0.00001, 0.001, 1, abs(p3) - 0.08, 0.04, 0.08-0.001, 0.000001
aamp2     expseg    0.00001, 0.001, 1, abs(p3) * ihit, 0.01     // Noise envelope
arnd1     noise     ihamp, 0.5                                  // Genrate noise
arnd      rezzy     arnd1, ifco, irez, 1                        // High pass mode
asig1     oscili    1, afqc*ifqc*(1+arnd*aamp2)                 // 
asig2     oscili    1, afqc*ifqc*(1.11+arnd*aamp2)              // ,-1,-0.05;
asig      ntrpol    asig1, asig2, linseg:k(0.5, 0.7, 0.9)
aout      =         asig*iamp*aamp1                             // *adclck ; Apply amp envelope and declick
aout      buthp     aout, 25

          xout      aout
          endop

// ;;;;;ekick UDO - 2021-01-04 TK
          opcode    ekick, a, kkVjjj
kamp, kpit, kdist, iheight0, iholdlen0, ideclen0 xin
iheight   =         iheight0
iholdlen  =         iholdlen0
ideclen   =         ideclen0
iheight   =         (iheight == -1 ? 3 : iheight)
iholdlen  =         (iholdlen == -1 ? 0.08 : iholdlen)
ideclen   =         (ideclen == -1 ? 0.15 : ideclen)
agliss    transeg   iheight, 0.05, -1.5, 1
aswp      oscili    kamp, kpit * agliss
aenv      transeg   0, 0.005, 1, 1, iholdlen, 0, 1, ideclen, -1, 0
aswp      *=        aenv
afiltgliss transeg   iheight*2, ideclen, -1.5, 1, 0.08, 1, 0
anoise    noise     kamp*0.8, 0.6
anoise    *=        transeg:a(1, 0.005, 1, 0)
anoise    +=        mpulse(kamp, 0, 0.002)
aswp      +=        anoise
afilt     lpf18     aswp, kpit*afiltgliss, aenv * 0.85, kdist
aresult   =         afilt + anoise
aresult   =         limit(aresult, -0dbfs*0.99, 0dbfs*0.99)
          xout      aresult
          endop

// based on a bass drum by Istvan Varga (kept the obfuscating variable names ;).
// Sounds good around 15hz
          opcode    bdrum, a, ii
          setksmps  1
iamp0, ipit xin
iamp      =         iamp0
iAM2s     =         1.0
ibtime    =         p3 * 3
iamp      =         (185 * iamp) / pow((ipit ^ 2), 0.4)
iAM1s     =         iamp * 8
k_        port      1, ibtime/20, 5.3333
k__       port      1, ibtime/256, 0.5
kcps      =         ipit*k_*k__

a_        rnd31     1, 0
a_        butterbp  a_, kcps, 0.0+kcps*0.25
a0        =         a_

k_        expseg    1, ibtime/1024, 0.5
k__       expseg    1, ibtime/4, 0.5
k_        =         (1-k_)*(1-iAM1s)+iAM1s
k__       =         (1-k__)*(1-iAM2s)+iAM2s
a0        =         a0*k_*k__
a1        =         a0
k_        port      0, ibtime/4, 4
a0        butterlp  a0, kcps*k_

a_        butterhp  a1, kcps*1
a_        butterlp  a_, kcps*8
k_        expseg    1, 0.005, 0.5
a0        =         a0+1.5*a_*k_
a0        =         a0*iamp
a0        clip      a0, 0, 0dbfs

          xout      a0
          endop

          opcode    clap, a, ijjjj
// ;example schedule 103, onbeat(0,4), tempodur(1)
iamp, ifrq0, ibw0, iatt0, idec0 xin
ifrq      =         ifrq0
ibw       =         ibw0
iatt      =         iatt0
idec      =         idec0

iatt      =         (iatt == -1 ? 0.0001 : iatt)
idec      =         (idec == -1 ? 0.096 : idec)

ifrq      =         (ifrq == -1 ? 770 : ifrq)
ibw       =         (ibw == -1 ? 1555 : ibw)

asig      trirand   iamp * 10.0
asig1     butbp     asig, ifrq, ibw
asig1     butbp     asig1, ifrq, ibw
asig2     butbp     asig, ifrq*2.5, ibw * 0.8
asig2     butbp     asig2, ifrq*2.5, ibw * 0.8
ares      ntrpol    asig1, asig2, 0.6
kenv      transeg   0.0, iatt, 3, 1.0, idec, -4.5, 0.0, 0.1, 1, 0.0
ares      =         ares * kenv
          xout      ares
          endop

// ;;;Snare UDO - 2020-11-25 TK
// kamp = amplitude,  ;imode - 0 = hit, 1 = drumroll. default is 0 - hit.
// kfrq = not a precise pitch, but controlls the 'tuning' of the snare. Defaults to 145. Other values can be fun.
// kq = ;0 - 1 'tightness' of the skin. Defaults are either 0.68 for hit mode, or 0.01 for drumroll
// krevdec and krevres  = ;technically reverb time and diffusion amount,  ;but in this opcode sounds more like resonance time and colour of the drum
          opcode    snare, a, koJJJO
// defaults kamp, 0, 145, 145/35, 0.68/0.02, 0.68
kamp, imode, kfrq0, kq0, krevdec0, krevres0 xin
          setksmps  1
kfrq      =         kfrq0
kq        =         kq0
krevdec   =         krevdec0
krevres   =         krevres0
kfrq      =         (kfrq == -1 ? 145 : kfrq)
kq        =         (kq == -1 ? (imode == 0 ? 145 : 35) : kq)
krevdec   =         (krevdec == -1 ? (imode == 0 ? 0.68 : 0.02) : krevdec)
krevres   =         (krevres == 0 ? 0.68 : krevres)
afdbk     init      0
ashock    unirand   kamp

          if imode == 0 then
ashock    *=        expseg:a(1, p3*0.15, 0.03, p3*0.35, 0.01)   // hit mode
          endif

ares1     mode      ashock + afdbk, kfrq, kq
ares2     mode      ashock + afdbk, kfrq * (9/4), kq

ares3     =         ares1 * ares2 * ashock
ares3     buthp     ares3, 25
ares3     balance2  ares3, ashock
adistort  distort1  ares3, 8, 1, 0.2, 0.1

adistort  *=        0.38
afdbk     buthp     adistort, 16

arevout   nreverb   adistort, krevdec, krevres, 0, 4, giSnrcombs, 6, giSnralps

aout      =         adistort + arevout*0.24 + ashock
aout      dcblock2  aout

// some additional amplitude adjustments for using hits or rolls.
          if (imode == 0) then                                  // hit
aout      *=        expseg:a(1, p3 * 0.3, 0.07, p3 * 0.7, 0.001)
aout      *=        0.4
aout      =         taninv(taninv(aout))
aout      *=        kamp
          elseif (imode == 1) then                              // roll
aout      *=        0.02
aout      clip      aout, 0, 0.99, 2
          endif
aout      =         limit(aout, -0dbfs*0.99, 0dbfs*0.99)
          xout      aout
          endop

          opcode    cymbal, aaa, kPPp
kamp, kpitfac, kdens, iatt xin

          if kdens < 0 then
kdens1    =         abs(kdens)
kdens2    =         kdens1
          else
kdens1    =         linlin:k(kdens, 0.05, 200)
kdens2    =         linlin:k(kdens, 0.05, 500)
          endif

a1        grain3    (sr / 65536) * kpitfac, 0.5, 0, 0.5, 0.2, kdens1, 100, gicym3, gicym4, 0, 0, 0, 18
a2l       grain3    sr / 65536 * kpitfac, 0.5, 0, 0.5, 0.04, kdens2, 100, gicym3, gicym4, 0, 0, 0, 18
a2r       grain3    sr / 65536 * kpitfac, 0.5, 0, 0.5, 0.04, kdens2, 100, gicym3, gicym4, 0, 0, 0, 18

a1        pareq     a1, 500, 0, 1.5, 1
a2l       pareq     a2l, 500, 0, 1.5, 1
a2r       pareq     a2r, 500, 0, 1.5, 1
a1        butterbp  a1, 11000, 7000
a1        butterlp  a1, limit:i(sr/3, 100, sr/2)
a2l       butterlp  a2l, limit:i(sr/2, 100, sr/2)
a2r       butterlp  a2r, limit:i(sr/2, 100, sr/2)
a1        *=        2.5

// ;attack
attk      distort1  a1, 1.3, 1, 0.7, 0.2
attk      limit     attk, -0dbfs + 0.05, 0dbfs - 0.05
a1        ntrpol    a1, attk, linseg:k(1 * iatt, 0.006, 0)

          xout      a2l * kamp * 100, a1 * kamp * 100, a2r * kamp * 100
          endop

          opcode    cymmn, a, kPPpp
kamp, kpitfac, kdens, ishape, iatt xin
aL, aC, aR cymbal    kamp, kpitfac, kdens, iatt
aL        envr      aL, ishape                                  // [,ishape, iinvdec, iinvrise]
aC        *=        transeg(1, 0.15, -2, 0.3, p3-0.5, 1, 0)
aL        *=        abs(1 - iatt * 0.5)
aC        +=        aL
          xout      aC
          endop

// hihat from by René Nyffenegger
          opcode    hihat, a, i
iamp      xin
kcutfreq  expon     10000, 0.1, 3500
aamp      expseg    0.003, 0.005, iamp, 0.1, 0.02
arand     noise     aamp, 0.3
alp1      butterlp  arand, kcutfreq
alp2      butterlp  alp1, kcutfreq
ahp1      butterhp  alp2, 3500
asigpre   butterhp  ahp1, 3500
asig      linen     (asigpre+arand/2), 0, abs(p3), .05
          xout      asig
          endop

          instr     1                                           // the drums: p4 = 1 kick, 2 bass drum, 3 snare, 4 clap, 5 hi-hat, 6 tom, 7 cymbal, 8 snare roll
iamp      =         p5
ipan      =         p6
asig      init      0
          if p4 == 1 then
asig      ekick     iamp, 52, .3
          elseif p4 == 2 then
asig      bdrum     iamp, 15
          elseif p4 == 3 then
asig      snare     iamp
          elseif p4 == 4 then
asig      clap      iamp
          elseif p4 == 5 then
asig      hihat     iamp
          elseif p4 == 6 then
asig      tomfm     iamp, p7
          elseif p4 == 7 then
asig      cymmn     iamp*.03, 1, 1, -.2
          elseif p4 == 8 then
asig      snare     iamp, 1
asig      *=        linseg:a(0, .05, .5, p3-.1, 1, .05, 0)
          endif
aL, aR    pan2      asig, ipan
          outs      aL*.61, aR*.61
          endin
</CsInstruments>
<CsScore>
// kind, level, pan, pitch of   the  tom
i 1     0.000  0.4  1     0.80 0.5
i 1     0.920  0.4  1     0.80 0.5
i 1     1.150  0.4  1     0.56 0.5
i 1     0.460  0.3  3     0.70 0.5
i 1     1.380  0.3  3     0.70 0.5
i 1     0.000  0.12 5     0.50 0.7
i 1     0.230  0.12 5     0.35 0.7
i 1     0.345  0.12 5     0.35 0.7
i 1     0.460  0.12 5     0.50 0.7
i 1     0.690  0.12 5     0.35 0.7
i 1     0.805  0.12 5     0.35 0.7
i 1     0.920  0.12 5     0.50 0.7
i 1     1.150  0.12 5     0.35 0.7
i 1     1.265  0.12 5     0.35 0.7
i 1     1.380  0.12 5     0.50 0.7
i 1     1.610  0.12 5     0.35 0.7
i 1     1.725  0.12 5     0.35 0.7
i 1     0.000  2.5  7     .6   .6
i 1     1.840  0.4  1     0.80 0.5
i 1     2.760  0.4  1     0.80 0.5
i 1     2.990  0.4  1     0.56 0.5
i 1     2.300  0.3  3     0.70 0.5
i 1     3.220  0.3  3     0.70 0.5
i 1     1.840  0.12 5     0.50 0.7
i 1     2.070  0.12 5     0.35 0.7
i 1     2.185  0.12 5     0.35 0.7
i 1     2.300  0.12 5     0.50 0.7
i 1     2.530  0.12 5     0.35 0.7
i 1     2.645  0.12 5     0.35 0.7
i 1     2.760  0.12 5     0.50 0.7
i 1     2.990  0.12 5     0.35 0.7
i 1     3.105  0.12 5     0.35 0.7
i 1     3.220  0.12 5     0.50 0.7
i 1     3.450  0.12 5     0.35 0.7
i 1     3.565  0.12 5     0.35 0.7
i 1     2.300  0.3  4     0.40 0.35
i 1     3.565  0.3  4     0.28 0.35
i 1     3.680  0.4  1     0.80 0.5
i 1     4.600  0.4  1     0.80 0.5
i 1     4.830  0.4  1     0.56 0.5
i 1     4.140  0.3  3     0.70 0.5
i 1     5.060  0.3  3     0.70 0.5
i 1     3.680  0.12 5     0.50 0.7
i 1     3.910  0.12 5     0.35 0.7
i 1     4.025  0.12 5     0.35 0.7
i 1     4.140  0.12 5     0.50 0.7
i 1     4.370  0.12 5     0.35 0.7
i 1     4.485  0.12 5     0.35 0.7
i 1     4.600  0.12 5     0.50 0.7
i 1     4.830  0.12 5     0.35 0.7
i 1     4.945  0.12 5     0.35 0.7
i 1     5.060  0.12 5     0.50 0.7
i 1     5.290  0.12 5     0.35 0.7
i 1     5.405  0.12 5     0.35 0.7
i 1     5.520  0.4  1     0.80 0.5
i 1     6.440  0.4  1     0.80 0.5
i 1     6.670  0.4  1     0.56 0.5
i 1     5.980  0.3  3     0.70 0.5
i 1     6.900  0.3  3     0.70 0.5
i 1     5.520  0.12 5     0.50 0.7
i 1     5.750  0.12 5     0.35 0.7
i 1     5.865  0.12 5     0.35 0.7
i 1     5.980  0.12 5     0.50 0.7
i 1     6.210  0.12 5     0.35 0.7
i 1     6.325  0.12 5     0.35 0.7
i 1     6.440  0.12 5     0.50 0.7
i 1     6.670  0.12 5     0.35 0.7
i 1     6.785  0.12 5     0.35 0.7
i 1     6.900  0.12 5     0.50 0.7
i 1     7.130  0.12 5     0.35 0.7
i 1     7.245  0.12 5     0.35 0.7
i 1     5.980  0.3  4     0.40 0.35
i 1     7.245  0.3  4     0.28 0.35
i 1     6.440  .5   6     .6   0.30 180
i 1     6.670  .5   6     .6   0.43 150
i 1     6.900  .5   6     .6   0.56 120
i 1     7.130  .5   6     .6   0.69 90
i 1     7.360  0.4  1     0.80 0.5
i 1     8.280  0.4  1     0.80 0.5
i 1     8.510  0.4  1     0.56 0.5
i 1     7.820  0.3  3     0.70 0.5
i 1     8.740  0.3  3     0.70 0.5
i 1     7.360  0.12 5     0.50 0.7
i 1     7.590  0.12 5     0.35 0.7
i 1     7.705  0.12 5     0.35 0.7
i 1     7.820  0.12 5     0.50 0.7
i 1     8.050  0.12 5     0.35 0.7
i 1     8.165  0.12 5     0.35 0.7
i 1     8.280  0.12 5     0.50 0.7
i 1     8.510  0.12 5     0.35 0.7
i 1     8.625  0.12 5     0.35 0.7
i 1     8.740  0.12 5     0.50 0.7
i 1     8.970  0.12 5     0.35 0.7
i 1     9.085  0.12 5     0.35 0.7
i 1     7.360  0.5  2     0.80 0.5
i 1     7.360  2.5  7     .6   .6
i 1     9.200  0.4  1     0.80 0.5
i 1     10.120 0.4  1     0.80 0.5
i 1     10.350 0.4  1     0.56 0.5
i 1     9.660  0.3  3     0.70 0.5
i 1     10.580 0.3  3     0.70 0.5
i 1     9.200  0.12 5     0.50 0.7
i 1     9.430  0.12 5     0.35 0.7
i 1     9.545  0.12 5     0.35 0.7
i 1     9.660  0.12 5     0.50 0.7
i 1     9.890  0.12 5     0.35 0.7
i 1     10.005 0.12 5     0.35 0.7
i 1     10.120 0.12 5     0.50 0.7
i 1     10.350 0.12 5     0.35 0.7
i 1     10.465 0.12 5     0.35 0.7
i 1     10.580 0.12 5     0.50 0.7
i 1     10.810 0.12 5     0.35 0.7
i 1     10.925 0.12 5     0.35 0.7
i 1     9.660  0.3  4     0.40 0.35
i 1     10.925 0.3  4     0.28 0.35
i 1     9.200  0.5  2     0.80 0.5
i 1     11.040 0.4  1     0.80 0.5
i 1     11.960 0.4  1     0.80 0.5
i 1     12.190 0.4  1     0.56 0.5
i 1     11.500 0.3  3     0.70 0.5
i 1     12.420 0.3  3     0.70 0.5
i 1     11.040 0.12 5     0.50 0.7
i 1     11.270 0.12 5     0.35 0.7
i 1     11.385 0.12 5     0.35 0.7
i 1     11.500 0.12 5     0.50 0.7
i 1     11.730 0.12 5     0.35 0.7
i 1     11.845 0.12 5     0.35 0.7
i 1     11.960 0.12 5     0.50 0.7
i 1     12.190 0.12 5     0.35 0.7
i 1     12.305 0.12 5     0.35 0.7
i 1     12.420 0.12 5     0.50 0.7
i 1     12.650 0.12 5     0.35 0.7
i 1     12.765 0.12 5     0.35 0.7
i 1     11.040 0.5  2     0.80 0.5
i 1     12.880 0.4  1     0.80 0.5
i 1     13.800 0.4  1     0.80 0.5
i 1     14.030 0.4  1     0.56 0.5
i 1     13.340 0.3  3     0.70 0.5
i 1     14.260 0.3  3     0.70 0.5
i 1     12.880 0.12 5     0.50 0.7
i 1     13.110 0.12 5     0.35 0.7
i 1     13.225 0.12 5     0.35 0.7
i 1     13.340 0.12 5     0.50 0.7
i 1     13.570 0.12 5     0.35 0.7
i 1     13.685 0.12 5     0.35 0.7
i 1     13.800 0.12 5     0.50 0.7
i 1     14.030 0.12 5     0.35 0.7
i 1     14.145 0.12 5     0.35 0.7
i 1     14.260 0.12 5     0.50 0.7
i 1     14.490 0.12 5     0.35 0.7
i 1     14.605 0.12 5     0.35 0.7
i 1     13.340 0.3  4     0.40 0.35
i 1     14.605 0.3  4     0.28 0.35
i 1     12.880 0.5  2     0.80 0.5
i 1     13.800 .5   6     .6   0.30 180
i 1     14.030 .5   6     .6   0.43 150
i 1     14.260 .5   6     .6   0.56 120
i 1     14.490 .5   6     .6   0.69 90
i 1     14.72  1.8  8     .5   .5
i 1     16.56  .6   1     .9   .5
i 1     16.56  3    7     .7   .5

e
</CsScore>
</CsoundSynthesizer>
