# jaisharma.co.uk

My professional site and CV.

## Setup

Install Ruby with `mise` (or any `.tool-versions` manager), then `bundle install`.

## Running

- `./run`: build, serve on http://localhost:8000, rebuild on change
- `./run generate`: build the production site into `www/`
- `./run serve`: serve `www/` only
- `bundle exec rubocop`: lint

## Structure

- `site.yml`: contact info, links, CV content and dev server port
- `public/`: copied as-is into `www/` (css, favicon)
- `src/`: `website.rb` (build + serve), `pages.rb` (the page list), `pages/` and `components/` (Phlex)
- `www/`: build output, not committed
