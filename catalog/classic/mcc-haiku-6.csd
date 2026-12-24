<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-haiku-6.csd: Haiku VI
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasendL   init      0
gasendR   init      0
          seed      0
          alwayson  "trigger_6_notes_and_plucks"
          alwayson  "reverb"
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     trigger_6_notes_and_plucks
          event_i   "i", "guitar_string", 0, 60*60*24*7, 40
          event_i   "i", "guitar_string", 0, 60*60*24*7, 45
          event_i   "i", "guitar_string", 0, 60*60*24*7, 50
          event_i   "i", "guitar_string", 0, 60*60*24*7, 55
          event_i   "i", "guitar_string", 0, 60*60*24*7, 59
          event_i   "i", "guitar_string", 0, 60*60*24*7, 64
krate     rspline   0.005, 0.15, 0.1, 0.2
ktrig     metro     krate
          if ktrig==1 then
          reinit    update
          endif
update:
aenv      expseg    0.0001, 0.02, 1, 0.2, 0.0001, 1, 0.0001
apluck    pinkish   aenv
          rireturn
koct      randomi   5, 10, 2
gapluck   butlp     apluck, cpsoct(koct)
          endin

          instr     guitar_string
adlt      rspline   50, 250, 0.03, 0.06
apluck    vdelay3   gapluck, adlt, 500
adtn      jspline   15, 0.002, 0.02
astring   wguide1   apluck, cpsmidinn(p4)*semitone(adtn), 5000, 0.9995
astring   dcblock   astring
kpan      rspline   0, 1, 0.1, 0.2
astrL, astrR pan2      astring, kpan
          outs      astrL, astrR
gasendL   =         gasendL+(astrL*0.6)
gasendR   =         gasendR+(astrR*0.6)
          endin

          instr     reverb
aL, aR    reverbsc  gasendL, gasendR, 0.85, 10000
          outs      aL, aR
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
