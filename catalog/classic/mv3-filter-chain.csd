<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-filter-chain.csd: A Chain of Filters that Builds Itself
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1   ; master
inum      =         p4  ; number of filters
asig      rand      0dbfs/20
          chnset    asig, "filter_0"
          event_i   "i", 2, 0, p3, 1, inum
          endin

          instr     2   ; filter
instnc    =         p4  ; instance number
imaxnum   =         p5  ; desired number of filters
Sinchn    sprintf   "filter_%d", instnc-1
ain       chnget    Sinchn
afilt     butbp     ain, 1000, 200
aout      balance   afilt, ain
Soutchn   sprintf   "filter_%d", instnc
          chnset    aout, Soutchn
; call next instance of instr 2, or instr 3 if this is the last instance
          if instnc < imaxnum then
          event_i   "i", 2, 0, p3, instnc+1, imaxnum
          else
          event_i   "i", 3, 0, p3, imaxnum
          endif
          endin

          instr     3   ; collect
Sinchn    sprintf   "filter_%d", p4
ain       chnget    Sinchn
          outall    ain*.74
          endin
</CsInstruments>
<CsScore>
i 1 0 3 2  ; 2 filters in a chain
i 1 4 3 4  ; 4
i 1 8 3 6  ; 6
</CsScore>
</CsoundSynthesizer>
