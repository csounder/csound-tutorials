<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-asymetrical-fm.csd: Asymmetrical FM
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; asymFMorc
          instr     7, 8, 9
          setksmps  1

isp1      =         cpspch(p5)                    ; fundamental freq

ifoct     =         octpch(p5)                    ; freq for scaling envlps; goes to ie1

ie        =         p3*.618034                    ;
ief       =         p3-ie                         ; these are proportions of p3(dur) for envlps
ie1       =         p3*((1/ifoct)*.51)            ;
ief1      =         p3-ie1                        ;
ieg       =         p3*.9381                      ;
ieh       =         p3-ieg                        ;

iamp1     =         (p4*100)+1                    ; these are expansions of the score amps
iamp2     =         (p6*100)+1                    ;
iamp3     =         (p10*100)+1                   ;

kamp      expseg    iamp1, ie, iamp2, ief, iamp3  ; amp input to aenvr (envlpx)

ir        =         .618034                       ; val for r
iampr     =         (ir-(1/ir))
iampr1    =         .5*(ir+(1/ir))                ; ampin fot the 1st modulator; goes to phase of carrier
iampr2    =         .5*iampr                      ; ampin for the 2nd modulator; goes to exp & sqrt of indamp
indamp    =         (3.1/isp1)*iampr              ; "index" * iampr

kvia      oscil     iampr1, (isp1), 15            ; 1st oscil; goes to phase of carrier

kvib      oscil     iampr2, (isp1), 13            ; 2nd oscil; goes to table multiplier

a3        tablei    kvib+256, 2                   ; gen12 function table (1) with an oscili a-rate index +256

ascamp    =         indamp*(1/(sqrt(a3)))

ifdec     =         (p3>4? .05 : .102)
ienva     =         (p7<1? ie1 : ieg)
ienvb     =         (p7>1? ief1 : ieh)

aenvr     envlpx    kamp, ienva, p3, ienvb, 16, .006, ifdec ; envlp for carrier

asig      oscili    aenvr, isp1, 1, i(kvia)       ; carrier

ascsig    =         a3*ascamp

asiga     =         asig*ascsig

aenvr     envlpx    asiga, ienva, p3, ienvb, 16, .006, ifdec ; main envlp ;*10

abrf1     balance   asig, aenvr

aenvl     =         abrf1

aenvl1    =         aenvl*0

about1    =         (p1=7? aenvl : aenvl1)
about2    =         (p1=8? aenvl : aenvl1)
about3    =         (p1=9? aenvl : aenvl1)
about4    =         (p9>0? about1*p9 : about1)      ; i07;patch to raise amps without changing FM configuration
about5    =         (p9>0? about2*p9 : about2)      ; i08
about6    =         (p9>0? about3*p9 : about3)      ; i09
          outs      asiga*3, asiga                ; about5*30,about4*30+about6*30
; i07 out II; i08 out I; i09 out II

          endin
</CsInstruments>
<CsScore>
; asymFMsco
f 1 0 4096 10 1
f 2 0 2049 -12 20

f 13 0 4096 9 1 1 90 2

f 15 0 4096 9 1 1 0
f 16 0 513 7 0 128 .381966 128 .618034 256 1

i 7 0 10 .45 8.07 .00415 0 2 100 .01  ; .07088 .45 .815 1. np2

e
</CsScore>
</CsoundSynthesizer>
