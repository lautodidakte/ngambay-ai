# Contributing to Ngambay AI

Thank you for your interest. The project is at **beta / Phase 0**: no voice data has been collected yet, and every document is a draft. The most useful help right now comes from Ngambay speakers.

*Résumé en français en bas de page.*

## Ways to help

### 1. Become a contributor (speaker)

- You must be **18 or older** and speak Ngambay (any variety).
- Read the [consent protocol](docs/consent-protocol-v0.md) and the [collection protocol](docs/collection-protocol.md).
- Open the [collection form](https://lautodidakte.github.io/ngambay-ai/collect/) on your phone, tick the consents you choose, and record a few sentences.
- In the current local mode, the form gives you a `.zip` file. Do not post it publicly. Send it to the maintainer by the channel agreed with the language referents.

### 2. Become a language referent

The pilot needs **two bilingual referents** (French and Ngambay). A referent:

- reviews recordings and texts (accept, correct, reject),
- helps decide the reference orthography,
- checks that test sentences fit Ngambay life and culture,
- writes and checks the consent text in Ngambay.

To apply, open an issue titled "Referent application" or comment on the [referents issue](https://github.com/lautodidakte/ngambay-ai/issues). Say which variety you speak and your experience with reading and writing Ngambay. Do not post your phone number or address publicly.

### 3. Review the documents

Comment on the drafts in `docs/` through issues or pull requests. Corrections to the French source prompts in `docs/test-sentences.md` are welcome.

### 4. Code

- Code is under Apache-2.0. By submitting code you agree to license it under Apache-2.0.
- Keep the collection form a single static page with no build step, so it works on low-end phones and slow connections.
- **Never commit a secret key.** Only a public anon / publishable key may appear in client code, and only with the insert-only RLS policies in `docs/data-schema.sql`.

## Rules for all contributions

- **No invented data**: no machine-generated Ngambay text or audio presented as human, no fake contributors, no unmeasured quality figures.
- **No minors' voices. No voice cloning.**
- **No external corpus** copied into the repository before its licence is checked. Add a link to `docs/sources.md` instead.
- Synthetic data, if any, must always be labelled as synthetic.
- Be respectful of all Ngambay varieties. Choosing a reference spelling must not erase the others.

## Licences

Code: Apache-2.0. Documents and validated data: CC BY-SA 4.0.

---

## En français

Le projet en est au stade bêta : aucune donnée vocale n'a encore été collectée. Vous pouvez aider de trois façons :

- **Contributeur** (18 ans ou plus, locuteur du ngambay) : lire le protocole de consentement, puis enregistrer quelques phrases avec le formulaire sur téléphone. Le fichier .zip obtenu ne se publie pas ; il s'envoie au responsable par le canal convenu avec les référents.
- **Référent linguistique** : le pilote cherche deux référents bilingues français-ngambay pour valider les enregistrements, choisir l'orthographe de référence et rédiger le consentement en ngambay. Candidature par une « issue » GitHub, sans publier de coordonnées personnelles.
- **Relecture** des documents du dossier `docs/`.

Règles : aucune donnée inventée, aucune voix de mineur, aucun clonage de voix, aucun corpus externe copié avant vérification de sa licence.
