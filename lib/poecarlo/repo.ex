defmodule Poecarlo.Repo do
  use Ecto.Repo,
    otp_app: :poecarlo,
    adapter: Ecto.Adapters.SQLite3
end
