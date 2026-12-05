let

  user-narlyx = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKTun89j+M9wpS4WkXDgUwTgz6cWj8oSl8Qy6TQhXOyt";

  server-achilles = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP/4E5ikS7v1uSsiEFO0eCAXJgC94xDq/3yCZS0kQ33s";
  server-artemis = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEly9AGqbyq1ZISR8VjrF90cEic+13UFmkjY4I5rIw7c";
  server-apollo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPM2YJ60FETqJ+XVudZ82iz2G7Ps/f0yDBxwAm4mkGRq";

in {

  "pocket_id_key.age".publicKeys = [ user-narlyx server-artemis ];
  "pocket_id_api.age".publicKeys = [ user-narlyx server-artemis ];
  "paperless_env.age".publicKeys = [ user-narlyx server-achilles ];
  "mydia_secret.age".publicKeys = [ user-narlyx server-apollo ];

}
