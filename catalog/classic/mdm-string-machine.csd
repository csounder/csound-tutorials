<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-string-machine.csd: String Machine
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; phase signals
gaphs[]   init      12
; lowest oct
ioct      init      4
; partial arrays
iarr[]    init      sr/(2*cpspch(ioct+1))

; sawtooth table generation
          while ioct < 12 do
; reset partial table
icnt      =         0
          while icnt < lenarray(iarr) do
iarr[icnt] =         0
icnt      +=        1
          od
; fill partial table
icnt      =         1
          while icnt <= sr/(2*cpspch(ioct+1)) do
iarr[icnt-1] =         1/icnt
icnt      +=        1
          od
; create bandlimited table
ifn       ftgen     ioct, 0, 16384, 10, iarr
ioct      +=        1
          od

; 12 phase signals
          instr     1
inst      =         p4/100
gaphs[p4] =         phasor:a(cpspch(inst))
          if p4 < 11 then
inst      +=        .01
          schedule(1+inst,0,p3,p4+1)
          endif
          endin

          schedule(1.,0,-1,0)

; note generator
gasig     init      0
          instr     2
ipch      =         pchmidinn(p4)
indx      =         round(frac(ipch)*100)
ioct      =         int(ipch)
itab      =         ioct < 4 ? 4 : (ioct > 12 ? 12 : ioct)
a1        =         tablei:a(gaphs[indx]*2^ioct, itab, 1, 0, 1)
gasig     +=        a1*linenr:a(p5/127*.2, 0, .2, .01)
          endin

; VCA
          instr     3
kact      active    2
kgate     =         kact > 0 ? 1 : 0
          if kgate > 0 then
kht       =         .2
          else
kht       =         .1
          endif
kenv      =         portk(kgate, kht)
gasig     *=        kenv
          endin

          schedule(3,0,-1)

; chorus
          instr     4
amod1     =         randi:a(3, .75)+oscili(2, .35)+31
amod2     =         randi:a(2, .65)+oscili(3, .55)+29
a1        =         vdelay(gasig*.5, amod1, 35)
a2        =         vdelay(gasig*.5, amod2, 35)
          outs      ((gasig + a1))*3.2, ((gasig + a2))*3.2
gasig     =         0
          endin

          schedule(4,0,-1)
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
