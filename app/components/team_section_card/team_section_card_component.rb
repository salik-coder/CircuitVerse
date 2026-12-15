# frozen_string_literal: true

module TeamSectionCard
  # Renders a single team member card (avatar + name) used by the team
  # sections on the About page.
  #
  # The markup is identical to what the About page rendered inline before, so
  # this migration introduces no visual change. The About page had four
  # near-identical copies of it (core team, mentors, issues triaging team,
  # alumni) which differed only in one `alt` attribute and one extra CSS class.
  # Those differences are preserved through the options below so the rendered
  # output stays identical to the previous inline markup.
  #
  #   <%= render(TeamSectionCard::TeamSectionCardComponent.with_collection(
  #         @cores, footer_class: "team-footer "
  #       )) %>
  #
  # Each member is a hash with `:name`, `:img` and `:link` keys.
  class TeamSectionCardComponent < ViewComponent::Base
    def self.with_collection(members, **options)
      members.map { |member| new(member: member, **options) }
    end

    def initialize(member:, image_alt: nil, card_class: "team-member-container team-link ",
                   footer_class: "team-footer", image_class: "about-contributor-image")
      super()
      @member = member
      @image_alt = image_alt
      @card_class = card_class
      @footer_class = footer_class
      @image_class = image_class
    end

    private

      attr_reader :member, :image_alt, :card_class, :footer_class, :image_class

      def name
        member[:name]
      end

      def image
        member[:img]
      end

      def link
        member[:link]
      end

      def image_options
        options = { class: image_class }
        options[:alt] = image_alt if image_alt.present?
        options
      end
  end
end
