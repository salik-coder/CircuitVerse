# frozen_string_literal: true

require "rails_helper"

RSpec.describe TeamSectionCard::TeamSectionCardComponent, type: :component do
  let(:member) do
    { name: "Aboobacker MK",
      img: "https://avatars.githubusercontent.com/u/3112976?s=96&v=4",
      link: "https://github.com/tachyons" }
  end

  it "renders the card wrapper, link and name" do
    render_inline(described_class.new(member: member))

    expect(page).to have_css("div.team-member-container.team-link div.team-underline")
    expect(page).to have_link(href: member[:link])
    expect(page).to have_css("p.team-footer", text: member[:name])
  end

  it "opens the member link in a new tab" do
    render_inline(described_class.new(member: member))

    expect(page).to have_css("a[target='_blank'][href='#{member[:link]}']")
  end

  it "renders the member avatar with the default image class and no alt text" do
    render_inline(described_class.new(member: member))

    expect(page).to have_css("img.about-contributor-image[src='#{member[:img]}']")
    expect(page).to have_no_css("img[alt]")
  end

  it "accepts a custom image alt attribute" do
    render_inline(described_class.new(member: member, image_alt: "User Image"))

    expect(page).to have_css("img.about-contributor-image[alt='User Image']")
  end

  it "accepts custom footer and image classes" do
    render_inline(described_class.new(
      member: member, footer_class: "team-footer underline", image_class: "about-contributor-image "
    ))

    expect(page).to have_css("p.team-footer.underline", text: member[:name])
    expect(page).to have_css("img.about-contributor-image")
  end

  it "accepts a custom card class" do
    render_inline(described_class.new(member: member, card_class: "team-member-container team-link highlighted"))

    expect(page).to have_css("div.team-member-container.team-link.highlighted")
  end

  describe ".with_collection" do
    let(:members) do
      [
        { name: "One", img: "https://example.com/one.png", link: "https://example.com/one" },
        { name: "Two", img: "https://example.com/two.png", link: "https://example.com/two" }
      ]
    end

    it "returns one component per member, preserving order" do
      components = described_class.with_collection(members)

      expect(components.size).to eq(2)
      expect(components.map { |component| component.instance_variable_get(:@member) }).to eq(members)
    end

    it "returns an empty array for an empty collection" do
      expect(described_class.with_collection([])).to eq([])
    end

    it "passes the shared options to every component" do
      components = described_class.with_collection(members, image_alt: "User Image")

      expect(components.map { |component| component.instance_variable_get(:@image_alt) })
        .to eq(["User Image", "User Image"])
    end
  end
end
