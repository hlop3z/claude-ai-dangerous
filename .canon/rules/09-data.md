# Rule 9: Standard formats, one source of truth

**Trigger:** defining a schema, API, identifier, vocabulary, constant, setting, or data table, or using
the project's name, version, or URL.

## Use the global standard

- **Contracts:** JSON Schema for data, OpenAPI for HTTP APIs, AsyncAPI for events.
- **Identifiers:** UUID inside the system. Also store the recognized external one when it exists,
  such as DOI, ORCID, LEI, or Wikidata QID.
- **Codes:** ISO for countries, currencies, dates, and languages. Schema.org for web data.
- Follow a standard fully. A partial copy promises compatibility it doesn't have.
- Departing from a standard is a decision: record it with `.canon/workflows/decide.md`.

## Define each value once

- **Project identity**, such as its name, command, version, and URL, lives in the manifest the
  ecosystem already has, such as `pyproject.toml` or `package.json`. Code reads it from there, also
  inside help text, error messages, and logs. Before you finish, search the source for the name and
  version: any match is a copy to replace. Don't add a second metadata file.
- **Constants** live beside the concept that owns them, not in a global constants file. When several
  areas need one, they import it from its owner.
- **Settings** are only the values that differ between deployments or users. One adapter reads them:
  defaults from one place, then an override for each value, such as an environment variable. It
  rejects bad values at startup and hands the core typed ones. Anything else stays a constant.
- **Secrets** come from the environment or a secret manager. Never commit one, even as an example.
- **Data and content**, such as mappings, presets, SQL, templates, schemas, and prompts, live in a file
  of their own format, not in code. A few short entries can stay inline. When data starts to need
  conditions, write code instead.
- **Copies you can't avoid**, such as a URL in a README, are generated from the source, or a check fails
  when they differ.
