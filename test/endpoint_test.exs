defmodule UniversalPunchingBagWeb.EndpointTest do
  use ExUnit.Case, async: true

  import Phoenix.ConnTest

  @endpoint UniversalPunchingBagWeb.Endpoint

  test "returns 404 for a missing path" do
    conn = get(build_conn(), "/missing")
    assert response(conn, 404) == "Not Found"
  end
end
