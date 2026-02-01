(lang dune 3.20)

(name prism)

(generate_opam_files true)

(source
 (github Jabolol/prism))

(authors "Javier R <javier.rios-urbano@epitech.eu>")

(maintainers "Javier R <javier.rios-urbano@epitech.eu>")

(license MIT)

(package
 (name prism)
 (synopsis "RFC 6455 compliant WebSocket client for OCaml")
 (description
  "An implementation of a WebSocket client following the RFC 6455 specification")
 (depends ocaml dune lwt tls-lwt cmdliner ca-certs-nss)
 (tags
  ("websocket" "client")))
