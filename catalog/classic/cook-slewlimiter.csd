<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-slewlimiter.csd: Slew Limiter
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                      ; Slew limiter
          setksmps  1

ilevl     =         p4                     ; Output level
islew1    =         p5                     ; Slew rate - start
islew2    =         p6                     ; Slew rate - end
kout      init      0                      ; Initialise output

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

kin       downsamp  ain                    ; Convert to kr
kslew     expon     islew1, p3, islew2     ; Generate exponential sweep
          if kin > (kout + kslew) goto up  ; Detect slew up over limit
          if kin < (kout - kslew) goto dn  ; Detect slew down over limit
kout      =         kin                    ; Let pass if below slew limit
          goto out                         ; Goto output
up:
kout      =         kout + kslew           ; Limit slew up
          goto out                         ; Goto output
dn:
kout      =         kout - kslew           ; Limit slew down
          goto out                         ; Goto output
out:
aout      upsamp    kout                   ; Convert to sr
          outall    (aout*ilevl)/32768     ; Level and output

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Slew1 Slew2
i 1 0.00 1.47 1.00 32767 1.00
e
</CsScore>
</CsoundSynthesizer>
