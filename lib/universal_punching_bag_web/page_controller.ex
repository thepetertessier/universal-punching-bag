defmodule UniversalPunchingBagWeb.PageController do
  use Phoenix.Controller, formats: [:html]

  @page Path.join(__DIR__, "home.html")
  @external_resource @page
  @html File.read!(@page)

  def home(conn, _params), do: html(conn, @html)
end
