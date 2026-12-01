///|
#warnings("-0027")
#derive(Show, Eq)
pub enum RequestMethod {
  MethodGet
  MethodPost
  MethodPut
  MethodPatch
  MethodDelete
}

///|
pub fn request_method_get() -> RequestMethod {
  MethodGet
}

///|
#warnings("-0027")
#derive(Show, Eq)
pub enum AuthMode {
  UseClientToken
  UseToken(String)
  SkipAuth
}

///|
pub fn auth_mode_token(token : String) -> AuthMode {
  UseToken(token)
}

///|
#warnings("-0027")
#derive(Show, Eq)
pub enum RestError {
  Network(String)
  ApiError(Int32, String)
  DecodeError(String)
}

///|
pub struct RequestOptions {
  auth_mode : AuthMode
  body : Json?
  query : Array[(String, String)]
  headers : Map[String, String]
}

///|
pub fn request_options(
  auth_mode~ : AuthMode = UseClientToken,
  body? : Json,
  query~ : Array[(String, String)] = [],
  headers~ : Map[String, String] = {},
) -> RequestOptions {
  { auth_mode, body, query, headers, }
}

///|
pub(all) struct FetchResponse {
  ok : Bool
  status : Int32
  content_type : String?
  body : String
}

///|
pub(all) struct PreparedRequest {
  meth : RequestMethod
  url : String
  headers : Map[String, String]
  body : String?
}
