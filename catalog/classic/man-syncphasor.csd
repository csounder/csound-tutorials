<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-syncphasor.csd: Hard Sync
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; Use two syncphasors - one is the "Master",
; the other the "slave"

; master's frequency determines pitch
imastercps =         cpspch(p4)
imaxamp   =         .854

; the slave's frequency affects the timbre
kslavecps line      imastercps, p3, imastercps * 3

; the master "oscillator"
; the master has no sync input
anosync   init      0.0
am, async syncphasor imastercps, anosync

; the slave "oscillator"
aout, as  syncphasor kslavecps, async

adeclick  linseg    0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0

; Output the slave's phase value which is a rising
; sawtooth wave.  This produces aliasing, but hey, this
; this is just an example ;)

          outall    aout * adeclick * imaxamp
          endin
</CsInstruments>
<CsScore>
i 1 0 1   7.00
i 1 + 0.5 7.02
i 1 + .   7.05
i 1 + .   7.07
i 1 + .   7.09
i 1 + 2   7.06

e
</CsScore>
</CsoundSynthesizer>
