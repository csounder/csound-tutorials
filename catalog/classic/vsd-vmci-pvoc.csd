<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-pvoc.csd: VMCI: Speed and Pitch Apart
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1    ; play one phrase at any speed and any pitch
kspeed    init      0.6  ; Speed, 0 to 4
ktrans    init      1    ; Transposition, 0.25 to 2
koff      init      0    ; Starting place (s), 0 to 2
idur      filelen   "fox.wav"
kphs      phasor    kspeed / idur
ktime     wrap      kphs * idur + koff, 0, idur
a1        pvoc      ktime, ktrans, "fox.pvx"
          outs      a1*.5, a1*.5
          endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
