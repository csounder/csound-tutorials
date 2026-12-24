<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-eq-coefficients.csd: All the Equalizers from One Formula
; Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; AUDIO EQ BIQUAD BASED ON ROBERT BRISTOW-JOHNSONS COMP.DSP POST
; PORTED TO CSOUND BY JOSEP M COMAJUNCOSAS / AUG99

iN        =         1   ; FILTER NUMBER, FOR A BANK OF N FILTERS SET IN=0,1,2...N

; ainput         rand      8000
ainput    diskin2   "dl_break2.aif", 1, 1
ifilterType =         p4
; 1= LPF 2= HPF 3= BPF 4= NOTCH 5= PEAKINGEQ 6= LOWSHELF 7= HIGHSHELF
kfreq     =         p5
; FREQUENCY (CENTER OR CORNER FREQ., OR SHELF MIDPOINT FREQ.
; DEPENDING ON THE FILTER TYPE)
kQ        =         p6  ; Q OF THE FILTER
kS        =         p7  ; SHELF SLOPE PARAMETER FOR SHELVING FILTERS.
; WHEN S=1 THE SHELF SLOPE IS AS STEEP AS YOU CAN GET IT
; AND REMAIN MONOTICALLY INCREASING OR DECREASING GAIN WITH FREQUENCY
kdBgain   =         p8  ; FOR SHELVING & PEAKING FILTERS

ipi       =         3.14159265359
kA        =         10^(kdBgain/40)
komega    =         2*ipi*kfreq/sr
kcs       =         cos(komega)
ksn       =         sin(komega)
kQ        =         kQ
kalpha    =         ksn*sinh(1/(2*kQ))
kbeta     =         sqrt((kA^2+1)/kS - (kA-1)^2)

          if ifilterType = 1 goto LPF
          if ifilterType = 2 goto HPF
          if ifilterType = 3 goto BPF
          if ifilterType = 4 goto Notch
          if ifilterType = 5 goto PeakingEQ
          if ifilterType = 6 goto lowShelf
          if ifilterType = 7 goto highShelf
          turnoff

LPF:
kb0       =         (1-kcs)/2
kb1       =         1-kcs
kb2       =         (1-kcs)/2
ka0       =         1+kalpha
ka1       =         -2*kcs
ka2       =         1-kalpha
          goto iNend
HPF:
kb0       =         (1+kcs)/2
kb1       =         -1-kcs
kb2       =         (1+kcs)/2
ka0       =         1+kalpha
ka1       =         -2*kcs
ka2       =         1-kalpha
          goto iNend
BPF:
kb0       =         kalpha
kb1       =         0
kb2       =         -kalpha
ka0       =         1+kalpha
ka1       =         -2*kcs
ka2       =         1-kalpha
          goto iNend
Notch:
kb0       =         1
kb1       =         -2*kcs
kb2       =         1
ka0       =         1+kalpha
ka1       =         -2*kcs
ka2       =         1-kalpha
          goto iNend
PeakingEQ:
kb0       =         1+kalpha*kA
kb1       =         -2*kcs
kb2       =         1-kalpha*kA
ka0       =         1+kalpha/kA
ka1       =         -2*kcs
ka2       =         1-kalpha/kA
          goto iNend
lowShelf:
kb0       =         kA*(  (kA+1)-(kA-1)*kcs+kbeta*ksn)
kb1       =         2*kA*((kA-1)-(kA+1)*kcs)
kb2       =         kA*(  (kA+1)-(kA-1)*kcs-kbeta*ksn)
ka0       =         (kA+1)+(kA-1)*kcs+kbeta*ksn
ka1       =         -2*(  (kA-1)+(kA+1)*kcs)
ka2       =         (kA+1)+(kA-1)*kcs-kbeta*ksn
          goto iNend
highShelf:
kb0       =         kA*(   (kA+1)+(kA-1)*kcs+kbeta*ksn)
kb1       =         -2*kA*((kA-1)+(kA+1)*kcs)
kb2       =         kA*(   (kA+1)+(kA-1)*kcs-kbeta*ksn)
ka0       =         (kA+1)-(kA-1)*kcs+kbeta*ksn
ka1       =         2*(    (kA-1)-(kA+1)*kcs)
ka2       =         (kA+1)-(kA-1)*kcs-kbeta*ksn
iNend:

aout      biquad    ainput, kb0, kb1, kb2, -ka0, -ka1, -ka2

          outall    aout*.29
          endin
</CsInstruments>
<CsScore>
; p4=FILTER TYPE
; 1= lpf 2= hpf 3= bpf 4= notch 5= peakingeq 6= lowshelf 7= highshelf
; p5=KFREQ
; P6=q of the filter. in lpf&hpf it behaves like a resonance control
; Be careful:it will affect the amplitude!
; p7 =S (FOR SHELVING FILTERS)
; P8=dbgain (for peaking & shelving filters)

i 1 0 2 1 100  1  0 0
i 1 + . 1 500  1  0 0
i 1 + . 1 1000 1  0 0
i 1 + . 1 1000 5  0 0
i 1 + 4 2 1000 15 0 0
s
i 1 0 2 2 10000 1  0 0
i 1 + . 2 5000  1  0 0
i 1 + . 2 1000  1  0 0
i 1 + . 2 1000  5  0 0
i 1 + 4 2 1000  15 0 0
s
i 1 0 2 3 100  1  0 0
i 1 + . 3 1000 1  0 0
i 1 + . 3 5000 1  0 0
i 1 + . 3 5000 5  0 0
i 1 + 4 3 5000 15 0 0
s
i 1 0 2 4 10000 1  0 0
i 1 + . 4 5000  1  0 0
i 1 + . 4 1000  1  0 0
i 1 + . 4 1000  5  0 0
i 1 + 4 4 1000  15 0 0
e
</CsScore>
</CsoundSynthesizer>
