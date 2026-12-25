<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-note-lifetime.csd: An Alarm Clock for a Note
; Eduardo Moguillansky. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Eduardo Moguillansky

; nstance can be used to control the lifetime of a launched event
          instr     sineoscil
ifreq     =         p4
a0        poscil    0.5, ifreq
aenv      linsegr   0, 0.1, 1, 0.1, 0
a0        *=        aenv
          outs      a0, a0
          endin

; an alarm clock; will trigger at `itime`, only once
          opcode    alarmclock, k, i
itime     xin
kt        =         timeinsts()
kout      =         (kt >= itime && kt < itime + ksmps/sr) ? 1 : 0
          xout      kout
          endop

          instr     master
; event with a unique p1. Although isynth is a itime variable, at itime
; it has a value of 0!!. Only at performance time it turns valid

isynth    nstance   nstrnum("sineoscil")+0.01, 0, -1, 200

; Stock the scheduled event after 2 seconds
          if alarmclock(2) == 1 then
          println   "turning off instrument with id %d", isynth
; notice that we convert isynth to ksynth to call turnoff at
; ktime.
ksynth    =         isynth
          turnoff   isynth
          endif
          endin
</CsInstruments>
<CsScore>
i "master" 0 4
e
</CsScore>
</CsoundSynthesizer>
