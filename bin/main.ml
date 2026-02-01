open Prism
open Cmdliner
open Lwt.Syntax

let hostname =
  let doc = "Hostname to connect to" in
  Arg.(value & opt string "echo.websocket.org" & info [ "h"; "host" ] ~doc ~docv:"HOST")
;;

let port =
  let doc = "Port number" in
  Arg.(value & opt int 443 & info [ "p"; "port" ] ~doc ~docv:"PORT")
;;

let make_request hostname ic oc =
  let request =
    Printf.sprintf "GET / HTTP/1.1\r\nHost: %s\r\nConnection: close\r\n\r\n" hostname
  in
  let* result = Prism.fetch request ic oc in
  match result with
  | Error err -> Lwt_io.eprintf "fetch: %s\n" err
  | Ok response -> Lwt_io.printf "%s\n" response
;;

let main hostname port =
  let* result = Prism.setup_socket hostname port in
  match result with
  | Error err -> Lwt_io.eprintf ">> setup_socket: %s\n" err
  | Ok (ic, oc) -> make_request hostname ic oc
;;

let run hostname port = Lwt_main.run @@ main hostname port

let () =
  let cmd = Cmd.v (Cmd.info "ws") Term.(const run $ hostname $ port) in
  exit (Cmd.eval cmd)
;;
