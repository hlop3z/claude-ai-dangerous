# Rule 9: Standard formats, one source of truth

**Trigger:** defining a schema, API, identifier, vocabulary, constant, or config value.

## Use the global standard

- **Contracts:** JSON Schema for data, OpenAPI for HTTP APIs, AsyncAPI for events.
- **Identifiers:** UUID inside the system. Also store the recognized external one when it exists,
  such as DOI, ORCID, LEI, or Wikidata QID.
- **Codes:** ISO for countries, currencies, dates, and languages. Schema.org for web data.
- Follow a standard fully. A partial copy promises compatibility it doesn't have.
- Departing from a standard is a decision: record it with `.canon/workflows/decide.md`.

## Define each value once

- **Constants** live beside the concept that owns them, not in a global constants file.
- **Config** lives in one external file, read by one adapter that hands the core typed values.
- **Secrets** come from the environment or a secret manager. Never commit one, even as an example.
- **Content with its own format**, such as SQL, templates, schemas, and prompts, lives in a file
  of that format, not in a string. Short one-line literals can stay inline.
