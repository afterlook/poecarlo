defmodule Mix.Tasks.PoeData do
  # Use the Mix.Task behaviour
  use Mix.Task

  # A short description displayed when running `mix help`
  @shortdoc "A simple custom Mix task that greets the world."

  # The documentation displayed when running `mix help poe_data`
  @moduledoc """
  This task is used for demonstrating a custom mix task.

  ## Examples
      mix poe_data
  """

  def run(_args) do
    project_root = File.cwd!()
    pull_poe_data_script = Path.join([project_root, "hack", "pull-poe-data.sh"])

    {output, err_code} = System.cmd(pull_poe_data_script, [])

    case err_code do
      0 ->
        :ok

      _ ->
        IO.puts("Failed to pull poe data exit code #{err_code}: #{output}")
    end
  end
end
