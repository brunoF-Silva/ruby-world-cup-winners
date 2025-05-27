require "application_system_test_case"

class TitlesTest < ApplicationSystemTestCase
  setup do
    @title = titles(:one)
  end

  test "visiting the index" do
    visit titles_url
    assert_selector "h1", text: "Titles"
  end

  test "should create title" do
    visit titles_url
    click_on "New title"

    fill_in "Country", with: @title.country_id
    fill_in "Host country", with: @title.host_country
    fill_in "Top scorer", with: @title.top_scorer
    fill_in "Year", with: @title.year
    click_on "Create Title"

    assert_text "Title was successfully created"
    click_on "Back"
  end

  test "should update Title" do
    visit title_url(@title)
    click_on "Edit this title", match: :first

    fill_in "Country", with: @title.country_id
    fill_in "Host country", with: @title.host_country
    fill_in "Top scorer", with: @title.top_scorer
    fill_in "Year", with: @title.year
    click_on "Update Title"

    assert_text "Title was successfully updated"
    click_on "Back"
  end

  test "should destroy Title" do
    visit title_url(@title)
    click_on "Destroy this title", match: :first

    assert_text "Title was successfully destroyed"
  end
end
