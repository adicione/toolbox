require "test_helper"

class ToolboxValidationFeedbackComponentTest < ActionView::TestCase
  include ViewComponent::TestHelpers

  class ExampleForm
    include ActiveModel::Model

    attr_accessor :name
    validates :name, presence: true
  end

  test "renders nothing without a record or without validation errors" do
    [ nil, ExampleForm.new(name: "Válido") ].each do |record|
      render_inline Toolbox::ValidationFeedbackComponent.new(record: record)
      assert_no_selector '[role="alert"]'
      assert_empty rendered_content
    end
  end

  test "shows model errors using a Superstyles alert with an accessible title" do
    record = ExampleForm.new
    record.valid?
    render_inline Toolbox::ValidationFeedbackComponent.new(record: record)

    assert_selector '.card.card-danger[role="alert"][aria-atomic="true"]'
    title_id = page.find('[role="alert"]')["aria-labelledby"]
    assert_selector "h4##{ title_id }", text: "Attention!"
    assert_selector "li", text: record.errors.full_messages.sole
  end

  test "accepts generic nested attributes and base errors without resolving model classes" do
    record = ExampleForm.new
    record.errors.add(:"entity.contacts.content", "inválido")
    record.errors.add(:base, "Confira os dados")

    render_inline Toolbox::ValidationFeedbackComponent.new(record: record)

    assert_selector "li", count: 2
    record.errors.full_messages.each { |message| assert_selector "li", text: message }
  end

  test "escapes error messages and custom titles instead of interpreting HTML" do
    record = ExampleForm.new
    record.errors.add(:base, "<script>alert('erro')</script>")
    render_inline Toolbox::ValidationFeedbackComponent.new(record: record, title: "<img src=x onerror=alert(1)>")

    assert_selector "li", text: "<script>alert('erro')</script>"
    assert_no_selector "script, img"
    assert_includes rendered_content, "&lt;script&gt;"
  end

  test "uses translated or explicit titles and supports multiple forms for the same record" do
    record = ExampleForm.new
    record.valid?

    I18n.with_locale(:"pt-BR") do
      render_inline Toolbox::ValidationFeedbackComponent.new(record: record)
      assert_selector "h4", text: "Atenção!"
    end

    render_inline Toolbox::ValidationFeedbackComponent.new(record: record, title: "Confira os dados", id: "registration_errors")
    assert_selector '#registration_errors[aria-labelledby="registration_errors_title"]'
    assert_selector "#registration_errors_title", text: "Confira os dados"
  end
end
