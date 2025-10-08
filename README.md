Parent records (plain Ruby application)
=========================================

Getting parent nodes in a tree-like model (`ActiveRecord`)

# A given task:
```ruby
create_table "locations", force: true do |t|
  t.integer "location_type"
  t.integer "location_id"
end

class Location < ActiveRecord::Base
  belongs_to :parent_location, class_name: 'Location', foreign_key: 'location_id'

  LOCATION_TYPES = [
    :region,
    :district,
    :city,
    :street,
    :address
  ]
  enum location_type: LOCATION_TYPES

  def self.parent_locations(location)
    #Реализовать метод класса Location, который на вход будет принимать экземпляр класса Location и будет возвращать на выходе массив экземпляров класса Location.
    #Результирующий массив должен содержать рекурсивно всех родителей location, включая сам location. Метод для получения родителя у location - parent_location.
  end
end
```

# Smoke

```bash
git clone https://github.com/hipsterkid/parents.git

cd parents

bundle

#
# create .env.test file and provide nessesary data (see .env.example)
#

ENV=test bundle exec rake db:migrate

bundle exec rspec
```

# Solution

I've packed this solution in embed __plain Ruby application__ (not Rails):
- `rake` tasks for database (need `ENV` variable provided)
- `test` environment only

I've made a few changes to original code/task for some improvements:
- any tree model has naming convension for parent node in database (`parent_id`)
- enum `Location::TYPES` in model is a key-values hash (not just list)
- there is special embed service `Parents`, that do work for any kind of __parentable__ model
- `Parents` service has two interface methods:
- - `via_orm` (abstract level)
- - `via_sql` (database level)

For more details see project code.

# Notes

This testcase was given by [Tabor](https://tabor.ru)
