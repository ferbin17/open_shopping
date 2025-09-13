# Use official Ruby image
FROM ruby:3.3.0

# Install system dependencies and Node.js + Yarn
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libpq-dev \
  nodejs \
  yarn \
  git \
  curl \
  && rm -rf /var/lib/apt/lists/*

# Set working directory in container
WORKDIR /app

# Copy Gemfiles for caching gem install step
COPY Gemfile Gemfile.lock ./

COPY promotion_manager ./promotion_manager

# Install bundler and gems
RUN gem install bundler -v 2.6.9
RUN bundle install --jobs 4 --retry 3

# Copy entire app including mountable engine
COPY . .

# Install JavaScript dependencies (if used)
# RUN yarn install --check-files

# Copy and set entrypoint script
COPY entrypoint.sh /usr/bin/entrypoint.sh
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]

# Expose default Rails port
EXPOSE 3000

# Default command to start server
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
