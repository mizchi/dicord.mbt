///|
test "resolve channel id" {
  debug_inspect(
    @cfw.resolve_channel_id(Some("query"), Some("env")),
    content="Some(\"query\")",
  )
  debug_inspect(
    @cfw.resolve_channel_id(None, Some("env")),
    content="Some(\"env\")",
  )
  debug_inspect(@cfw.resolve_channel_id(None, None), content="None")
}

///|
test "resolve content" {
  inspect(@cfw.resolve_content(Some("hello")), content="hello")
  inspect(@cfw.resolve_content(None), content="hello from discord")
}

///|
test "build message body" {
  inspect(
    @cfw.build_message_body("ping").stringify(),
    content="{\"content\":\"ping\"}",
  )
}
