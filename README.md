# prism

> [!WARNING]
> `prism` is a work in progress and may have breaking changes.

RFC 6455 compliant WebSocket client for OCaml.

# usage

Clone the repo:

```sh
git clone https://github.com/Jabolol/prism.git .
```

Install the dependencies. You'll need to have [`ocaml`](https://ocaml.org/) and
[`dune`](https://dune.build/) installed.

```sh
opam install . --deps-only
```

Perform a sample HTTP request:

```sh
dune exec prism -- --host echo.websocket.org --port 443
```
