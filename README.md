# Promotion Manager - Inventory and Promotions Engine (Rails Mountable Engine)

**Note:** This is **not a full e-commerce application**. It currently supports a focused set of features around inventory and promotions management suitable for integration into a larger system.

***

## Technology Stack

- Ruby 3.3.0
- Rails 7.1.5.x
- PostgreSQL as database
- Puma web server
- Importmap, Turbo Rails, Stimulus Rails for modern JS framework
- Sprockets for asset pipeline
- RuboCop and RuboCop Rails for static code analysis
- ImageProcessing gem for Active Storage variants

***

## Current Capabilities

- Add items to a cart.
- Remove items from the cart.
- Apply discounts based on defined promotions.
- Update stock levels for items.
- Promotions can be of various types (flat fee, percentage, buy X get Y, weight threshold).
- Promotions can be applied to individual items or categories (currently only item-level is implemented).
- Supports multiple promotions applied to a cart as long as they target distinct item sets.
  
***

## Not Included / Future Scope

- Full e-commerce flow (checkout, payments, user accounts).
- Tax calculations.
- Comprehensive category-level and brand-level promotions (can be added later).

***

## Overview

- Built as a Ruby on Rails mountable engine (`promotion_manager`), designed to be integrated and extended within larger Rails applications.
- Emphasizes a modular, maintainable codebase following Object-Oriented and Single Responsibility principles.
- Includes Docker setup for quick environment initialization including PostgreSQL support.

***

## Usage Highlights

- Add/Remove items and maintain cart state.
- Evaluate and apply best applicable promotions dynamically.
- Update real-time stock quantities on item transactions.

***


## How to Run

1. Build and run:

```bash
bin/setup
rails s -p 3000
```

2. Access the app at [http://localhost:3000](http://localhost:3000).

***

## Assumptions & Notes

- Host app and engine share compatible Ruby and Rails versions.
- Postgres connection is via environment variables.
- Promotion currently applied mostly at item level; category-level can be extended.
- Asset management uses sprockets and importmap by default.
- JS Stimulus controllers are inside engine and injected/copied into host JS folder via installer.
- Code adheres to Ruby style guidelines with RuboCop configured.

***
