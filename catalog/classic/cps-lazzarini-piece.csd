<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-lazzarini-piece.csd: Piece
; Victor Lazzarini. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 180
          endin

          instr     1
iamp      =         p4
iatt      =         p5
idec      =         p6
ifr1      =         p7
ifr2      =         p8
ibw1      =         p9
ibw2      =         p10
ipan      =         p11
isus      =         p3-(iatt+idec)
anoise    randi     iamp, expon(ibw1, p3, ibw2)
asine     oscili    anoise, expon(ifr1, p3, ifr2)
aenv      expseg    0.001, iatt, 1, isus, 1, idec, 0.001
aleft, aright pan2      asine*aenv, ipan
          outs      aleft, aright
ga1       +=        aleft*0.2
ga2       +=        aright*0.2
          endin

          instr     100
a1, a2    reverbsc  ga1, ga2, 0.7, 5000
          outs      a1, a2
ga1       =         0
ga2       =         0
          endin

          schedule(100,0,190)

          instr     2
ik        =         0
incr      =         p5
istart    =         p6
iend      =         p7
          while ik < p4 do
idur      =         p4*3 - ik/2
          schedule  1, ik, idur, 0.05, 0.1*idur, 0.5*idur, 0.01+abs(istart+ik*100), 0.01+abs(iend-ik*50), abs(30*ik+1), 500, 1-ik/10
ik        +=        incr
          od
          endin

          schedule(2, 1, 0, 30, 1, 1000, 750)
          schedule(2, 10, 0, 10, 0.2, 10000, 500)
          schedule(2, 20, 0, 20, 0.5, 300, 8000)

          instr     3
ik        =         0
inc       =         0
istep     =         p4
isinc     =         p5
iamp      =         p7
idur      =         p3
ifr       =         p8
ibw       =         p9
          while ik < p6 do
          schedule  1, inc, idur, iamp, 0.005, 0.09, ibw, ibw, ifr, ifr, 0.5
ik        +=        1
inc       +=        istep
istep     +=        isinc
          od
          turnoff
          endin

          schedule(3, 30, 0.15, 0.1, 0.01, 150, .75, 80, 50)
          schedule(3, 45, 0.09, 0.1, 0.005, 130, .9, 95, 80)
          schedule(3, 60, 0.21, 0.1, 0.001, 180, .5,  40, 35)

          instr     4
ik        =         0
inc       =         0
istep     =         p4
isincr    =         p5
ifr1      =         p7
ifr2      =         p8
idir      =         p9
idur      =         p3
iamp      =         p10
          while ik < p6 do
          schedule  1, inc, idur, iamp, 0.005, 1.9-0.01*ik, 4000, 3000, 3000, 2500, (idir == 1 ? 1-ik/55 : ik/550)
ik        +=        1
inc       +=        istep
istep     +=        isincr
          od
          turnoff
          endin

          schedule(4, 80, 2, 0.5, -0.01, 70, 4000, 3000, 0 , 0.05)
          schedule(4, 80, 1.5, 0.9, -0.001, 80, 2000, 8000, 1, 0.05)
          schedule(4, 70, 4, 0.2, 0.01, 75, 700, 10000, 1, 0.06)
          schedule(4, 70, 3, 0.7, -0.001, 60, 5000, 1000, 0, 0.04)

          instr     5
ic        =         0
          while ic < p4 do
ik        =         0
iofft     =         ic*5
          while ik < p5 do
          schedule  1, ik+iofft, 20 - ik/2, 0.02+0.01*ic, 0.1 - 0.011*ic, 1.2, 50+ik*10+ic*100, 750+ik*100+ic*400, 30*ik+1, 1500+200*ic, 1-ik/10
ik        +=        1
          od
ic        +=        1
          od
          endin

          schedule(5, 90, 0, 10, 10)

          instr     6
iamp      =         p4
ik        =         0
incr      =         p6
istart    =         p7
iend      =         p8
inter     =         p9
ist       =         0
idur      =         p3
          while ik < p5 do
          schedule  1, ist, idur, iamp, 0.1, 0.5, istart*(ik+1)*inter, istart*(ik+1)*inter, 0.1, 10, 1-ik/10
ik        +=        1
ist       +=        incr
          od
          turnoff
          endin

          schedule(6, 0, 35, 0.01, 60, 0.1, 100, 150, 1.25)
          schedule(6, 3, 28, 0.02, 30, 0.15, 300, 450, 1.2)
          schedule(6, 6, 23, 0.05, 20, 0.23, 1050, 810, 1.15)

          schedule(6, 135, 40, 0.01, 60, 0.1, 10000, 15000, 1/2.3)
          schedule(6, 138, 37, 0.02, 30, 0.15, 3000, 4500, 1/1.9)
          schedule(6, 147, 27, 0.05, 20, 0.23, 1050, 810, 1/1.55)

          event_i   "e", 0, 190
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
