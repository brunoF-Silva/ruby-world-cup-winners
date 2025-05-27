class Country < ApplicationRecord
  has_many :titles, dependent: :destroy

  VALID_FIFA_CODES = %w[
    ARG AUS BEL BRA CAN CHI CHN COL CRC CRO CMR CZE DEN ECU ENG ESP FRA GER GHA GRE HON IRN
    ISL ITA JAP KOR MAR MEX NED NGA PAN POL POR QAT ROU RUS KSA SEN SRB SUI SWE TUN URU USA WAL
  ].freeze

  VALID_CONTINENTS = %w[
    Africa Asia Europe North_America South_America Oceania
  ].freeze

  DEFAULT_IMAGE_URL = "https://pbs.twimg.com/profile_images/1800424366703857665/cFuM2ynZ_400x400.jpg".freeze

  # VALIDATIONS
  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 100 }

  validates :fifa_code,
            presence: true,
            uniqueness: true,
            inclusion: { in: VALID_FIFA_CODES, message: "%{value} is not a valid FIFA country code" }

  validates :continent,
            presence: true,
            inclusion: { in: VALID_CONTINENTS, message: "%{value} is not a recognized continent" }

  validates :image_url,
            format: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
            allow_blank: true

  # CALLBACKS
  before_validation :upcase_fifa_code
  before_save :set_default_image_url

  private

  def upcase_fifa_code
    self.fifa_code = fifa_code.to_s.upcase if fifa_code.present?
  end

  def set_default_image_url
    self.image_url = DEFAULT_IMAGE_URL if image_url.blank?
  end
end
