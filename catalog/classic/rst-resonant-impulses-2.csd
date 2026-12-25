<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-resonant-impulses-2.csd: Resonant Impulses 2
; Steven Yi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; UTILITY CODE FROM csound-live-code

; Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
          opcode    declick, a, a
ain       xin
aenv      =         linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
          xout      ain * aenv
          endop

; Returns random item from karray.
          opcode    rand, i, k[]
kvals[]   xin
indx      =         int(random(0, lenarray(kvals)))
ival      =         i(kvals, indx)
          xout      ival
          endop

; ; Stereo Audio Bus

ga_sbus[] init      16, 2

; Write two audio signals into stereo bus at given index
          opcode    sbus_write, 0, iaa
ibus, al, ar xin
ga_sbus[ibus][0] =         al
ga_sbus[ibus][1] =         ar
          endop

; Mix two audio signals into stereo bus at given index
          opcode    sbus_mix, 0, iaa
ibus, al, ar xin
ga_sbus[ibus][0] =         ga_sbus[ibus][0] + al
ga_sbus[ibus][1] =         ga_sbus[ibus][1] + ar
          endop

; Clear audio signals from bus channel
          opcode    sbus_clear, 0, i
ibus      xin
aclear    init      0
ga_sbus[ibus][0] =         aclear
ga_sbus[ibus][1] =         aclear
          endop

; Read audio signals from bus channel
          opcode    sbus_read, aa, i
ibus      xin
aclear    init      0
al        =         ga_sbus[ibus][0]
ar        =         ga_sbus[ibus][1]
          xout      al, ar
          endop

; PROJECT CODE

; ; cosine ftable for gbuzz
gicos     =         ftgen(0, 0, 16384, 11, 1)

          instr     1999                             ; the end
          event_i   "e", 0, 30
          endin

          instr     Gesture1
ifreq     =         p4
iamp      =         p5
istart_center =         p6
iend_center =         p7

asig      =         gbuzz(iamp, ifreq, 128, 1, 1, gicos)

acenter   =         expon:a(istart_center, p3, iend_center)
asig      =         zdf_2pole(asig, acenter, 23, 2)  ; Q=23, mode=2 (Band Pass)
asig      =         zdf_2pole(asig, acenter, 23, 3)  ; Q=23, mode=3 (Band Pass, Unity)
asig      =         zdf_2pole(asig, acenter, 23, 3)  ; Q=23, mode=3 (Band Pass, Unity)

asig      *=        expon(1, p3, 0.001)
asig      =         declick(asig)

al, ar    pan2      asig, random:i(0.1, 0.9)         ; random pan

          outs      al*4, ar*4
          sbus_mix(0, al * 0.3, ar * 0.3)
          endin

          instr     Mix
al, ar    sbus_read 0

al, ar    reverbsc  al, ar, 0.75, 2200

          outs      al*4, ar*4

          sbus_clear(0)
          endin

          schedule("Mix", 0, -1)

          instr     PlayGesture
irand     =         int(random(0, 4))

idur      =         random(1, 20)
ifreq     =         random(0.2, 16)                  ; impulse rate
iamp      =         ampdbfs(random(-12, -6))
istart_center =         random(100, 8000)
iend_center =         random(100, 8000)
          schedule("Gesture1", 0, idur, ifreq, iamp, istart_center, iend_center)
          endin

          instr     Player
          schedule("PlayGesture", 0, 0)

          if (p2 < 120) then
istart    =         rand(array(1, 1, 1, 2, 2, 6, 12)) * random(0.4, 0.8)
          schedule(p1, istart, 0)
          else
          event_i("e", 0, 28)
          endif
          endin

          seed      (0)
          schedule("Player", 0, 0)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
