class PostData {
  final String username;
  final String profileImg;
  final String postImg;
  final String caption;
  final String likes;

  PostData({
    required this.username,
    required this.profileImg,
    required this.postImg,
    required this.caption,
    required this.likes,
  });
}

final List<PostData> postsDataList = [
  PostData(
    username: "Robert Downey JR",
    profileImg: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1i-FMOBxF0-0gQtVEOFmy1mZopwBJ7GTL0SalAbYR2Ys-yAomPZrMzl76PnmCH_ql33bsUxKM_XyWNDTFH17NFcG5EUj5-55rR__x3A&s=10f",
    postImg: "https://www.hollywoodreporter.com/wp-content/uploads/2024/07/JG2_0637_pYnCmsep-e1722141697676.jpeg?w=2000&h=1126&crop=1",
    caption: "Swapping the suit for something darker. Still a genius, just with a different plan. #DoomedAndLovingIt",
    likes: "5,204,102",
  ),
  PostData(
    username: "Emma Raducanu",
    profileImg: "https://upload.wikimedia.org/wikipedia/commons/4/43/Emma_Raducanu_%282024_DC_Open%29_03.jpg",
    postImg: "https://static.independent.co.uk/2025/07/24/20/22-3687deee2c9c46ee9cc067eee7447935.jpg",
    caption: "Back on the court. Grateful for every moment. #Tennis",
    likes: "450,200",
  ),
  PostData(
    username: "Shai Gilgeous-Alexander",
    profileImg: "https://a.espncdn.com/combiner/i?img=/i/headshots/nba/players/full/4278073.png&w=350&h=254",
    postImg: "https://a57.foxsports.com/statics.foxsports.com/www.foxsports.com/content/uploads/2023/04/1280/1280/sga-412.jpg?ve=1&tl=1",
    caption: "Work hard, stay humble, and keep grinding. Every game is another opportunity to be better than I was yesterday. #SGA #ThunderUp",
    likes: "12,400",
  ),
  PostData(
    username: "Tyrese Haliburton",
    profileImg: "https://cdn.prod.website-files.com/64da5279f1559b26fb07550e/68387e652a24d6c3d7e5ad41_NBA%20Cheat%20Sheet%20Today-%20Pacers%20vs.%20Knicks%20Picks%20-%20Tyrese%20Haliburton.jpg",
    postImg: "https://cdn.prod.website-files.com/64da5279f1559b26fb07550e/68387e652a24d6c3d7e5ad41_NBA%20Cheat%20Sheet%20Today-%20Pacers%20vs.%20Knicks%20Picks%20-%20Tyrese%20Haliburton.jpg",
    caption: "All about the assist. Great win tonight! #Basketball",
    likes: "89,000",
  ),
  PostData(
    username: "Ryan Garcia",
    profileImg: "https://www.mensjournal.com/.image/w_3840,q_auto:good,c_fill,ar_16:9/MjExMDAyMjIyOTIwNjA3Mjc5/devin-haney-v-ryan-garcia-workout.jpg",
    postImg: "https://www.fox44news.com/wp-content/uploads/sites/82/2026/02/699aad213efa91.89860750.jpeg?w=2560&h=1440&crop=1",
    caption: "Speed kills. Stay focused. #Boxing",
    likes: "1,200,000",
  ),
  PostData(
    username: "Lebron James",
    profileImg: "https://a.espncdn.com/i/headshots/nba/players/full/1966.png",
    postImg: "https://images.unsplash.com/photo-1504450758481-7338eba7524a?w=1080&q=80",
    caption: "The King is here. Year 21 and still going! #StriveForGreatness",
    likes: "3,500,000",
  ),
  PostData(
    username: "Catnimator",
    profileImg: "https://static1.squarespace.com/static/66ec3b49803ab81bf84f89e4/66ec3b69bf61a73d71744826/66eca14ee7ad767297ce31d4/1734296092801/?format=1500w",
    postImg: "https://i.natgeofe.com/n/85fa5197-f0cd-47a8-b429-eb9f1bb7cd9c/loboc-river-bohol-island-philippines.jpg",
    caption: "Adventure is out there. Exploring the unknown. #Nature",
    likes: "5,100",
  ),
  PostData(
    username: "The Weeknd",
    profileImg: "https://static.wikia.nocookie.net/taylor-swift/images/3/3f/The_Weeknd_1.jpg/revision/latest?cb=20250608131114",
    postImg: "https://www.billboard.com/wp-content/uploads/2023/06/the-weeknd-may-2023-billboard-1548.jpg",
    caption: "XOTWOD. The show continues. #AfterHours",
    likes: "2,100,500",
  ),
  PostData(
    username: "Aryna Sabalenka",
    profileImg: "https://ichef.bbci.co.uk/ace/standard/1800/cpsprodpb/0257/live/eaf677d0-1e76-11ef-bf22-93f0833be1f1.jpg",
    postImg: "https://sports.inquirer.net/files/2026/01/AP26011298617997-1-scaled.jpg",
    caption: "Tiger spirit. Ready for the next one. #Focus",
    likes: "310,000",
  ),
  PostData(
    username: "Carlos Alcaraz",
    profileImg: "https://media.cnn.com/api/v1/images/stellar/prod/gettyimages-2220214558.jpg?c=16x9&q=h_833,w_1480,c_fill",
    postImg: "https://media.cnn.com/api/v1/images/stellar/prod/gettyimages-2220214558.jpg?c=16x9&q=h_833,w_1480,c_fill",
    caption: "Vamos! Hard work pays off. #TennisLife",
    likes: "780,400",
  ),
];
