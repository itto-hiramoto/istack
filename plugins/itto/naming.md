## Naming

A reader should know from a name alone what it holds or does, and not mistake it for
anything near it. This applies to every name you add or change: variables, parameters,
functions, types and their fields, fields in config and data files, CLI options.

**Follow the project first.** Name the same kind of thing the same way everywhere. Where
the project already has a pattern, including its letter case (`is_estimated` or
`isEstimated`), use it even if it differs from the rules below. If an existing name
follows neither the project's pattern nor these rules, tell the user instead of renaming
it unasked.

**Say what it holds or does.**

- A boolean reads as a yes/no question, in the positive: `is_estimated`, `should_stop`,
  `can_seek`, not `estimated`, `stop` or `cannot_seek`.
- A quantity says which measure it is and its unit: `blur_radius_px`, not `blur`, which
  could also be a diameter. Within a config or data file, put the unit on every
  quantity, or on none and state it once for the whole file.
- A path says what it points to: `output_dir` for a directory, `config_file` for a file.
- A list or other collection is plural, a single item singular: `floors`, `floor`.
- A value calculated to be put into a field has the name and unit of that field, so that
  it can be copied in as is.
- A function that changes something starts with a verb for the change: `sort_floors`.
- A function that only returns a value is named for that value: `floor_count`, or
  `get_floor_count` where the language or project does so. If it sends a request or does
  a heavy calculation, a verb says so: `fetch_rates` or `compute_rates`, not `get_rates`.

**Make it as short as its scope allows.**

- The wider the scope, the more the name says: `i` in a loop of a few lines,
  `building_count` in a long function or a whole file.
- Shorten by dropping words, not letters: `customer_id`, not `cstmr_id`. Use only
  abbreviations that people outside the project know, such as `id` and `url`.
- Leave out what the context already says: `Project.name`, not `Project.project_name`.
- Leave out the type: `name`, not `name_string`, unless the same value is there in two
  types: `age_text` and the parsed `age`.

**Tell similar things apart at a glance.** This comes before keeping names short.

- When the same kind of value exists for several things in one scope, every name says
  which thing it belongs to, with the difference first: `input_width_px` and
  `output_width_px`, with no bare `width_px` beside them.
- One word has one meaning in a project. If `radius` could be the curvature or the
  aperture, write `curvature_radius_mm` and `aperture_radius_mm`.
