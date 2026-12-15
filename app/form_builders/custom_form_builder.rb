
class CustomFormBuilder < ActionView::Helpers::FormBuilder

  def custom_text_field(attribute)
    @template.content_tag(:div, class: "form-group") do
      @template.concat label(attribute)

      @template.concat text_field(
        attribute,
        class: "form-control"
      )
    end
  end

  def custom_number_field(attribute)
    @template.content_tag(:div, class: "form-group") do
      @template.concat label(attribute)

      @template.concat number_field(
        attribute,
        class: "form-control"
      )
    end
  end

end
