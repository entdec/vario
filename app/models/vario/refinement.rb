# frozen_string_literal: true

module Vario
  # A more specific value of a setting: its value applies when its conditions
  # (Vario::Conditions) are met, the first enabled one by position
  class Refinement < ApplicationRecord
    belongs_to :setting, inverse_of: :refinements

    positioned on: :setting

    before_validation :serialize_value

    delegate :definition, to: :setting, allow_nil: true

    # Set by the page when all of the conditions sent were left empty (no
    # variable chosen): they are dropped, which would leave a refinement that
    # always applies. One sent without conditions does so on purpose
    attr_accessor :blank_conditions

    validate :validate_blank_conditions
    validate :validate_rule_values

    # Its value, as the setting's type
    def value
      definition ? definition.read(self[:value]) { setting.settable } : self[:value]
    end

    # Its conditions, read once
    def rules
      @rules = nil unless @rules_for.equal?(conditions)
      @rules_for = conditions
      @rules ||= Conditions.new(conditions)
    end

    # A record is its id (the jsonb column would take it as JSON)
    def value=(value)
      super(value.is_a?(ActiveRecord::Base) ? value.id : value)
    end

    private

    def validate_blank_conditions
      errors.add(:conditions, I18n.t('vario.pages.refinements.blank_conditions')) if blank_conditions
    end

    # A rule compares with a value, except is empty and isn't empty: a value
    # left empty would compare with nothing
    def validate_rule_values
      missing = rules.rules.any? do |rule|
        next false if Conditions::WITHOUT_VALUE.include?(rule.operator)

        rule.value.blank? || (rule.operator == 'between' && rule.value_to.blank?)
      end
      errors.add(:conditions, I18n.t('vario.pages.refinements.blank_values')) if missing
    end

    def serialize_value
      self[:value] = definition.serialize(self[:value]) if definition
    end
  end
end
