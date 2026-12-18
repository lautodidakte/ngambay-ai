# Ngambay AI

**Open, speaker-owned language infrastructure for Ngambay (ISO 639-3: `sba`), a language of southern Chad.**

> **Status: Beta prototype. No voice data has been collected to date.**
> Every document in this repository is a draft under validation by native speakers.

Ngambay is one of the main languages of southern Chad and is also used as a lingua franca in the region, yet it has almost no usable digital resources: very little written text online, no validated speech corpus, and only experimental machine models built without community involvement. This project builds the base layer that is missing: a consented, community-governed collection of text and speech, and tools that let Ngambay speakers contribute, check and own that data.

Ngambay is the pilot. The same infrastructure is meant to extend to other Chadian languages later, without presuming their order.

## What is in this repository

| Path | What it is | Status |
|---|---|---|
| [`index.html`](index.html) | Project landing page (served by GitHub Pages) | Live once Pages is on |
| [`collect/`](collect/) | Mobile web form to record guided sentences in the browser | Beta, **online mode** (consented uploads) |
| [`docs/consent-protocol-v0.md`](docs/consent-protocol-v0.md) | Separate consents for collection, training, distribution | Draft v0 |
| [`docs/collection-protocol.md`](docs/collection-protocol.md) | How a recording session runs | Draft v0 |
| [`docs/data-schema.sql`](docs/data-schema.sql) | PostgreSQL schema with Row Level Security on every table | v0, deployed for the beta (tables prefixed `ngb_`) |
| [`docs/test-sentences.md`](docs/test-sentences.md) | 100 French source prompts for the first test set | Draft, Ngambay column empty |
| [`docs/sources.md`](docs/sources.md) | Existing resources found so far, with licence status | Links only |
| [`docs/roadmap.md`](docs/roadmap.md) | Phases 0 to 4 | Draft |
| [`benchmark/`](benchmark/) | Script to try Meta's MMS text-to-speech model for Ngambay | Not run, no scores |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | How to become a contributor or a language referent | Open |

## How the collection form works

1. Open `https://lautodidakte.github.io/ngambay-ai/collect/` on a phone (Android Chrome is the target).
2. Read the consent text and tick each consent separately. Recording stays locked until the **Collection** consent is ticked and the speaker confirms they are 18 or older.
3. The form shows a French sentence. The speaker says it in Ngambay, listens back, and keeps or redoes the take. They can also type the Ngambay text.
4. At the end, the speaker downloads the audio files and a `manifest.json` describing each take and the consents given.

**Current mode: beta, online.** The form is connected to a Supabase (PostgreSQL) database. Uploads happen only when the speaker ticks the Collection consent and confirms they are 18 or older. The browser uses a public insert-only key: Row Level Security lets anonymous visitors add a session and its takes, never read, change or delete anything. Audio goes to a private storage bucket that only the maintainer can read from the server side. The speaker can still download a `.zip` copy of their own recordings.

## Replication: the model is meant to be copied

The goal is not one app for one language. Everything here (form, consent protocol, schema, collection protocol) is open and documented so that any Chadian language community, and any community elsewhere, can run the same model for its own language: fork the repository, translate the prompts, name its own referents, and keep control of its own data. Ngambay is the first instance, not the only one.

## Principles

- **No invented data.** No fake recordings, fake contributors or unmeasured quality figures.
- **No minors' voices.** Contributors must be adults.
- **No voice cloning.** This project does not clone anyone's voice.
- **Consent is separate for each use** (collection, model training, public distribution), and can be withdrawn.
- **External corpora are linked, never copied,** until their licence has been checked.
- **Native speakers validate.** Software and AI agents never validate linguistic data or rights on their own.
- **Non-commercial.** There is no commercial component in this project.

## Licences

- Code: [Apache-2.0](LICENSE)
- Documents and validated data: [CC BY-SA 4.0](LICENSE-DOCS.md)
- Third-party models (such as Meta MMS, CC BY-NC 4.0) keep their own licences and are not redistributed here.

## Open decisions

Reference orthography, the choice of the two language referents, and the licence of existing corpora are tracked as [GitHub issues](https://github.com/lautodidakte/ngambay-ai/issues).

## Maintainer

Thierry Nemonguel ([@lautodidakte](https://github.com/lautodidakte)), N'Djamena, Chad. Native Ngambay speaker.

---

## Résumé en français

**Ngambay AI** est une infrastructure linguistique ouverte, détenue et gouvernée par les locuteurs, avec le ngambay (sba, sud du Tchad) comme langue pilote.

**Statut : prototype bêta. Aucune donnée vocale n'a été collectée à ce jour.** Tous les documents sont des brouillons en cours de validation par des locuteurs natifs.

Le dépôt contient une page d'accueil, un formulaire d'enregistrement sur téléphone (qui fonctionne en mode local : les fichiers audio et le manifeste sont téléchargés par la personne, rien n'est envoyé), un protocole de consentement, un protocole de collecte, un schéma de base de données, 100 phrases sources en français pour le premier jeu de test, la liste des sources existantes et une feuille de route.

La base en ligne n'est pas encore branchée : le quota gratuit du compte Supabase est plein. Le code d'envoi est prêt mais désactivé.

Règles : aucune donnée inventée, aucune voix de mineur, aucun clonage de voix, consentement séparé pour chaque usage, aucun corpus externe intégré avant vérification de sa licence, aucun volet commercial. Code sous Apache-2.0, documents et données validées sous CC BY-SA 4.0.

Pour contribuer ou devenir référent, voir [CONTRIBUTING.md](CONTRIBUTING.md).
