defmodule Plausible.Repo.Migrations.AddObanJobsTable do
  use Ecto.Migration

  def up do
    Oban.Migrations.up(prefix: oban_prefix())
  end

  def down do
    Oban.Migrations.down(version: 1, prefix: oban_prefix())
  end

  defp oban_prefix do
    Application.get_env(:plausible, Oban)[:prefix] || "public"
  end
end
