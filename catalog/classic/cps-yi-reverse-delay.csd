<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-yi-reverse-delay.csd: Reverse Delay
; Steven Yi. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
          instr     1999  ; the end
          event_i   "e", 0, 180
          endin

          instr     1

iamp      =         ampdbfs(p5)
ipch      =         p4
ipan      =         0.5

asig      =         vco2(1, ipch)
asig      +=        vco2(.5, ipch * semitone(random:i(-.05, .05)), 12)
asig      +=        vco2(.25, ipch * 2, 10)

asig      *=        iamp * .75

asig      =         zdf_ladder(asig, cpsmidinn(88), 0.5)
asig      *=        transegr:a(0, .008, 0, 1, 1, -4.2, 0)

ga1       +=        asig

          endin

; FIXME: clicks
; delay time in seconds
          opcode    reverse_delay, a, ai
asig, idelay_time xin

idel_samps =         ceil(idelay_time * sr * 2)
idel_samps =         idel_samps % 2 == 1 ? idel_samps + 1 : idel_samps

itab1     =         ftgen(0, 0, -idel_samps, -10, 0)
iwindow   =         ftgentmp(0, 0, idel_samps, 16, 0, idel_samps/2, -10, 1, idel_samps/2, 10, 0)

kphs      init      0
aphs      init      0
kndx      =         0
          while (kndx < ksmps) do
aphs[kndx] =         kphs
kphs      =         (kphs + 1) % idel_samps
kndx      +=        1
          od

awindow   =         tablei:a(aphs * 2, iwindow, 0, 0, 1)
aread     =         tablei:a(idel_samps - aphs - 1, itab1) * awindow
          tabw(asig, aphs, itab1)

          xout      aread

          endop

          instr     Mixer
a2        =         reverse_delay(ga1, 2)

ar1, ar2  reverbsc  ga1, a2, 0.95, 12000

          outs      ga1 + ar1 * .25, a2 + ar2 * .25

ga1       =         0
          endin

          schedule("Mixer", 0, -1)

          instr     Main

inotes[]  fillarray 60, 67, 64, 65, 62

          if(random:i(0,1) < .2) then
inote     =         inotes[p4 % lenarray(inotes)]

          schedule(1, 0, .25, cpsmidinn(inote), -12)

          if(random:i(0,1) < 0.1) then
          schedule(1, 0, .25, cpsmidinn(inote) * 2, -12)
          endif
          endif
          schedule(p1, 0.25, 0, p4 + 1)
          endin

          schedule("Main", 0, 0, 0)
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
