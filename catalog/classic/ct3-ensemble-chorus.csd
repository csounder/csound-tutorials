<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-ensemble-chorus.csd: Stereo Ensemble Chorus
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; .orc

          opcode    ensembleChorus, aa, akkkkiip
; kdpth 0 - kdelay, kmin/max = cps
ain, kdelay, kdpth, kmin, kmax, inumvoice, iwave, icount xin
incr      =         1/(inumvoice)

          if (icount == inumvoice) goto out
ainl, ainr ensembleChorus ain, kdelay, kdpth, kmin, kmax, inumvoice, iwave, icount + 1

out:

max:
imax      =         i(kmax)
          if (kmax != imax) then
          reinit    max
          endif

iratemax  unirand   imax
          rireturn
alfo      oscil     kdpth, iratemax + kmin, iwave
adel      vdelay3   ain/(inumvoice * .5), (kdelay + alfo) * 1000, 1000
al        =         ainl + adel * incr * icount
ar        =         ainr + adel * (1 - incr * icount)
          xout      al, ar
          endop

          instr     1
ain       buzz      20000, 120, 100, 1
al, ar    ensembleChorus ain, .01, .005, .75, 1, 12, 10
          outs      al/14895, ar/14895
          endin
</CsInstruments>
<CsScore>
; .sco
f 1 0 65536 10 1
f 10 0 65536 10 1 0 0 0 0 0 0 0 0 .05

i 1 0 10
</CsScore>
</CsoundSynthesizer>
