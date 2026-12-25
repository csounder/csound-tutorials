<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-gaussian-grains.csd: Grains with Gaussian Lives
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                 ; the end
          event_i   "e", 0, 45
          endin

          instr     1
igs       =         gauss(p4, p5)        ; start time
igd       =         gauss(p6, p7)        ; duration
iga       =         gauss(p8, p9)*0dbfs  ; amp
icf       =         abs(gauss(p10, p11)) ; centre freq
ibw       =         abs(gauss(p12, p13)) ; bandwidth
ist       =         gauss(p14, p15)+p18  ; start pos
ifn       =         p16                  ; envelope table
ifw       =         p17                  ; wave table

ai        =         line:a(0, p3, ftlen(ifn))
ae        =         table:a(ai, ifn)
aph       =         phasor:a(sr/(ftlen(ifw)))
as        =         tablei:a(aph, ifw, 1, ist, 1)
as        =         butterbp(butterbp(as, icf, ibw), icf, ibw)
          outall    ae*as*iga

ist       =         ist > 1 ? ist - 1: (ist < 0 ? ist + 1 : ist)
          if times() < p19 then
          schedule(p1,igs,igd,p4,p5,p6,p7, p8,p9,p10,p11,p12,p13,p14,p15,p16,p17,ist,p19)
          endif
          endin

          seed      (0)                  ; seed from system clock
igsm      =         0.02                 ; start mu
igsd      =         0.01                 ; start sigma
ism       =         0.002                ; pos mu
ist       =         0.001                ; pos sigma
igdm      =         0.25                 ; dur mu
igdd      =         0.05                 ; dur sigma
igam      =         0.7                  ; amp mu
igad      =         0.05                 ; amp sigma
igfm      =         1500                 ; cf mu
igfd      =         3000                 ; cf sigma
igbm      =         500                  ; bw mu
igbd      =         250                  ; bw sigma

; env table and total duration
ifw       =         ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0, 1)
ifn       =         ftgen(0, 0, 1024, 20, 3, 1)
idur      =         24

          schedule(1,0,igdm,igsm,igsd, igdm,igdd,igam,igad, igfm,igfd,igbm,igbd, ism,ist,ifn,ifw,0,idur)

          instr     2

ifn       =         p4
ifw       =         p5
p3        =         ftlen(ifw)*sr
ai        =         line:a(0, p3, ftlen(ifn))
ae        =         table:a(ai, ifn)
aph       =         phasor:a(sr/(ftlen(ifw)))
as        =         tablei:a(aph, ifw, 1, 0, 1)
          outall    as*0dbfs
          endin

; schedule(2,0,0,ifn,ifw)
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
