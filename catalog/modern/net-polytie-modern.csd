<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-polytie-modern.csd: Ties and Chords
// David Kirsh. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 10, 1)

// wrote:
// Hi,
// >
// > I can't find any precise information about making ties between two notes.
// > The manual only says:" p1 instrument number[...] An optional fractional part
// > can provide an additional tag for specifying ties between particular notes."
// > I've tried unsuccessfully.
// >
// > How can I make it?
// >
// > Thanks for any help.
// >
// > Jean-Michel DARRMONT

// It just so happens that I have been exploring exactly this question myself,
// and I think I've got it pretty well figured out.  Included below is a simple
// example orchestra and score that illustrates how to do portamento between
// notes that are tied, but to just play the note strictly with its given pitch
// if it's not tied.  The score also uses the fractional instrument number
// feature to show polyphonic portamento.

// David Kirsh

// Demonstration of portamento between tied notes
// This technique could be applied to other parameters and to
// non-tied notes with straightforward changes.
instr 5
  note:i = cpspch(p4)  // this note's pitch

  // If this is not a tied note, then there's no previous
  // pitch to glide from, so set beginning pitch of
  // portamento to this note's pitch.  Then save this same
  // pitch in 'iprevpitch' so we can remember what pitch we
  // are coming from when we have a tied note.  We have to
  // save it both here and in the tied note case because if
  // we do it in a common place below, Csound complains about
  // iprevpitch being used before set.
  tigoto tieinit

  // At this point we know we're not in a tied note.
  // Set beginning and previous pitches to the same thing.
  begpitch:i = note
  prevpitch:i = note
  goto cont

tieinit:
  // We're in a tied note.
  // Set up beginning pitch for portamento to new pitch.
  // Beginning pitch is pitch of previous note that this one is
  // tied onto the end of.  Save current pitch in case another
  // note ties onto this one; then we'll be able to portamento
  // again to that new pitch.
  begpitch = prevpitch
  prevpitch = note

cont:
  // Now set up a pitch envelope that moves from the beginning
  // pitch (as determined above) to this note's nominal pitch.
  pitchenv:k = linseg:k(begpitch, 0.9, note, abs(p3), note)

  // Generate a sound using the pitch envelope.  Notice the
  // last 'buzz' argument (-1), which causes phase
  // initialization to be skipped.  This is important to avoid
  // clicks on tied notes.  (This simple example clicks on
  // untied notes, though, because there's no amplitude
  // envelope.)
  a1:a = buzz(0.305, pitchenv, 6, 1, -1)
  outall a1
endin
</CsInstruments>
<CsScore>
// A Little Test Music
i 5.1 0.0 -2 7.00
i 5.2 0.0 -2 7.04
i 5.1 2.0 -2 7.07
i 5.2 2.0 -2 7.11
i 5.1 4.0 -2 6.07
i 5.2 4.0 -2 7.00
i 5.1 6.0 2  7.00
i 5.2 6.0 2  6.00
e
</CsScore>
</CsoundSynthesizer>
