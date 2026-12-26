# tool-integrations Specification

## Purpose
Keep the canon complete on its own, with each optional tool connected through one independent integration.
## Requirements
### Requirement: Standalone core
The core MUST define every stage, its required output, and default record locations without
depending on or naming an optional tool.

#### Scenario: No optional tool installed
- **WHEN** a project installs only the core
- **THEN** every stage has a defined output and a location to record it

#### Scenario: Tool name enters the core
- **WHEN** a core file names an optional tool
- **THEN** the core check fails and reports the file and line

### Requirement: Independent integrations
Each integration MUST describe one tool only and MUST NOT name another integration.

#### Scenario: One integration names another
- **WHEN** an integration's files mention a different integration's tool
- **THEN** the core check fails and reports the file and line

### Requirement: Single owner of records
At most one integration MUST own where designs and tasks are recorded, and every other integration
MUST write to the locations in effect.

#### Scenario: Records and methods integrations are both installed
- **WHEN** both kinds of integration are installed
- **THEN** a change has one design and one task list, in the records owner's locations

#### Scenario: Only a methods integration is installed
- **WHEN** no integration owns records
- **THEN** designs and tasks go to the core's default locations

### Requirement: Selective installation
The installer MUST add only the integrations the user asks for.

#### Scenario: Default installation
- **WHEN** the user installs without naming an integration
- **THEN** only the core is added

#### Scenario: Unknown integration
- **WHEN** the user names an integration that does not exist
- **THEN** the installer fails before writing anything to the project

### Requirement: Safe update
An update MUST refresh the core and the installed integrations, and MUST keep project-owned files.

#### Scenario: Update with one integration installed
- **WHEN** a project with one integration is updated
- **THEN** the core and that integration are refreshed, and no other integration is added

#### Scenario: Project-owned files were edited
- **WHEN** a project has edited its validation commands or its own instructions
- **THEN** the update leaves those edits unchanged

#### Scenario: Records exist without their integration
- **WHEN** an update finds a tool's records but not its integration
- **THEN** it prints the command that adds the integration


#### Scenario: Project has files the toolkit retired
- **WHEN** an update finds files that an earlier toolkit version installed and this one dropped
- **THEN** it names each file as safe to delete, and does not delete it
