///|
test "new_rest_client" {
  let rest = @discord.new_rest_client(token="abc")
  let prepared = rest.prepare_request(
    @discord.request_method_get(),
    "/users/@me",
    @discord.request_options(),
  )
  inspect(prepared.url, content="https://discord.com/api/v10/users/@me")
  debug_inspect(
    prepared.headers.get("Authorization"),
    content="Some(\"Bot abc\")",
  )
}

///|
test "new_api" {
  let api = @discord.new_api(@discord.new_rest_client())
  inspect(api.channels.rest.options.api, content="https://discord.com/api/v10")
}
