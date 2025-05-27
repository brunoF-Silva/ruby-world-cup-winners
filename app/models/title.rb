class Title < ApplicationRecord
  belongs_to :country

  VALID_YEARS = [
    1930, 1934, 1938, 1950, 1954, 1958, 1962, 1966, 1970, 1974, 1978, 1982,
    1986, 1990, 1994, 1998, 2002, 2006, 2010, 2014, 2018, 2022
  ].freeze

  VALID_FIFA_CODES = Country::VALID_FIFA_CODES

  DEFAULT_IMAGE_URL = "https://pbs.twimg.com/profile_images/1800424366703857665/cFuM2ynZ_400x400.jpg".freeze

  before_validation :set_default_image_url

  validates :year,
            presence: true,
            inclusion: { in: VALID_YEARS, message: "%{value} is not a valid World Cup year" },
            numericality: { less_than_or_equal_to: 2025, message: "must be 2025 or earlier" }

  validates :host_country,
            presence: true,
            inclusion: { in: VALID_FIFA_CODES, message: "%{value} is not a valid FIFA country code" }

  validates :top_scorer,
            presence: true,
            length: { minimum: 2, maximum: 100 }

  validates :country_id, presence: true

  validates :image_url,
            format: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
            allow_blank: true

  def set_default_image_url
    self.image_url = DEFAULT_IMAGE_URL if image_url.blank?
  end
end
