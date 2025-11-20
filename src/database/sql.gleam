//// This module contains the code to run the sql queries defined in
//// `./src/database/sql`.
//// > 🐿️ This module was generated automatically using v4.6.0 of
//// > the [squirrel package](https://github.com/giacomocavalieri/squirrel).
////

import gleam/dynamic/decode
import gleam/option.{type Option}
import pog

/// Runs the `insert_my_enum` query
/// defined in `./src/database/sql/insert_my_enum.sql`.
///
/// > 🐿️ This function was generated automatically using v4.6.0 of
/// > the [squirrel package](https://github.com/giacomocavalieri/squirrel).
///
pub fn insert_my_enum(
  db: pog.Connection,
  arg_1: SomeEnum,
) -> Result(pog.Returned(Nil), pog.QueryError) {
  let decoder = decode.map(decode.dynamic, fn(_) { Nil })

  "INSERT INTO my_enums(my_enum) VALUES($1);
"
  |> pog.query
  |> pog.parameter(some_enum_encoder(arg_1))
  |> pog.returning(decoder)
  |> pog.execute(db)
}

/// A row you get from running the `list_my_enums` query
/// defined in `./src/database/sql/list_my_enums.sql`.
///
/// > 🐿️ This type definition was generated automatically using v4.6.0 of the
/// > [squirrel package](https://github.com/giacomocavalieri/squirrel).
///
pub type ListMyEnumsRow {
  ListMyEnumsRow(my_enum: Option(SomeEnum))
}

/// Runs the `list_my_enums` query
/// defined in `./src/database/sql/list_my_enums.sql`.
///
/// > 🐿️ This function was generated automatically using v4.6.0 of
/// > the [squirrel package](https://github.com/giacomocavalieri/squirrel).
///
pub fn list_my_enums(
  db: pog.Connection,
) -> Result(pog.Returned(ListMyEnumsRow), pog.QueryError) {
  let decoder = {
    use my_enum <- decode.field(0, decode.optional(some_enum_decoder()))
    decode.success(ListMyEnumsRow(my_enum:))
  }

  "SELECT * FROM my_enums;
"
  |> pog.query
  |> pog.returning(decoder)
  |> pog.execute(db)
}

// --- Enums -------------------------------------------------------------------

/// Corresponds to the Postgres `some_enum` enum.
///
/// > 🐿️ This type definition was generated automatically using v4.6.0 of the
/// > [squirrel package](https://github.com/giacomocavalieri/squirrel).
///
pub type SomeEnum {
  Bar
  Foo
}

fn some_enum_decoder() -> decode.Decoder(SomeEnum) {
  use some_enum <- decode.then(decode.string)
  case some_enum {
    "bar" -> decode.success(Bar)
    "foo" -> decode.success(Foo)
    _ -> decode.failure(Bar, "SomeEnum")
  }
}

fn some_enum_encoder(some_enum) -> pog.Value {
  case some_enum {
    Bar -> "bar"
    Foo -> "foo"
  }
  |> pog.text
}
