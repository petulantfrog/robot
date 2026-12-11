---
name: find-keyword
description: 'Find existing microsite Robot Framework keywords before writing a new one. Decides reuse, extend, combine or new and returns candidates plus suggested amendments. Never edits files.'
argument-hint: 'Describe the behaviour you need, e.g. "delete a contact list by name over the API"'
---

Repository-local skill.

# Find a keyword

Finds keywords that already do, or nearly do, a job. Recommends **reuse**, **extend**, **combine** or **new**, and says where a new keyword goes.

**This skill writes nothing.** Do not create, edit or delete any file. Show every amendment as proposed code in the answer; the author applies it.

## 0. Check RobotCode is available

From the repository root:

```
robotcode --version
```

If this fails, stop. Ask the user to install the RobotCode CLI into the Python environment the tests use, then run the skill again:

```
pip install "robotcode[runner]"
```

Do not install it yourself.

## 1. Pin down the behaviour

Restate the need in one sentence: the action, the object, and the layer (UI, API, setup, teardown, validation). If the request covers several behaviours, search for each one separately. If the behaviour or layer is unclear, ask before searching.

## 2. Search

Do not expose or inspect credentials while searching. Read only keyword names,
documentation, arguments, and call sites. Environment variables and API keys
belong in setup resources and must not be added to keyword-search results.

Build search terms from the nouns and the verbs, with verb synonyms: create/add, delete/remove/clean up, get/fetch, check/validate/verify, open/go to/load, wait.

1. **Repository keywords.** Workspace search (case-insensitive) for each term in `**/*.resource`, `**/*.robot` and `**/*.py`. Keyword definitions are the unindented lines under `*** Keywords ***`; in Python, include `@keyword` definitions and public functions/methods exposed by Robot Framework's automatic keyword discovery. Also match `[Documentation]` text and Python docstrings, because names vary.
2. **Confirm with RobotCode.** For each `.resource` file with a hit:

   ```
   robotcode doc keywords <path/to/file> <term>
   robotcode doc keyword <path/to/file> "<Keyword Name>"
   ```

   `list` matches keyword names only. `show` gives the arguments and documentation. For keywords defined in a `.robot` file, read the file.
3. **Imported libraries.** Check the libraries the area already imports for a keyword that does the job:

   ```
   robotcode doc keywords <LibraryName> <term>
   ```

Stop when new terms return no new candidates. Report up to five of the best candidates.

## 3. Read each candidate

Open the file at the keyword's line and read the whole keyword, not just its name. Note:

* what it does and what it asserts;
* its arguments and defaults, what it returns, and any variables it sets and at what scope;
* its call sites. Workspace search for the keyword name in `**/*.robot` and `**/*.resource`, or use RobotCode's "Find All References" in the editor. Robot Framework names ignore case, spaces and underscores, so also search the underscore form where the repository uses it.

## 4. Decide

Prefer reuse, then extend, then combine, then new.

| Finding | Decision | Suggest |
|---|---|---|
| A keyword does exactly the job | **Reuse** | The call with named arguments, and the appropriate import if the calling file lacks it: `Resource` for a resource file, or `Library` for a Python or installed library |
| A keyword nearly does the job | **Extend** | The amended keyword and every call site to update in the same change. Add an argument only if a caller uses it, with `${None}` as the "not supplied" default. Keep to five arguments or fewer |
| Two or more keywords together do the job | **Combine** | The sequence of calls. No wrapper keyword that adds nothing, unless the same sequence of three or more steps would then appear in two places |
| Nothing fits | **New** | A draft keyword, placed using step 5 |

* Never suggest a near-copy of an existing keyword. Duplicated behaviour is a review defect.
* If an extension changes behaviour for existing callers, say so and list them.
* If two existing keywords already duplicate each other, report it as a finding. Don't fix it.

## 5. Place a new keyword

Place it by how widely it will be reused. Map each row to the path named in the repository's instruction files (`.github/copilot-instructions.md` and `.github/instructions/**`). If they name no path for the case, ask; don't guess.

| Reused by | Lives in |
|---|---|
| One file | That file's own `*** Keywords ***` section, or inline the steps if short and single-job |
| One feature area | That area's `*_Actions.resource` (UI) or that area's API resource |
| Setup or cleanup for one suite | That suite's `*_Setup.resource` / `*_Teardown.resource` |
| Shared UI behaviour | The repository's shared navigation resource |
| Login | The repository's login resource |
| Browser and window utilities | The repository's browser utilities resource |
| Validation helpers | The repository's validation resource |
| API response handling | The repository's API response validation resource |

* `*_Components.resource` files hold selectors only, never keywords.
* Follow the layering in the instruction files. A keyword must not depend on a layer above its own.
* Check the proposed name is unique: workspace search for it in `**/*.resource`, `**/*.robot` and `**/*.py`.

## 6. Report

Use this shape. Link every candidate and call site to its file and line.

```
**Need:** <one sentence>

**Candidates**
| Keyword | Location | Arguments | What it does | Fit |
|---|---|---|---|---|
| <name> | [<file>](<path>#L<line>) | <args> | <summary> | exact / near / partial / none |

**Decision:** Reuse | Extend | Combine | New - <one-line reason>

**Suggested amendment (not applied)**
<code: the call, the amended keyword, or the new keyword>

**Call sites to update** (Extend only)
- [<file>](<path>#L<line>)

**Placement** (New only): <path> - <row of the step 5 table>

**For the PR description** (Extend or New in a shared layer): keywords considered and why each didn't fit.

**Open questions:** <anything unverified, or that the author must supply>
```

Suggested code follows the repository's instruction files for formatting, naming and documentation. Never invent selectors, endpoints or error messages: ask, or mark a placeholder and list it under open questions.
