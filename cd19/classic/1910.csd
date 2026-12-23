<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1910.csd: The Resonant Low-Pass Filter
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; OVERSAMPLING MAKES THE FILTER RESPONSE MORE RELIABLE

          instr     1                 ; 24 DB LOW-PASS FILTER WITH RESONANCE. IT CAN SELF-OSCILLATE
; LOOSELY BASED ON SOME PAPERS BY STILSON & SMITH (CCRMA)
aout      init      0
iamp      =         .3                ; INTENDED MAXIMUM AMPLITUDE
kfreq     =         100
ifco      =         p4                ; KEEP IT WELL BELOW SR/4 OR LESS
kenv      linen     1, .05, p3, p3-.25
kres      =         kenv*3.9          ; RESONANCE (0,4)
; 4 FOR SELF-OSCILLATION, BUT BE CAREFUL
kfco      =         kfreq + ifco*kenv ; FILTER CUTOFF FREQUENCY
kfcn      =         kfco/sr           ; FREQUENCY NORMALIZED (0, 1/4)
kcorr     =         1-4*kfcn          ; SOME EMPIRICAL TUNING...
kres      =         kres/kcorr        ; MORE FEEDBACK FOR HIGHER FREQUENCIES
; THIS IS TO COMPENSATE FOR THE WORSE EFFICIENCY OF THE FILTER AT HIGH KFCO
; (PHASE RESP. AT KFCO GOES FROM PI/4 AT ~ 0 HZ TO 0 AT SR/4 FOR A 1ST ORDER IIR LPF)
; THIS ALSO MAKES IMPOSSIBLE TO USE FREQUENCIES ABOVE SR/4
asig      buzz      1,kfreq,sr/(2*kfreq),1 ; SOUND SOURCE
arez      =         asig - kres*aout  ; INVERTED FEEDBACK TO THE FILTER
; AS PH. RESP. OF A 4 STAGE LPF AT KFCO IS 180 BUT AT DC & SR/2 = 0
; INVERTING IT IN THE FEEDBACK LOOP CAUSES THE FILTER TO EMPHASIZE KFCO ("CORNER PEAKING")
alpf      tone      arez, kfco        ; 4 CASCADED 1ST ORDER IIR LPF
alpf      tone      alpf, kfco
alpf      tone      alpf, kfco
aout      tone      alpf, kfco
          outall    aout*iamp*kcorr*20 ; A MINIMUM EQUALISATION
; 20 IS EMPIRICAL, YOU MAY HAVE TO REMOVE IT FOR OTHER SOUND SOURCES
; BUT EVEN THUS THE AMPLITUDE OBVIOUSLY INCREASES WITH KFCO
          endin
</CsInstruments>
<CsScore>
f1   0  32769 10 1 ; sine wave

; ins  strt  dur  cutoff
i 1    0     3    380
i 1    3     3    570
i 1    6     3    1067
i 1    9     3    2473
i 1    12    3    5062
i 1    15    3    7041
</CsScore>
</CsoundSynthesizer>
