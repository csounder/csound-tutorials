<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-autotuner.csd: The Worst Autotuner
; Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
; AUTOTUNER; JOSEP M COMAJUNCOSAS
; AUG=99
; REALLY PUTS YOUR INSTRUMENT OUT OF TUNE ;-)
ifreq     =         cpspch(p4)
irand     =         birnd(.5)
kfreq     init      ifreq*(1+irand)
asig      poscil3   10000, kfreq, 1, .35
          outall    asig/11703
          timout    0, .02, skip  ; SKIP TRANSIENT OR 0 INITIAL (OPTIONAL)

; TRACK
; PREFILTER
alpf      tonex     asig, ifreq*1.1, 20
klpf      init      1

klpf0     =         klpf
klpf      downsamp  alpf
klpf      =         int(klpf)

; ZERO-CROSS DETECTOR
kcounter  init      0
kflag     init      0
kpitch    init      ifreq
kpitch0   init      i(kpitch)

; SKIP ONCE REACHED INTENDED PITCH ?...

kflag1    =         ((klpf == 0) ? (kflag=0?1 : 0) : kflag)
          if (kflag1 = 0 && kflag = 1) goto succeed
          goto failed
succeed:
kpitch    divz      kr, kcounter, ifreq
kcounter  =         0
          goto resume
failed:
kcounter  =         kcounter+1

resume:
; PRINTK 1/IFREQ,KPITCH
kflag     =         kflag1

; autotune
kdf       init      1.0005        ; THE BIGGER THE FASTER BUT COULD CAUSE CLICKS & OTHER THINGS ;-)

          if ((kpitch < ifreq && kpitch0 < ifreq) || (kpitch > ifreq && kpitch0 > ifreq)) goto nochange
kdf       =         sqrt(kdf)

nochange:

          if kpitch<ifreq goto higher
lower:
kfreq     =         kfreq/kdf
          goto next
higher:
kfreq     =         kfreq*kdf
          goto next

next:
kpitch0   =         kpitch
skip:
          endin
</CsInstruments>
<CsScore>
; PITCHZERO.SCO

f 1 0 8192 10 1
i 1 0 3 7.00
i 1 + . 8.00
i 1 . . 9.00
i 1 . . 6.00
i 1 . . 10.00
</CsScore>
</CsoundSynthesizer>
