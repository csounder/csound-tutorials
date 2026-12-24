<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-timed-sequences.csd: A Score Inside a Table
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES   iwidth iheight ix,  iy

; INSTRUCTIONS AND INFO PANEL                   WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giwave    ftgen     0, 0, 4096, 10, 1, 0, 0, 1/8, 0, 1/20, 0, 0, 1/40 ; A WAVEFORM
giscale   ftgen     0, 0, 128, -23, "scale"                ; PHRASE FROM EXTERNAL TEXT FILE
          instr     1                                      ; NOTE TRIGGERING INSTRUMENT
itempo    =         p4                                     ; TEMPO VALUE FROM p4
kBPS      =         itempo/60                              ; DERIVE BEATS-PER-SECOND
ibeats    =         4                                      ; NUMBER OF BEATS IN LOOP
kphase    phasor    kBPS/ibeats                            ; DEFINE PHASOR ACCORDING TO BEATS-PER-SECOND AND NUMBER OF BEAT IN PHRASE
kpointer  =         kphase*ibeats+0.99                     ; MULTIPLY PHASE VALUE BY NUMBER OF BEATS, OFFSET BY ALMOST 1 (THIS IS TO ENSURE THE FIRST EVENT ON BEAT ONE IS ALWAYS TRIGGERED)
kp1       init      0                                      ; INITIALISE P-FIELD VARIABLES
kp2       init      0                                      ; INITIALISE P-FIELD VARIABLES
kp3       init      0                                      ; INITIALISE P-FIELD VARIABLES
kp4       init      0                                      ; INITIALISE P-FIELD VARIABLES
ktrigger  timedseq  kpointer, giscale, kp1, kp2, kp3, kp4  ; READ CURRENT TRIGGER AND P-FIELDS FROM FUNCTION TABLE
          schedkwhen ktrigger, 0, 0, 2, 0, kp3/kBPS, kp4   ; p3 VALUES ARE SCALED ACCORDING TO TEMPO (ALTHOUGH THEY COULD BE LEFT UNSCALED
          endin

          instr     2                                      ; SOUND GENERATING INSTRUMENT
aenv      line      1, (p3), 0                             ; AMPLITUDE ENVELOPE
asig      oscili    0.4*aenv, cpspch(p4), giwave           ; OSCILLATOR
klpf      expon     20000, p3, cpspch(p4)
asig      butlp     asig, klpf
asig      butlp     asig, klpf
          outall    asig                                   ; SEND AUDIO TO OUTPUT
          endin

          instr     3                                      ; PRINTS TIME
ktime     timeinsts
ktime     =         int(ktime)
          endin
</CsInstruments>
<CsScore>
; p1 | p2 | p3 | p4(tempo)
i 1 0 4  60  ; PLAY PHRASE ONCE AT 60BPM
i 1 5 2  120  ; PLAY PHRASE ONCE AT 120BPM
i 1 8 4  240  ; PLAY PHRASE FOUR TIMES AT 240BPM
i 3 0 12  ; PRINTS TIME
</CsScore>
</CsoundSynthesizer>
