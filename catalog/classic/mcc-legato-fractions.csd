<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-legato-fractions.csd: Legato with Fractional Instruments
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; pitch envelope instrument
; each fractional voice reads from its own kchan "frq.10" etc.
          instr     1
S_frq_chan =         sprintf("frq.%d", (frac(p1) * 100))
          ihold
kfrq      =         chnget:k(S_frq_chan)
asig      =         vco2(.1, kfrq * 1.00, 2, 0.5)
asig      +=        vco2(.1, kfrq * 1.002, 2, 0.51)
asig      +=        vco2(.1, kfrq * 0.997, 2, 0.49)
          outs      asig*.8, asig*.8
          endin

; pitch envelope instrument
; starts fresh if detached, ramps from last val if tied
          instr     2
S_frq_chan =         sprintf("frq.%d", (frac(p1) * 100))
          ihold
ifrq_dest =         cpsmidinn(p4)
iglide_time init      0.5

          if (tival:i() == 0) then
kfrq      init      cpsmidinn(p4)
ifrq_start init      cpsmidinn(p4)
          else
ifrq_start =         i(kfrq)
          endif

kfrq      linseg    ifrq_start, iglide_time, ifrq_dest, p3 - iglide_time, ifrq_dest
          chnset    kfrq, S_frq_chan

          if timeinsts:k() >= p3 then
          turnoff
          endif
          endin
</CsInstruments>
<CsScore>
i 1.1 0 -1 110
i 1.2 0 -1 110
i 1.3 0 -1 110

i 2.1 0 2.2 48
i 2.2 0 2.2 52
i 2.3 0 2.2 55

i 2.1 2 1.0 55
i 2.2 2 1.0 59
i 2.3 2 1.0 62

i 2.1 4 1.0 48
i 2.2 4 1.0 52
i 2.3 4 1.0 55
</CsScore>
</CsoundSynthesizer>
