# Routing for Liyana

Finds the target for the method and the path of a request. This is a package for the programming language [Liyana](https://github.com/keaz/aicore).

**Status:** before version 1.0, a new minor version can change the public functions.

## Use it

```toml
[dependencies]
routing = { git = "https://github.com/keaz/aicore-routing", tag = "v0.1.0" }
```

The target of a route can have every type: a variant of an enum, a number or a function.

```liyana
let mut routes: Router[Page] = routing.new_router();
routes.add("GET", "/notes", List())?;
routes.add("GET", "/notes/:id", Show())?;
routes.add("*", "/files/*", Files())?;

match routes.find("GET", "/notes/7") {
    Matched(page, params) => ...,          // params.get("id") is Some("7")
    WrongMethod(allowed) => ...,           // the status 405, and the header `allow`
    NoRoute => ...,                        // the status 404
}
```

[`examples/notes.liy`](examples/notes.liy) is a complete program.

## Patterns

- A pattern begins with `/`. Its parts are texts, `:name` for one part with every text, and `*` at the end for the rest of the path.
- Empty parts do not count: `/a//b/` is `/a/b`.
- The method `*` is every method.
- The routes are tried in the order in which they came. The first one that fits wins.
- The order in the program cannot hide a route. `add` gives `Hidden` when an earlier route matches requests of the new one and is less exact: `/notes/:id` cannot come before `/notes/new`. A text is more exact than `:name`, `:name` is more exact than `*`, and the first part that differs decides.
- A pattern with two parameters of one name is an error, and so is a method that is not valid. After an error the router is as before.
- `new_router_with_limit(most)` makes a router with at most `most` routes.
- The router does not change the path. A `%2F` stays as it is, and `..` has no meaning.

The package does not know HTTP. It works with the package [http](https://github.com/keaz/aicore-http), and with every other source of a method and a path.

## Rules

- The package is written in Liyana. It has no intrinsic function and no C code.
- It has tests and examples. `./ci.sh` runs all checks.
- When it needs something that only the compiler or `std` can give, the general feature gets an issue in the compiler repository.

## License

Apache License 2.0 ([LICENSE-APACHE](LICENSE-APACHE)) or MIT license ([LICENSE-MIT](LICENSE-MIT)), as you choose.
