<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-recursive-eq.csd: A Graphic Equalizer that Calls Itself
; Victor Lazzarini. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Eq, a, aiipp
as1, ifreq, itab, ibnd, icnt xin
inxtf     =         ifreq*2^(1/3)
          if (icnt >= ibnd) goto bank
          if (inxtf > sr/2) goto bank
as1       Eq        as1, inxtf, itab, ibnd, icnt+1
bank:
kgain     table     ibnd-icnt, itab
ibw       =         ifreq/1.5
as1       eqfil     as1, ifreq, ibw, kgain
          xout      as1
          endop

          instr     1
ilowest   =         100
imaxbands =         24
itab      ftgen     0, 0, 32, -7, 1, 10, 0.5, 10, 1, 4, 1
a1        diskin2   "mu_Perotin.wav", 1
a2        Eq        a1, ilowest, itab, imaxbands
          outall    a2*2.8
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
