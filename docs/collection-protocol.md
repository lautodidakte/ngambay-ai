# Collection protocol, v0 (draft)

> Status: draft. No session has been run yet.

## Goal of the pilot

The working hypothesis in the project specification is a pilot with two bilingual referents and 10 to 20 contributors. Targets such as "3,000 validated sentence pairs" or "10 hours of usable speech" are **capacity hypotheses**, not commitments, and will be revised after the first measured sessions.

## Session types

1. **Guided translation.** The form shows a French sentence; the speaker says it in Ngambay and may type it.
2. **Guided reading.** The speaker reads a Ngambay sentence already validated by a referent (only once validated text exists).
3. **Spontaneous speech.** Short stories, proverbs, descriptions of daily life. Planned for a later version of the form.

Only type 1 is supported by the v0 form.

## Before a session

- The speaker reads (or is read) the consent text in `consent-protocol-v0.md` and ticks the consents they choose.
- The speaker confirms they are 18 or older.
- The speaker chooses a pseudonym and states their variety or home region.

## During a session

- Quiet room if possible, phone held 20 to 30 cm from the mouth.
- One sentence per take. Listen back, keep or redo.
- Skip any sentence that feels unnatural; a skipped sentence is useful information too.
- About 20 sentences per session, to avoid fatigue.

## After a session

- v0 (local mode): the speaker downloads the audio files and `manifest.json` and sends them to the maintainer by a channel agreed with the referents.
- Later: upload to private storage, then a referent listens to each take and marks it **accepted**, **corrected** or **rejected**.

## Quality checks by referents

- Is the Ngambay a correct and natural rendering of the French source?
- Is the audio clear, complete, with no other voice?
- Is the typed text in the agreed reference orthography (still an open decision)?

## Separating test data

The first 100 test sentences (`test-sentences.md`) are kept apart. Speakers and sources used for the test set will be kept separate from training data to avoid leaks.
