<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-piano-envelope.csd: Piano Envelope
; Steven Yi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    piano_env, a, iiii
iattack_time, iamp, idecay_time, irelease_time xin

; idecay_rate = exp(-1.0 / (idecay_time * sr))
; irelease_rate = exp(-1.0 / (irelease_time * sr))
idecay_rate =         pow(0.001, 1.0 / (idecay_time * sr))
irelease_rate =         pow(0.001, 1.0 / (irelease_time * sr))

; print idecay_time
; print idecay_rate
; print irelease_time
; print irelease_rate

asig      init      0
kindx     =         0
klastval  init      0
kstate    init      0  ; 0,1,2 - attack, decay, release
kreleasing release

ktotal_indx init      0
iattack_samples =         int(iattack_time * sr)
iattack_incr =         iamp / iattack_samples

          xtratim   irelease_time
; printk2 kstate
          until (kindx >= ksmps) do
          if(kreleasing == 1) then
asig[kindx] =         klastval
klastval  *=        irelease_rate
          elseif(kstate == 0) then
asig[kindx] =         klastval
klastval  +=        iattack_incr
ktotal_indx +=        1
          if(ktotal_indx >= iattack_samples) then
kstate    =         1
          endif
          elseif(kstate == 1) then
asig[kindx] =         klastval
klastval  *=        idecay_rate
          if(klastval <= 0.0001) then
kstate    =         2
          endif
          else
asig[kindx] =         0.0
          endif
kindx     +=        1
          od

          xout      asig
          endop

          instr     1
ipch      =         cps2pch(p4, 12)
a1        =         moogladder(vco2(0.5, ipch), 4000, 0.2)
aenv      =         transegr:a(0.0, 0.02, 0, 1.0, 4.0, -2, 0.0, 0.1, 0, 0.0)
aout      =         a1 * aenv
          outs      aout*3.8, aout*3.8
          endin

          instr     2
ipch      =         cps2pch(p4, 12)
iamp      =         ampdbfs(p5)
a1        =         moogladder(
          (vco2(0.5,ipch) + vco2(0.5, ipch - 0.02) + vco2(0.5, ipch + .017)), 2000, 0.2)

; idur_adjust = (ipch - 20)  ((ipch - 20) / 10000)
idur_adjust =         pow(0.05, min:i((ipch - 20), 3000)/3000)

aenv      =         piano_env(0.02, iamp, 8.0 * idur_adjust, 0.3 * idur_adjust)
aout      =         a1 * aenv * 0.333
          outs      aout*3.8, aout*3.8
          endin
</CsInstruments>
<CsScore>
; decay time should be frequency dependent
i 2 0.0 8.0 7.00  -12
i 2 0.0 .   8.00  .
i 2 0.0 .   9.00  .
i 2 0.0 .   10.00 .

s
; rate should be same even if starting from lower amplitude
; so lower amp = shorter duration of decay time
i 2 0.0 2.0 7.00 -12
i 2 1.0 .   7.00 -14
i 2 2.0 .   7.00 -16
i 2 3.0 .   7.00 -18

s
i 2 0.0 2.0 7.00 -12
i 2 0.5 1.5 8.00 -12
i 2 1.0 1.0 8.07 -12
i 2 1.5 0.5 9.00 -12

i 2 2.0 6.0 7.00 -12
i 2 2.5 6.5 8.00 -12
i 2 3.0 5.0 8.07 -12
i 2 3.5 5.5 9.00 -12

e
</CsScore>
</CsoundSynthesizer>
