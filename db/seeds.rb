# Clear existing data
Film.destroy_all
Director.destroy_all

# Custom Films
Film.create!([
  {
    title: "The Silent Echo",
    screening_date: Date.new(2025, 6, 12),
    venue: "Main Hall A",
    status: "Submitted"
  },
  {
    title: "Winds of Time",
    screening_date: Date.new(2025, 6, 14),
    venue: "Screen 3",
    status: "Selected"
  },
  {
    title: "Canvas of Life",
    screening_date: Date.new(2025, 6, 15),
    venue: "Rooftop Theater",
    status: "Screened"
  },
  {
    title: "Fragments of Us",
    screening_date: Date.new(2025, 6, 13),
    venue: "Main Hall B",
    status: "Submitted"
  },
  {
    title: "Beyond the Horizon",
    screening_date: Date.new(2025, 6, 16),
    venue: "Indie Room 2",
    status: "Selected"
  }
])

# Custom Directors
Director.create!([
  {
    name: "Ava Thompson",
    nationality: "Canada",
    filmography_count: 2,
    status: "First-time"
  },
  {
    name: "Ravi Kapoor",
    nationality: "India",
    filmography_count: 10,
    status: "Returning"
  },
  {
    name: "Elena Morales",
    nationality: "Spain",
    filmography_count: 5,
    status: "Returning"
  },
  {
    name: "Kenji Saito",
    nationality: "Japan",
    filmography_count: 1,
    status: "First-time"
  },
  {
    name: "Leila Haddad",
    nationality: "Morocco",
    filmography_count: 3,
    status: "Returning"
  }
])
