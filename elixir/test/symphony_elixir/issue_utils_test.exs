defmodule SymphonyElixir.IssueUtilsTest do
  use ExUnit.Case, async: true

  alias SymphonyElixir.IssueUtils
  alias SymphonyElixir.Linear.Issue

  describe "normalize_issue_state/1" do
    test "lowercases the state name" do
      assert IssueUtils.normalize_issue_state("In Progress") == "in progress"
    end

    test "trims leading and trailing whitespace" do
      assert IssueUtils.normalize_issue_state("  Todo  ") == "todo"
    end

    test "lowercases and trims in combination" do
      assert IssueUtils.normalize_issue_state("  In Progress  ") == "in progress"
    end

    test "returns an already-normalized state unchanged" do
      assert IssueUtils.normalize_issue_state("done") == "done"
    end

    test "handles an empty string" do
      assert IssueUtils.normalize_issue_state("") == ""
    end
  end

  describe "issue_context/1" do
    test "formats issue context with id and identifier" do
      issue = %Issue{id: "abc-123", identifier: "MT-42", title: "Some task"}
      assert IssueUtils.issue_context(issue) == "issue_id=abc-123 issue_identifier=MT-42"
    end

    test "formats context when id is a UUID string" do
      issue = %Issue{id: "550e8400-e29b-41d4-a716-446655440000", identifier: "ENG-7"}
      assert IssueUtils.issue_context(issue) == "issue_id=550e8400-e29b-41d4-a716-446655440000 issue_identifier=ENG-7"
    end
  end
end
