# Changelog

## Not released yet

- The files of the package have the names of Liyana, the new name of the language: `.liy` and `liyana.toml`. A program with the former names can use the package too, with Liyana 0.3.0 or newer.

## 0.1.0 (2026-12-26)

- `Router[T]` with texts, parameters and the rest of a path, and with every type as target.
- It takes the place of `std.router`. The main differences:
  - the target has every type, and not only `Int`;
  - `find` says whether the path or only the method is wrong;
  - a pattern with two parameters of one name is an error;
  - the limit for the number of routes is a parameter and not an environment variable.
