open Opium

let handler _req =
  Response.of_plain_text "Bienvenue sur l'API Marina" |> Lwt.return

let _ =
  App.empty
  |> App.get "/" handler
  |> App.run_command
