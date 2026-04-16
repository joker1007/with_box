json.extract! post, :id, :title, :body, :published, :created_at, :updated_at
json.url b_post_url(post, format: :json)
