## Naming fields, options and identifiers

Apply these whenever adding or renaming a field in a config/data file, a CLI option
or a public identifier, and check every existing name in the same file against them.

Consistency comes first: the same kind of thing is named the same way everywhere in
the project. The patterns below are the defaults; if the project already follows a
different pattern for a kind of name, follow that one everywhere rather than mixing.

- **Booleans read as a yes/no question**: start with a verb such as `is_`, `has_`,
  `can_`, `should_`. Never a bare noun (`stop`) or adjective (`estimated`).
- **Quantities with a unit carry the unit as a suffix**: `_mm`, `_m`, `_deg`, `_px`.
  Either every quantity in a file has one or the file's unit is fixed by its format;
  never a mix.
- **Say which measure it is** when it could be read two ways: `_diameter_` or
  `_radius_`, not just `blur`.
- **One word, one meaning** within a project: if two fields would share a word for
  different things (curvature radius and aperture radius), qualify at least one of them.
- **Paths say what they point to**: `_dir` for a directory; `file` or `_file` for a file.
- **A formula's result uses the name and unit of the field it fills**, so the value can
  be copied in as is.
