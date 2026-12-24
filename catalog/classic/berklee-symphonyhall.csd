<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-symphonyhall.csd: Symphony Hall
; Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;;;;;                   SYMPHONY HALL REVERB PROCESSOR
; ;;;;;                                           BY
; ;;;;                                    ROBERT WALEN
; ;;;;;                              BASED ON DATA FROM
; ;;;;   JAMES A. MOORERÕS ÒABOUT THIS REVERBERATION BUSINESSÓ

          instr     1

asig      soundin   "oboe.aif"

alpass1   alpass    asig, (p5*1.02), .0199
alpass2   alpass    alpass1*p6, (p5*.909), .0354
alpass3   alpass    alpass2*p6, (p5*.877), .0389
alpass4   alpass    alpass3*p6, (p5*.768), .0414
alpass5   alpass    alpass4*p6, (p5*.643), .0699
alpass6   alpass    alpass5*p6, (p5*.531), .0796

          outs      (alpass6)*5, (asig)*5

          endin
</CsInstruments>
<CsScore>
; SYMPHONY HALL REVERB PROCESSOR
; BY
; ROBERT WALEN
; BASED ON DATA FROM
; James a. moorerõs òabout this reverberation businessó

; INSTRUCTIONS
; This processor reads sound files named soundin.##(ex: soundin.9)
; The resulting sound file will be a stereo file with one
; Channel of the original unprocessed sound and another channel of
; Reverb processed sound. the idea is to find a proper mix between
; The two channels using an external mixing device (analog or digital).
; The reason this processor does not mix the two channels is to prevent
; Having to reprocess a sound because the mix is incorrect. be sure
; To set the file length (p3) long enough to accomodate the original
; Sound file length with the added reverb time.
; ;;   P1     P2   P3    P4        P5
; INST. STRT. LEN. SND# RVBTIM

i 1 .5 6 10 2.6 .9
e
</CsScore>
</CsoundSynthesizer>
