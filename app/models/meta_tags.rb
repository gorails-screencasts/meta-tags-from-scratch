class MetaTags
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :title, default: "App Name"
  attribute :description, default: "App description"

  def assign_from(record)
    assign_attributes(record.to_meta_tags)
  end

  def render_in(view_context)
    view_context.render inline: <<~CONTENT, locals: attributes.symbolize_keys
      <%= tag.title title %>
      <%= tag.meta name: :description, content: description %>
    CONTENT
  end
end
