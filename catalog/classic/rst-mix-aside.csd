<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-aside.csd: A Reverb that Steps Aside
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A Reverb that Steps Aside
; made for this library by Dr.B & Dr.C, December 2026
; While somebody sings, the room is quiet. In every pause it blooms.
; The reverb and the echo listen to the dry sound, and bow to it.

          opcode    Level, k, aakk  ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          instr     1
kdepth    init      15              ; How far the room steps back, in decibels, 0 to 40
kline     init      -30             ; It listens above, -60 to -6
krel      init      350             ; Times: Back again after, 30 to 2000
katt      init      12              ; Times: Away within, 1 to 200
ksize     init      .88             ; Room: How long, .5 to .97
kbri      init      7000            ; Room: How bright, 800 to 16000
kwet      init      .6              ; Room: How much, 0 to 1.5
kecho     init      .4              ; Echo: How much, 0 to 1
ktime     init      .433            ; Echo: Time in seconds, .05 to .9
adry      diskin2   "mix-lead.wav", 1, p2, 1
klev      Level     adry, adry, katt, krel
kduck     =         limit((klev - kline) / 12, 0, 1) ; 0: a pause. 1: somebody sings
aback     init      0
aecho     vdelay3   adry + aback * .45, a(port(ktime, .1, i(ktime)) * 1000), 1000
aback     =         tone:a(aecho, 4000)
aL, aR    reverbsc  adry + aecho * kecho, adry + aecho * kecho * .7, ksize, kbri
again     =         interp(ampdb(-kdepth * kduck))
          outs      (adry * .8 + (aL * kwet + aecho * kecho) * again)*.69, (adry * .8 + (aR * kwet + aecho * kecho * .6) * again)*.69
          endin

          instr     2               ; the same room, and it does not listen
adry      diskin2   "mix-lead.wav", 1, p2, 1
aback     init      0
aecho     delay     adry + aback * .45, .433
aback     tone      aecho, 4000
aL, aR    reverbsc  adry + aecho * .4, adry + aecho * .28, .88, 7000
          outs      (adry * .8 + aL * .6 + aecho * .4)*.69, (adry * .8 + aR * .6 + aecho * .24)*.69
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
