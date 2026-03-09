defmodule SymphonyElixir.IssueUtils do
  @moduledoc """
  Shared utilities for working with Linear issues.
  """

  alias SymphonyElixir.Linear.Issue

  @doc """
  Normalizes an issue state name for comparison by trimming whitespace and
  lowercasing. Returns the normalized state name.
  """
  @spec normalize_issue_state(String.t()) :: String.t()
  def normalize_issue_state(state_name) when is_binary(state_name) do
    state_name
    |> String.trim()
    |> String.downcase()
  end

  @doc """
  Returns a loggable context string for an issue containing its ID and
  human-readable identifier, e.g. `"issue_id=abc issue_identifier=MT-123"`.
  """
  @spec issue_context(Issue.t()) :: String.t()
  def issue_context(%Issue{id: issue_id, identifier: identifier}) do
    "issue_id=#{issue_id} issue_identifier=#{identifier}"
  end
end
