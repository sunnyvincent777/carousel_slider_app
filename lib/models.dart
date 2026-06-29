// lib/models.dart

class Story {
  final String username;
  final String image;
  final bool hasNew;

  Story({required this.username, required this.image, required this.hasNew});
}

class Post {
  final String id;
  final String username;
  final String handle;
  final String avatarImage;
  final List<String> images;
  int likes;
  bool isLiked;
  bool isBookmarked;

  Post({
    required this.id,
    required this.username,
    required this.handle,
    required this.avatarImage,
    required this.images,
    required this.likes,
    this.isLiked = false,
    this.isBookmarked = false,
  });
}

// Added this class for your ClosetScreen to function
class DreamRackItem {
  final String image;
  final double price;
  final String username;
  final bool isLook;

  DreamRackItem({
    required this.image,
    required this.price,
    required this.username,
    required this.isLook,
  });
}

class AppData {
  // Session management
  static String loggedInName = "";
  static String loggedInHandle = "";

  static List<Story> stories = [
    Story(username: "alex", image: "assets/user1.png", hasNew: true),
    Story(username: "jordan", image: "assets/user2.png", hasNew: false),
  ];

  static List<Post> posts = [
    Post(
      id: "p1",
      username: "street_wear",
      handle: "@streetwear",
      avatarImage: "assets/avatar1.png",
      images: ["assets/img1.png", "assets/img2.png"],
      likes: 1240,
    ),
  ];

  // Added this list for your ClosetScreen grid
  static List<DreamRackItem> dreamRackItems = [
    DreamRackItem(
      image: "assets/look1.png",
      price: 150.00,
      username: "street_wear",
      isLook: true,
    ),
    DreamRackItem(
      image: "assets/item1.png",
      price: 85.00,
      username: "minimalist_co",
      isLook: false,
    ),
  ];
}
