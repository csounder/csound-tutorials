<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-zhang-scanned.csd: Scanned Pad
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; generating all bunch of tables needed
itmp      ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0
itmp      ftgen     2, 0, 128, -7, 1, 128, 1
itmp      ftgen     3, 0, 16384, -23, "string-128.matrix"
itmp      ftgen     4, 0, 128, -7, 0.5, 128, 0
itmp      ftgen     5, 0, 128, -7, 1, 128, 1
itmp      ftgen     6, 0, 128, -7, 0, 128, 0
itmp      ftgen     7, 0, 128, -7, .001, 128, 128

; getting reverb and delay ready
gal       init      0
gar       init      0
gavl      init      0
gavr      init      0

          instr     1
kpan      randh     1, 3                   ; random panning
kpan      port      kpan, 0.05             ; make the panning change not so quick
kpitch    =         cpsmidinn(p4)
ipitch    =         cpsmidinn(p4)
kenvm     madsr     0.02, 0.6, 0.2, 1
kenv2     madsr     0.1, 0.6, 0.8, 1
kenv3     madsr     0.8, 0.6, 0.8, 1
kvib      lfo       1, 5
ifnvel    =         1
ifnmass   =         2
ifnstif   =         3
ifncentr  =         4
ifndamp   =         5
kstif     =         0.3 + 0.1*kvib*kenv3
kmass     =         10-(5*kenvm)           ; modulated mass
kcentr    =         0.1
kdamp     =         -0.02
ileft     =         0.2
iright    =         0.8
kpos      =         0.2
kstrngth  =         0.005
; setups for scan synthesis
a2        madsr     0.002, 0.01, 0.001, 0  ; get a initial pick, but seemed like not working
          scanu     1, 0.1, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, a2*0.5, 0.2, 1
a1        scans     200*kenv2, kpitch+kpitch*kvib*kenv3*0.01, 7, 1
a1        dcblock   a1
a1        butterlp  a1, kpitch*8
a1        butterlp  a1, kpitch*12
al        =         a1*kpan
ar        =         a1*(1-kpan)
          outs      al/10923, ar/10923
          vincr     gal, al
          vincr     gar, ar
          vincr     gavl, al
          vincr     gavr, ar
          endin

          instr     2
abuf      delayr    5
adl       deltap    0.3
          delayw    gal + (adl * 0.2)

abuf      delayr    5
adr       deltap    0.4
          delayw    gal + (adr * 0.2)
          outs      adl/10923, adr/10923
          clear     gal
          clear     gar
          endin

          instr     3
adl, adr  reverbsc  gavl, gavr, 0.85, 12000
          outs      adl/10923, adr/10923
          clear     gavl
          clear     gavr
          endin
</CsInstruments>
<CsScore>
i 2 0 14
i 3 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
