class Election
  attr_reader :eid, :name, :date, :description, :links

  def initialize(eid, name, date, description, links = {})
    @eid         = eid
    @name        = name
    @date        = date
    @description = description
    @links       = links || {}
  end

  def add_link(link_name, link)
    @links[link_name] = link
  end

  def update_description(new_desc)
    @description = new_desc
  end

  def to_h
    {
      eID:         @eid,
      name:        @name,
      date:        @date,
      description: @description,
      links:       @links
    }
  end
end
