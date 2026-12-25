<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-recursive-vocoder.csd: Vocoder with a Pitch Tracker
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    VocBand, a, aakk
as, an, kf, kbw xin
          xout      (balance(butterbp( butterbp(as, kf, kbw), kf, kbw), butterbp( butterbp(an, kf, kbw), kf, kbw)))
          endop
          opcode    Vocoder, a, aakkkpp
as, an, kmin, kmax, kq, ibnd, icnt xin
          if kmax < kmin then
ktmp      =         kmin
kmin      =         kmax
kmax      =         ktmp
          endif
          if kmin == 0 then
kmin      =         1
          endif
          if (icnt >= ibnd) goto bank
abnd      Vocoder   as, an, kmin, kmax, kq, ibnd, icnt+1
bank:
kfreq     =         kmin*(kmax/kmin)^((icnt-1)/(ibnd-1))
kbw       =         kfreq/kq
ao        VocBand   as, an, kfreq, kbw
amix      =         ao + abnd
          xout      amix
          endop

          instr     1
S1        =         "fox.wav"
imin      init      100
imax      init      8000
asig      diskin2   S1, 1, 0, 1
ap, aloc  plltrack  asig, 0.1
krms      port      rms(asig), 0.01
anoi      vco2      krms, limit(k(ap), 60, 500)
aout      Vocoder   anoi, asig, imin, imax, 25, 32
          outall    aout*1.5
          endin
</CsInstruments>
<CsScore>
i 1 0 8.3
e
</CsScore>
</CsoundSynthesizer>
