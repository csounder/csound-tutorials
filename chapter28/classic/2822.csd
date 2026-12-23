<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2822.csd: Talking Marimba/Violin Morph
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr     2822      ; TALKING MARIMBA/VIOLIN MORPH
ifreq   =         1         ; READ THROUGH 5 SEC
iamp    =         1         ; ...OF LPC ANALYZED SPEECH.
kpvtime line      0, p3, 1
klpctime line     0, p3, 5 ; PVINTERP WILL PRODUCE
kinterp line      0, p3, 1  ; ...THE MARIMBA-VIOLIN MORPH
krmsr, krmso, kerr, kcps lpread klpctime, "speech1.lpc"
kfmod   =         kcps/cpspch(8.00)
        pvbufread kpvtime, "violin.pvx"
apv     pvinterp  kpvtime, kfmod, "marimba.pvx", ifreq, ifreq, iamp, 2, kinterp, kinterp
alpc    lpreson   apv       ; ...WHICH WILL "SPEAK" WITH
alpc    balance   alpc, apv ; ...THE PITCHES FROM THE LPC
        outall    alpc*.31
        endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2822  0     5
</CsScore>
</CsoundSynthesizer>
