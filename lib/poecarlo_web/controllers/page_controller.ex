defmodule PoecarloWeb.PageController do
  use PoecarloWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
