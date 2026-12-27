<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-filters-from-a-table.csd: Sixteen Filters and a Table
; Bhob Rainey. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giScale   ftgen     0, 0, 16, -2, 1, .2, .8, 0, .9, .1, .6, 0, 1, .3, .7, 0, .8, .2, .9, .4
          opcode    filterBank, a, akkkiip
asig, klow, khigh, kres, ifn, inum, icount xin
          if icount> inum goto out
ain       filterBank asig, klow, khigh, kres, ifn, inum, icount+ 1
out:
kcf       =         klow+ (((khigh-klow)/inum)* (icount-1))
kscale    table     icount-1, ifn
abp       butterbp  asig, kcf, kcf * kres
aout      =         ain+ abp* kscale
          xout      aout
          endop

          instr     1
kLow      init      120                         ; Lowest filter, 50 to 1000
kHigh     init      6000                        ; Highest filter, 1500 to 12000
kWidth    init      0.06                        ; Width, 0.01 to 0.5
ain       diskin2   "808loopMono.wav", 1, 0, 1  ; the live input
aout      filterBank ain, kLow, kHigh, kWidth, giScale, 16, 1
          outs      aout*2, aout*2
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
