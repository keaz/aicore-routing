# Changelog

## 0.1.0 (not released)

- `Router[T]` with texts, parameters and the rest of a path, and with every type as target.
- It takes the place of `std.router`. The main differences:
  - the target has every type, and not only `Int`;
  - `find` says whether the path or only the method is wrong;
  - a pattern with two parameters of one name is an error;
  - the limit for the number of routes is a parameter and not an environment variable.
