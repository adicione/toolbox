module Toolbox
  class ValidationFeedbackComponent < ViewComponent::Base
    def initialize(record:, title: nil, id: nil)
      @record = record
      @title = title
      @id = id
    end

    def render?
      @record.present? && @record.errors.any?
    end

    private

    def component_id
      @id.presence || helpers.dom_id(@record, :validation_feedback)
    end

    def title
      @title || I18n.t("toolbox.validation_feedback.title")
    end

    def messages
      @record.errors.full_messages
    end
  end
end
