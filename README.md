# Csound Tutorials by Dr. Richard Boulanger

Two Csound tutorials that run in the browser. Every instrument is a complete CSD file that you can play, change and hear on the page, in classic Csound style and in the modern style of Csound 7.

- **An Instrument Design TOOTorial** (`toots/`): thirteen instruments, from one sine wave to spectral fusion.
- **Introduction to Sound Design in Csound** (`chapter1/`): Chapter 1 of *The Csound Book*, with six sound design etudes and instruments 101 to 143.

## Run it

Open `index.html` in Chrome, or serve this folder with any web server. There is nothing to build or install. The pages load the Csound engine ([@csound/browser](https://www.npmjs.com/package/@csound/browser) 7.0.0) from a CDN, so you need an internet connection.

## Use the CSDs on your own computer

The files are in the `classic` and `modern` folders of each tutorial, next to the soundfiles they use. The classic files run in Csound 6 and 7, and the modern ones need Csound 7. The `downloads` folder has the same files as zips, and both tutorials as PDFs.

All the files use the header of the Csound Reference Manual: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`.

## Credits

Text and instruments by Dr. Richard Boulanger, Berklee College of Music. Chapter 1 is from *The Csound Book: Perspectives in Software Synthesis, Sound Design, Signal Processing, and Programming*, MIT Press, and is shared online with the permission of MIT Press.
