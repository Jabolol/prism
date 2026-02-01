module Prism = struct
  open Lwt.Syntax

  let resolve_ip hostname =
    let* info = Lwt_unix.getaddrinfo hostname "" [ Unix.(AI_FAMILY PF_INET) ] in
    match info with
    | [] -> Lwt.return_error @@ "No IPv4 addresses found for hostname: " ^ hostname
    | addr :: _ ->
      (match addr.ai_addr with
       | Unix.(ADDR_INET (ip, _)) -> Lwt.return_ok @@ Unix.string_of_inet_addr ip
       | _ -> Lwt.return_error @@ "Expected IPv4 address for hostname: " ^ hostname)
  ;;

  let setup_socket hostname port =
    match Ca_certs_nss.authenticator () with
    | Error (`Msg msg) -> Lwt.return_error ("Failed to load CA certificates: " ^ msg)
    | Ok authenticator ->
      (match Tls.Config.client ~authenticator () with
       | Error (`Msg msg) -> Lwt.return_error msg
       | Ok config -> Lwt.map Result.ok @@ Tls_lwt.connect_ext config (hostname, port))
  ;;

  let fetch request ic oc =
    let* () = Lwt_io.write oc request in
    let* () = Lwt_io.flush oc in
    Lwt_result.ok @@ Lwt_io.read ic
  ;;
end
