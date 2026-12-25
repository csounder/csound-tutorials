<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-ensemble-stereo.csd: Ensemble Chorus in Stereo
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; stereo ensemble originally based on Bob rhainey's ensembleChorus UDO
          opcode    ensemblest, aa, akjp
ain, kdepth, inumvoice0, icount xin
inumvoice =         inumvoice0

inumvoice =         (inumvoice == -1 ? 4 : inumvoice)  ; defaults to four voices
kdpscale  =         kdepth * 0.03
imax      =         0.7

incr      =         1/(inumvoice)

          if (icount >= inumvoice) goto out
ainl, ainr ensemblest ain, kdepth, inumvoice, icount + 1
out:

alfo      rspline   kdpscale*0.5, kdpscale, 1, 3

adel      vdelay3   ain/(inumvoice * .5), alfo*1000, 4000

al        =         ainl + adel * incr * icount
ar        =         ainr + adel * (1 - incr * icount)
          xout      al, ar
          clear     ainl, ainr
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kdepth    init      0.5                              ; Depth, 0 to 1
ksend     init      0.15                             ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
asaw      vco2      kenv*.6, kcps
aL, aR    ensemblest asaw, kdepth, 5
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                               ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
