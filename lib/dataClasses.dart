import 'dart:convert';
import 'sharedPreferences.dart';

class userData {
  late String emailID;
  late String pwd;

  userData({required this.emailID, required this.pwd});

  Map<String, dynamic>toMap() {
    return {
      'emailID' : emailID,
      'pwd' : pwd,
    };
  }

  factory userData.fromMap(Map<String, dynamic> map) {
    return userData(
      emailID: map['emailID'],
      pwd: map['pwd'],
    );
  }

  String toJson() => jsonEncode(toMap());

  factory userData.fromJson(String source) => userData.fromMap(jsonDecode(source));
}

class userStorage {
  static const String key = "users";

  static Future<void> saveUsers() async {
    Map<String, dynamic> allUsers = {};

    for (int i = 0; i < user.users.length; i++) {
      allUsers["user_$i"] = user.users[i].toMap();
    }

    await SharedPreferencesHelper.saveDictionary(key, allUsers);
  }

  static Future<void> loadUsers() async {
    Map<String, dynamic> allUsersMap = await SharedPreferencesHelper.getDictionary(key);

    user.users = allUsersMap.values.map((userMap) => userData.fromMap(userMap)).toList();
  }
}

class user {
  static List<userData> users = [];
}

class restaurantData {
  final String id;
  final String logo;
  final String bannerImg;
  final String title;
  final List<restaurantMenu> menu;
  
  restaurantData({required this.id, required this.logo, required this.bannerImg, required this.title, required this.menu});
}

class restaurantMenu {
  final String name;
  final String itemImg;
  double? price;

  restaurantMenu({required this.name, required this.itemImg, this.price});
}

final List<restaurantData> restaurantLists = [
  // Aburi-EN
  restaurantData(
    id: 'aburi',
    logo: 'restaurant_1.png',
    bannerImg: 'images/aburi_banner_img.jpg',
    title: 'Aburi - EN',
    menu: [
      restaurantMenu(name: 'Buta Don', itemImg: 'images/aburi_buta_don.jpg', price: 17.50),

      restaurantMenu(name: 'Chicken Teriyaki Don', itemImg: 'images/aburi_chicken_teriyaki_don.jpg', price: 14.00),
      
      restaurantMenu(name: 'Chicken Yakitori Bento (Dry Ramen)', itemImg: 'images/aburi_chicken_yakitori_bento_dry_ramen.jpg', price: 13.90),

      restaurantMenu(name: 'Chicken Yakitori Bento (Rice)', itemImg: 'images/aburi_chicken_yakitori_bento_rice.jpg', price: 12.50),

      restaurantMenu(name: 'Mentaiko Chicken Teppan', itemImg: 'images/aburi_mentaiko_chicken_teppan.jpg', price: 13.90),

      restaurantMenu(name: 'Salmon Mentaiko Don', itemImg: 'images/aburi_salmon_mentaiko_don.jpg', price: 19.90),

      restaurantMenu(name: '3 Kinds Buta Combo Jyu', itemImg: 'images/aburi_three_kinds_buta_combo_jyu.jpg', price: 26.90),

      restaurantMenu(name: 'Wagyu Suji Don', itemImg: 'images/aburi_wagyu_suji_don.jpg', price: 21.00),
  ]
  ),

  // Din Tai Fung
  restaurantData(
    id: 'dintaifung',
    logo: 'restaurant_2.jpg',
    bannerImg: 'images/dintaifung_banner_img.jpg',
    title: 'Din Tai Fung',
    menu: [
      restaurantMenu(name: 'Fried Cod Bites', itemImg: 'images/dintaifung_fried_cod_bites.png'),

      restaurantMenu(name: 'Fried Rice with Eggs', itemImg: 'images/dintaifung_fried_rice_with_eggs.png'),

      restaurantMenu(name: 'Honey & Vinegar Short Ribs', itemImg: 'images/dintaifung_honey_vinegar_short_ribs.png'),

      restaurantMenu(name: 'Noodle Soup with Fried Pork Chop', itemImg: 'images/dintaifung_noodle_soup_with_fried_pork_chop.png'),

      restaurantMenu(name: 'Red Bean Rice Dumpling', itemImg: 'images/dintaifung_red_bean_rice_dumping.png'),

      restaurantMenu(name: 'Steamed Chicken Xiao Long Bao', itemImg: 'images/dintaifung_steamed_chicken_dumpings.png'),

      restaurantMenu(name: 'Steamed Chicken Soup', itemImg: 'images/dintaifung_steamed_chicken_soup.png'),

      restaurantMenu(name: 'Steamed Red Bean Buns', itemImg: 'images/dintaifung_steamed_red_bean_buns.png'),
    ]
    ),

    // Ichiban Sushi
    restaurantData(
      id: 'ichibansushi',
      logo: 'restaurant_3.png',
      bannerImg: 'images/ichibansushi_banner_img.png',
      title: 'Ichiban Sushi',
      menu: [
        restaurantMenu(name: 'Buddy Meal Combo A (Good for 2)', itemImg: 'images/ichibansushi_buddy_meal_combo_a.jpg', price: 49.00),

        restaurantMenu(name: 'Chuka Lidako Chinmi', itemImg: 'images/ichibansushi_chuka_lidako_chinmi.jpg', price: 7.79),

        restaurantMenu(name: 'Corn Mayo Sushi', itemImg: 'images/ichibansushi_corn_mayo_sushi.jpg', price: 3.36),

        restaurantMenu(name: 'Karibu Sushi', itemImg: 'images/ichibansushi_karibu_sushi.jpg', price: 3.60),

        restaurantMenu(name: 'Salmon Sashimi (5pcs)', itemImg: 'images/ichibansushi_salmon_sashimi.jpg', price: 13.07),

        restaurantMenu(name: 'Sushi Box A', itemImg: 'images/ichibansushi_sushi_box_a.jpg', price: 27.90),

        restaurantMenu(name: 'Tamago Handroll', itemImg: 'images/ichibansushi_tamago_handroll.jpg', price: 3.36),

        restaurantMenu(name: 'Tofu Salad', itemImg: 'images/ichibansushi_tofu_salad.jpg', price: 9.47),
      ]
    ),

    // KFC
    restaurantData(
      id: 'kfc',
      logo: 'restaurant_4.jpg',
      bannerImg: 'images/kfc_banner_img.jpg',
      title: 'KFC',
      menu: [
        restaurantMenu(name: '2 pcs Chicken Meal', itemImg: 'images/kfc_2pcs_chicken_meal.jpg', price: 9.80),

        restaurantMenu(name: '3 pcs Original Recipe Tenders', itemImg: 'images/kfc_3pcs_original_recipe_tenders.jpg', price: 6.55),

        restaurantMenu(name: '6 pcs Egg Tarts', itemImg: 'images/kfc_6pcs_egg_tarts.jpg', price: 10.00),

        restaurantMenu(name: '9 pcs Hot & Crispy Chicken Bites', itemImg: 'images/kfc_9pcs_hot_crispy_chicken_bites.jpg', price: 8.30),

        restaurantMenu(name: 'Famous Potato Bowl', itemImg: 'images/kfc_famous_potato_bowl.jpg', price: 4.95),

        restaurantMenu(name: "Lil' Tenders Twister Meal", itemImg: 'images/kfc_lil_tenders_twister_meal.jpg', price: 5.45),

        restaurantMenu(name: '\$6.50 Mac N Cheese Bowl Meal', itemImg: 'images/kfc_mac_n_cheese_bowl.jpg', price: 6.50),

        restaurantMenu(name: 'Original Recipe Burger Box', itemImg: 'images/kfc_original_recipe_burger_box.jpg', price: 11.55),
      ]
    ),

    // McDonalds
    restaurantData(
      id: 'mac',
      logo: 'restaurant_5.jpg',
      bannerImg: 'images/mcdonalds_banner_img.png',
      title: 'McDonalds',
      menu: [
        restaurantMenu(name: 'Chicken McCrispy (6pc) Signature', itemImg: 'images/mcdonalds_6pc_chicken_mcCrispy_signature.png', price: 20.00),

        restaurantMenu(name: 'Chicken McNuggets (6pc)', itemImg: 'images/mcdonalds_6pc_chicken_mcNuggets.png', price: 6.85),

        restaurantMenu(name: 'Cheeseburger', itemImg: 'images/mcdonalds_cheeseburger.png', price: 4.95),

        restaurantMenu(name: 'Filet-O-Fish', itemImg: 'images/mcdonalds_filet_o_fish.png', price: 6.25),

        restaurantMenu(name: 'Happy Sharing Box A', itemImg: 'images/mcdonalds_happy_sharing_boxA.png', price: 16.70),

        restaurantMenu(name: 'Hot Fudge Sundae', itemImg: 'images/mcdonalds_hot_fudge_sundae.png', price: 3.15),

        restaurantMenu(name: 'McCrispy', itemImg: 'images/mcdonalds_mcCrispy.png', price: 7.80),

        restaurantMenu(name: 'McSpicy', itemImg: 'images/mcdonalds_mcSpicy.png', price: 7.80),
      ]
    ),

    // Pizza Hut
    restaurantData(
      id: 'pizzahut',
      logo: 'restaurant_6.png',
      bannerImg: 'images/pizzahut_banner_img.jpg',
      title: 'Pizza Hut',
      menu: [
        restaurantMenu(name: 'BBQ Chicken', itemImg: 'images/pizzahut_bbq_chicken.jpg', price: 34.05),

        restaurantMenu(name: 'Curry Chicken', itemImg: 'images/pizzahut_curry_chicken.jpg', price: 29.85),

        restaurantMenu(name: 'Hawaiian', itemImg: 'images/pizzahut_hawaiian.jpg', price: 29.85),

        restaurantMenu(name: 'Hut Melts - Hawaiian', itemImg: 'images/pizzahut_hut_melts_hawaiian.jpg', price: 8.95),

        restaurantMenu(name: 'Mac & Cheese with Chicken Bacon', itemImg: 'images/pizzahut_mac_n_cheese_chicken_bacon.jpg', price: 16.50),

        restaurantMenu(name: 'Simply Cheese', itemImg: 'images/pizzahut_simply_cheese.jpg', price: 23.85),

        restaurantMenu(name: 'Very Beefy', itemImg: 'images/pizzahut_very_beefy.jpg', price: 23.85),

        restaurantMenu(name: 'Waffle & Chocolate Hazelnut Sauce', itemImg: 'images/pizzahut_waffle_chocolate_hazelnut_sauce.jpg', price: 4.95),
      ]
    ),

    // Saizeriya
    restaurantData(
      id: 'saizeriya',
      logo: 'restaurant_7.png',
      bannerImg: 'images/saizeriya_banner_img.jpg',
      title: 'Saizeriya',
      menu: [
        restaurantMenu(name: 'Beddar Cheddar Sausage', itemImg: 'images/saizeriya_beddar_cheddar_sausage.png', price: 4.90),

        restaurantMenu(name: 'Black Pepper Chicken', itemImg: 'images/saizeriya_black_pepper_chicken.png', price: 5.90),

        restaurantMenu(name: 'Cheese Chicken', itemImg: 'images/saizeriya_cheese_chicken.png', price: 7.50),

        restaurantMenu(name: 'Cheesy Curry Potato', itemImg: 'images/saizeriya_cheesy_curry_potato.png', price: 3.90),

        restaurantMenu(name: 'Double Cheese', itemImg: 'images/saizeriya_double_cheese.png', price: 7.90),

        restaurantMenu(name: 'Egg Salad', itemImg: 'images/saizeriya_egg_salad.png', price: 4.90),

        restaurantMenu(name: 'Italian Pudding', itemImg: 'images/saizeriya_italian_pudding.png', price: 3.90),

        restaurantMenu(name: 'Oreo Cheese Cake', itemImg: 'images/saizeriya_oreo_cheese_cake.png', price: 3.90),
      ]
    ),

    // Swensens
    restaurantData(
      id: 'swensens',
      logo: 'restaurant_8.jpg',
      bannerImg: 'images/swensens_banner_img.png',
      title: "Swensen's",
      menu: [
        restaurantMenu(name: 'Apple Crumble', itemImg: 'images/swensens_apple_crumble.png', price: 16.80),

        restaurantMenu(name: 'BBQ Chicken', itemImg: 'images/swensens_bbq_chicken.png', price: 17.90),

        restaurantMenu(name: 'Breaded Chicken', itemImg: 'images/swensens_breaded_chicken.png', price: 17.90),

        restaurantMenu(name: 'Fish Baked Rice', itemImg: 'images/swensens_fish_baked_rice.png', price: 16.90),

        restaurantMenu(name: 'Garlic Aioli Impossible Burger', itemImg: 'images/swensens_garlic_aioli_impossible_burger.png', price: 17.90),

        restaurantMenu(name: 'Gold Rush', itemImg: 'images/swensens_gold_rush.png', price: 9.80),

        restaurantMenu(name: 'Ring-A-Ding-A-Ling', itemImg: 'images/swensens_ring_a_ding_a_ling.png', price: 11.80),

        restaurantMenu(name: 'Spaghetti Aglio Olio', itemImg: 'images/swensens_spaghetti_aglio_olio.png', price: 13.90),
      ]
    ),
];

class reservation {
  final String restaurantId;
  final String userEmail;
  final String restTitle;
  final int pax;
  final String? remarks;
  final int queueNo;

  reservation({required this.restaurantId, required this.userEmail, required this.restTitle, required this.pax, this.remarks, required this.queueNo});

  Map<String, dynamic> toMap() {
    return {
      'restaurantId' : restaurantId,
      'userEmail' : userEmail,
      'restTitle' : restTitle,
      'pax' : pax,
      'remarks' : remarks,
      'queueNo' : queueNo,
    };
  }

  factory reservation.fromMap(Map<String, dynamic> map) {
    return reservation(
      restaurantId : map['restaurantId'],
      userEmail: map['userEmail'],
      restTitle: map['restTitle'],
      pax: (map['pax'] as num).toInt(),
      remarks: map['remarks'],
      queueNo: (map['queueNo'] as num).toInt(),
    );
  }
}

class reservationStorage {
  static const String key = "reservations";

  static Future<void> saveAllReservations() async {
    final Map<String, dynamic> allReservations = {};

    for (int i = 0; i < userReservation.reservations.length; i++) {
      allReservations["r_$i"] = userReservation.reservations[i].toMap();
    }

    await SharedPreferencesHelper.saveDictionary(key, allReservations);
  }

  static Future<void> loadAllReservations() async {
    final Map<String, dynamic> allReservationsMap = await SharedPreferencesHelper.getDictionary(key);

    userReservation.reservations = allReservationsMap.values.map((reserveMap) => reservation.fromMap(reserveMap)).toList();
  }
}

class userReservation {
  static List<reservation> reservations = [];
}

class restaurantQueue {
  static final Map<String, int> currentQueue = {};

  static int getCurrentQueue(String restId) {
    return currentQueue[restId] ?? 0;
  }

  static void setCurrentQueue(String restId, int value) {
    currentQueue[restId] = value;
  }
}

class queueStorage {
  static const String key = "current_queueNo";

  static Future<void> saveAllQueues() async {
    final Map<String, dynamic> allQueues = {};

    restaurantQueue.currentQueue.forEach((rid, q) {
      allQueues[rid] = q;
    });

    await SharedPreferencesHelper.saveDictionary(key, allQueues);
  }

  static Future<void> loadAllQueues() async {
    final allQueuesMap = await SharedPreferencesHelper.getDictionary(key);

    restaurantQueue.currentQueue.clear();

    allQueuesMap.forEach((rid, q) {
      restaurantQueue.currentQueue[rid] = (q as num).toInt();
    });
  }
}