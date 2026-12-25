<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-recursive-diskin.csd: A Crowd from One Voice
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    RecursiveDiskin, a, ikiiiip

ifile, kpitch, iskiptime, iwrap, iformat, inum, icnt xin

          if (icnt > inum) goto skip1

; ar1 [,ar2] [, ar3] [, ar4] diskin ifilcod, kpitch [, iskiptim]
; [,iwraparound] [, iformat]

ar1       diskin    ifile, kpitch, iskiptime, iwrap, iformat
ar1       =         ar1 * .2  ; scale amplitude for recrusive calls

a1        RecursiveDiskin ifile, kpitch + .3, iskiptime + .2, iwrap, iformat, inum, icnt + 1

skip1:

          xout      ar1 + a1

          endop

          instr     1
idur      =         p3
iamp      =         p4
ipitchstart =         p5
ipitchend =         p6
ifile     =         p7
iskiptime =         p8
iwrap     =         p9
iformat   =         p10
inum      =         p11
icnt      =         p12

; ar1 [,ar2] [, ar3] [, ar4] diskin ifilcod, kpitch [, iskiptim] [,iwraparound] [, iformat]

kpitch    line      ipitchstart, idur, ipitchend

asig      RecursiveDiskin ifile, kpitch, iskiptime, iwrap, iformat, inum, icnt

          outall    (asig*iamp)*11

          endin
</CsInstruments>
<CsScore>
i 1 0 6 .3 .5 .5 "sp_hamlet.aif" 0 1 4 10 .01
e
</CsScore>
</CsoundSynthesizer>
