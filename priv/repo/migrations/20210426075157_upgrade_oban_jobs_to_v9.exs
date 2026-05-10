defmodule Plausible.Repo.Migrations.UpdateObanJobsToV9 do
  use Ecto.Migration

  def up do
    Oban.Migrations.up(version: 9, prefix: oban_prefix())
  end

  def down do
    Oban.Migrations.down(version: 9, prefix: oban_prefix())
  end

  defp oban_prefix do
    Application.get_env(:plausible, Oban)[:prefix] || "public"
  end
end
