class Book {
  final String imageUrl;
  final String title;
  final String author;
  final double rating;
  final String description;
  final String genre;
  final double price;
  final String releaseDate;
  Book({
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.rating,
    required this.description,
    required this.genre,
    required this.price,
    required this.releaseDate,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Book && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;

  Map<String, dynamic> toJson() => {
        'imageUrl': imageUrl,
        'title': title,
        'author': author,
        'rating': rating,
        'description': description,
        'genre': genre,
        'price': price,
        'releaseDate': releaseDate,
      };

  factory Book.fromJson(Map<String, dynamic> json) => Book(
        imageUrl: json['imageUrl'],
        title: json['title'],
        author: json['author'],
        rating: (json['rating'] as num).toDouble(),
        description: json['description'],
        genre: json['genre'] ?? 'Fiction',
        price: (json['price'] as num?)?.toDouble() ?? 99.99,
        releaseDate: json['releaseDate'] ?? '2022-01-01',
      );
}

final List<Book> allBooks = [
  Book(
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/ELDBunQbtKkoBmqJMr2b5dEnQOi0NbNhjcS3eQVB3lY.jpg',
    title: 'The Heart of Hell',
    author: 'Mitch Weiss',
    rating: 4.5,
    description:
        'The untold story of courage and sacrifice in the shadow of Iwo Jima.',
    genre: 'Biography',
    price: 199.99,
    releaseDate: '2020-03-10',
  ),
  Book(
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/hrThcvtCn07BYkj0seTTpVtukKmkFnbwwheyTyRK2gU.jpg',
    title: 'Ardennes 1944',
    author: 'Antony Beevor',
    rating: 4.6,
    description: '#1 international bestseller and award-winning history book.',
    genre: 'Biography',
    price: 249.99,
    releaseDate: '2015-05-05',
  ),
  Book(
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/Z_ShQn8vk5193irmiGkDn8yHm0Ys98IIrPj5WhGMS-g.jpg',
    title: 'War on the Gothic Line',
    author: 'Christian Jennings',
    rating: 4.4,
    description:
        'Through the eyes of thirteen men and women from seven different nations.',
    genre: 'Fiction',
    price: 179.99,
    releaseDate: '2016-10-25',
  ),
  Book(
    title: 'The Second World War',
    author: 'Antony Beevor',
    rating: 4.8,
    description: 'A comprehensive history of the Second World War.',
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/xlSabY6HIZwkc11AtD-S72chK1roT5aaJ0CYo0w6UPI.jpg',
    genre: 'Biography',
    price: 299.99,
    releaseDate: '2012-05-31',
  ),
  Book(
    title: 'D-Day: The Battle for Normandy',
    author: 'Antony Beevor',
    rating: 4.7,
    description:
        'A detailed account of the D-Day invasion and the battle for Normandy.',
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/137CwTolG7xczbe3fz3j4wsU5aE_J8TNUeW1dqOsdOY.jpg',
    genre: 'Biography', // Changed to Biography for consistency
    price: 229.99,
    releaseDate: '2009-06-02',
  ),
  Book(
    title: 'Stalingrad: The Fateful Siege',
    author: 'Antony Beevor',
    rating: 4.9,
    description: 'An in-depth look at the Battle of Stalingrad.',
    imageUrl:
        'https://storage.googleapis.com/a1aa/image/h6yC1MtsVRZFyWSFQzhZewqloZag_Sd4BqkweEg_QTg.jpg',
    genre: 'Biography', // Changed to Biography for consistency
    price: 189.99,
    releaseDate: '1998-02-22',
  ),

  // --- Science Fiction ---
  Book(
    imageUrl: 'https://picsum.photos/seed/quantum/200/300',
    title: 'Quantum Echo',
    author: 'Dr. Aris Thorne',
    rating: 4.7,
    description:
        'An AI consciousness escapes into the past, forcing its creator to confront a paradox that could unravel reality.',
    genre: 'Science Fiction',
    price: 349.99,
    releaseDate: '2023-05-12',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/nebula/200/300',
    title: "Nebula's Tear",
    author: 'Jax Volkov',
    rating: 4.5,
    description:
        'The last human starship discovers an alien artifact that promises salvation, but at a terrifying cost.',
    genre: 'Science Fiction',
    price: 299.99,
    releaseDate: '2022-11-20',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/chrome/200/300',
    title: 'Chrome City Blues',
    author: 'Kiera Nakano',
    rating: 4.6,
    description:
        'In a neon-drenched metropolis, a cyborg detective hunts a killer who can erase memories.',
    genre: 'Science Fiction',
    price: 319.99,
    releaseDate: '2023-01-30',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/terra/200/300',
    title: 'The Last Garden on Terra',
    author: 'Elara Finch',
    rating: 4.8,
    description:
        'On a dying Earth, a botanist discovers a seed that could restart life, but powerful corporations want it for themselves.',
    genre: 'Science Fiction',
    price: 289.99,
    releaseDate: '2021-07-15',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/void/200/300',
    title: 'Void Drifter',
    author: 'Commander Eva Rostova',
    rating: 4.4,
    description:
        'A lone pilot, stranded in uncharted space, must outsmart pirates, cosmic horrors, and her own ship\'s failing AI.',
    genre: 'Science Fiction',
    price: 259.99,
    releaseDate: '2022-08-01',
  ),

  // --- Fantasy ---
  Book(
    imageUrl: 'https://picsum.photos/seed/shadow/200/300',
    title: 'Shadow of the Sunstone',
    author: 'Elara Vance',
    rating: 4.8,
    description:
        'A young thief unwittingly steals a magical artifact, binding her fate to a fallen kingdom and an ancient prophecy.',
    genre: 'Fantasy',
    price: 399.99,
    releaseDate: '2023-02-15',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/dragon/200/300',
    title: "The Dragon's Gambit",
    author: 'Kaelen Blackwood',
    rating: 4.6,
    description:
        'In a world where dragons rule the skies and politics, a disgraced knight must play a dangerous game of intrigue to clear his name.',
    genre: 'Fantasy',
    price: 379.99,
    releaseDate: '2021-08-30',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/whispers/200/300',
    title: 'Whispers of the Deepwood',
    author: 'Lyra Meadowlight',
    rating: 4.7,
    description:
        'An ancient forest is dying, and only a reclusive witch with a forgotten magic can save it from the encroaching darkness.',
    genre: 'Fantasy',
    price: 329.99,
    releaseDate: '2022-06-22',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/king/200/300',
    title: "The Iron King's Curse",
    author: 'Gareth Strongarm',
    rating: 4.5,
    description:
        'A king cursed with immortality seeks the one weapon that can end his suffering, a sword forged in a star.',
    genre: 'Fantasy',
    price: 359.99,
    releaseDate: '2023-09-05',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/sea/200/300',
    title: 'The Sea of Lost Souls',
    author: 'Seraphina Wavecrest',
    rating: 4.4,
    description:
        'A fearless pirate captain hunts for a legendary ghost ship, seeking not its treasure, but the soul of her lost love.',
    genre: 'Fantasy',
    price: 319.99,
    releaseDate: '2020-12-01',
  ),

  // --- Mystery & Thriller ---
  Book(
    imageUrl: 'https://picsum.photos/seed/silent/200/300',
    title: 'The Silent Creek',
    author: 'Detective Miles Corbin',
    rating: 4.4,
    description:
        'A small, picturesque town holds a dark secret. When a girl disappears, a grizzled detective uncovers a conspiracy that goes to the very top.',
    genre: 'Mystery',
    price: 219.99,
    releaseDate: '2023-01-05',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/echo/200/300',
    title: 'Echoes of a Lie',
    author: 'Clara Bishop',
    rating: 4.6,
    description:
        'A woman with amnesia must piece together her past after finding a hidden key, but the truth may be more dangerous than she can imagine.',
    genre: 'Mystery',
    price: 249.99,
    releaseDate: '2022-10-18',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/watcher/200/300',
    title: 'The Watcher in the Wings',
    author: 'Simon Keyes',
    rating: 4.5,
    description:
        'A celebrated stage actor is found dead in his locked dressing room. The only clue? A single black feather.',
    genre: 'Mystery',
    price: 229.99,
    releaseDate: '2021-04-12',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/game/200/300',
    title: 'The Alibi Game',
    author: 'Jessica Finn',
    rating: 4.7,
    description:
        'Four old friends. One deadly secret. When one of them is murdered, the others must navigate a web of lies where everyone has a motive.',
    genre: 'Mystery',
    price: 269.99,
    releaseDate: '2023-08-21',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/fear/200/300',
    title: 'What She Feared',
    author: 'Ben Carter',
    rating: 4.3,
    description:
        'A psychologist discovers her new patient\'s paranoia is terrifyingly real, pulling her into a deadly chase with an unseen enemy.',
    genre: 'Mystery',
    price: 199.99,
    releaseDate: '2022-02-09',
  ),

  // --- Business & Self-Help ---
  Book(
    imageUrl: 'https://picsum.photos/seed/focus/200/300',
    title: 'Atomic Focus',
    author: 'Julian Hayes',
    rating: 4.9,
    description:
        'Unlock unprecedented productivity by mastering the art of deep work and eliminating distractions in the digital age.',
    genre: 'Business',
    price: 499.99,
    releaseDate: '2022-09-10',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/startup/200/300',
    title: 'The Startup Equation',
    author: 'Maria Chen',
    rating: 4.7,
    description:
        'A step-by-step guide to navigating the volatile world of startups, from ideation and funding to scaling and exit strategies.',
    genre: 'Business',
    price: 459.99,
    releaseDate: '2023-04-25',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/mindful/200/300',
    title: 'The Mindful Leader',
    author: 'David Shen',
    rating: 4.8,
    description:
        'Cultivate resilience, empathy, and clarity in your leadership style through proven mindfulness techniques.',
    genre: 'Business',
    price: 429.99,
    releaseDate: '2021-11-08',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/negotiate/200/300',
    title: 'Negotiate to Win',
    author: 'Sarah Perkins',
    rating: 4.6,
    description:
        'Practical strategies and psychological insights to help you get what you want in any negotiation, personal or professional.',
    genre: 'Business',
    price: 399.99,
    releaseDate: '2022-05-19',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/pivot/200/300',
    title: 'The Art of the Pivot',
    author: 'Michael Thompson',
    rating: 4.5,
    description:
        'Learn when and how to change direction in your career or business to stay relevant and achieve long-term success.',
    genre: 'Business',
    price: 389.99,
    releaseDate: '2023-07-02',
  ),

  // --- Romance ---
  Book(
    imageUrl: 'https://picsum.photos/seed/summer/200/300',
    title: 'The Summer We Met',
    author: 'Lily Anderson',
    rating: 4.3,
    description:
        'A chance encounter in a small coastal town leads to a summer of romance, but a long-held secret threatens to tear them apart.',
    genre: 'Romance',
    price: 159.99,
    releaseDate: '2023-06-01',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/letters/200/300',
    title: 'Letters from Paris',
    author: 'Isabelle Dubois',
    rating: 4.6,
    description:
        'An art historian discovers a stack of unsent love letters from the 1920s, leading her on a journey to uncover a forgotten romance.',
    genre: 'Romance',
    price: 189.99,
    releaseDate: '2022-03-14',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/coffee/200/300',
    title: 'Love & Lattes',
    author: 'Nora Bloom',
    rating: 4.4,
    description:
        'The grumpy owner of a struggling bookstore and the cheerful owner of the new coffee shop next door clash, but sparks fly.',
    genre: 'Romance',
    price: 149.99,
    releaseDate: '2021-09-28',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/stars/200/300',
    title: 'Written in the Stars',
    author: 'Leo Vance',
    rating: 4.5,
    description:
        'An astronomer and an astrologer are forced to work together, discovering that their opposing views might just be a perfect match.',
    genre: 'Romance',
    price: 179.99,
    releaseDate: '2023-10-10',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/heart/200/300',
    title: 'The Map to Your Heart',
    author: 'Chloe Evans',
    rating: 4.2,
    description:
        'A cartographer on a cross-country road trip keeps running into a charming musician who seems to be heading the same way.',
    genre: 'Romance',
    price: 169.99,
    releaseDate: '2022-07-25',
  ),

  // --- Children's Books ---
  Book(
    imageUrl: 'https://picsum.photos/seed/bear/200/300',
    title: 'The Little Bear Who Lost His Roar',
    author: 'Pip Flutterby',
    rating: 4.9,
    description:
        'A gentle story about a young bear who must find his courage with the help of his forest friends.',
    genre: 'Children',
    price: 149.99,
    releaseDate: '2022-04-18',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/moon/200/300',
    title: 'Goodnight, Moonbeam',
    author: 'Luna Bright',
    rating: 4.8,
    description:
        'A beautifully illustrated bedtime story that takes children on a magical journey through the night sky.',
    genre: 'Children',
    price: 129.99,
    releaseDate: '2021-10-01',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/dino/200/300',
    title: 'Dino Detective Agency',
    author: 'Rex Finnegan',
    rating: 4.7,
    description:
        'Tyrone the T-Rex and his sidekick Steggy solve the case of the missing volcano in this fun and adventurous mystery.',
    genre: 'Children',
    price: 159.99,
    releaseDate: '2023-03-22',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/garden/200/300',
    title: 'The Magical Garden of Whispering Flowers',
    author: 'Willow Green',
    rating: 4.9,
    description:
        'Two siblings discover a hidden garden where the flowers can talk, sing, and share secrets about nature.',
    genre: 'Children',
    price: 169.99,
    releaseDate: '2022-08-11',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/robot/200/300',
    title: 'Rusty the Robot Cleans Up',
    author: 'Boltsworth Industries',
    rating: 4.6,
    description:
        'A charming tale about a little robot who learns the importance of recycling and taking care of his planet.',
    genre: 'Children',
    price: 139.99,
    releaseDate: '2023-11-05',
  ),
  // Paste these new sections at the end of your `allBooks` list.

// --- History ---
  Book(
    imageUrl: 'https://picsum.photos/seed/rome_history/400/600',
    title: 'SPQR: A History of Ancient Rome',
    author: 'Dr. Alistair Finch',
    rating: 4.8,
    description:
        'A definitive and sweeping account of Rome and its empire, from its mythical origins to the declaration of Christianity as the official religion.',
    genre: 'History',
    price: 549.99,
    releaseDate: '2015-09-22',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/nile_history/400/600',
    title: 'The Nile\'s Legacy: A History of Ancient Egypt',
    author: 'Dr. Evelyn Reed',
    rating: 4.7,
    description:
        'Explore the dynasties, deities, and daily life of one of the world\'s most fascinating ancient civilizations, from the pyramids to Cleopatra.',
    genre: 'History',
    price: 499.99,
    releaseDate: '2020-07-14',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/pacific_war/400/600',
    title: 'Islands of Fire: The War in the Pacific',
    author: 'Samuel Keane',
    rating: 4.9,
    description:
        'A gripping narrative of the naval and land battles that defined the Pacific Theater of World War II, from Pearl Harbor to Okinawa.',
    genre: 'History',
    price: 599.99,
    releaseDate: '2018-05-01',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/cold_war/400/600',
    title: 'The Shadow War: A History of the Cold War',
    author: 'Gregor Petrov',
    rating: 4.6,
    description:
        'An incisive look at the espionage, political maneuvering, and proxy wars that shaped the global standoff between the US and the Soviet Union.',
    genre: 'History',
    price: 479.99,
    releaseDate: '2021-11-30',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/silk_road/400/600',
    title: 'Caravans of Gold: The Silk Road',
    author: 'Anjali Sharma',
    rating: 4.7,
    description:
        'A journey through time along the ancient trade routes that connected East and West, shaping cultures, economies, and empires.',
    genre: 'History',
    price: 449.99,
    releaseDate: '2019-03-12',
  ),

// --- Art & Photography ---
  Book(
    imageUrl: 'https://picsum.photos/seed/renaissance_art/400/600',
    title: 'Masters of the Renaissance',
    author: 'Dr. Isabella Conti',
    rating: 4.9,
    description:
        'A beautifully curated volume showcasing the revolutionary works of Da Vinci, Michelangelo, Raphael, and other titans of the Italian Renaissance.',
    genre: 'Art & Photography',
    price: 849.99,
    releaseDate: '2022-10-04',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/impressionism_art/400/600',
    title: 'Painting with Light: The Impressionists',
    author: 'Genevieve Leroi',
    rating: 4.8,
    description:
        'Explore the vibrant, fleeting moments captured by Monet, Renoir, Degas, and their contemporaries in this stunning collection.',
    genre: 'Art & Photography',
    price: 799.99,
    releaseDate: '2021-06-15',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/street_photo/400/600',
    title: 'The Decisive Moment: A Guide to Street Photography',
    author: 'Marcus Holloway',
    rating: 4.7,
    description:
        'Learn the techniques, ethics, and philosophies behind capturing candid moments of life in the urban environment.',
    genre: 'Art & Photography',
    price: 649.99,
    releaseDate: '2023-01-20',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/architecture_photo/400/600',
    title: 'Forms of Function: Architectural Photography',
    author: 'Elara Vance',
    rating: 4.6,
    description:
        'A visual exploration of the world\'s most stunning structures, from ancient wonders to modern marvels, through the lens of a master photographer.',
    genre: 'Art & Photography',
    price: 759.99,
    releaseDate: '2022-08-09',
  ),
  Book(
    imageUrl: 'https://picsum.photos/seed/abstract_art/400/600',
    title: 'Beyond the Canvas: Understanding Abstract Art',
    author: 'Kazimir Black',
    rating: 4.7,
    description:
        'A comprehensive guide to the movements, artists, and ideas that shaped abstract art in the 20th century and beyond.',
    genre: 'Art & Photography',
    price: 699.99,
    releaseDate: '2020-02-18',
  ),
];
