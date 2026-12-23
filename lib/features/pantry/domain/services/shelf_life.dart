/// How many days a food stays good in the fridge, by ingredient id: the
/// shortest time of the source. Foods the sources don't list have none, so
/// the app never says to use them soon.
///
/// Meat, fish and eggs: FoodSafety.gov, Cold Food Storage Charts
/// (https://www.foodsafety.gov/food-safety-charts/cold-food-storage-charts).
/// Vegetables and dairy: Clemson HGIC, Food Storage: Refrigerator
/// (https://hgic.clemson.edu/factsheet/food-storage-refrigerator/).
abstract final class ShelfLife {
  static const fridgeDays = <String, int>{
    'minced-lamb': 1,
    'minced-chicken': 1,
    'minced-beef': 1,
    'minced-turkey': 1,
    'fatty-minced-beef': 1,
    'chicken-thigh': 1,
    'chicken-breast': 1,
    'chicken-with-skin': 1,
    'lamb-shoulder': 3,
    'lean-lamb': 3,
    'lean-beef': 3,
    'salmon': 1,
    'tuna': 1,
    'mackerel': 1,
    'shrimp': 3,
    'eggs': 21,
    'spinach': 7,
    'tomato': 7,
    'cherry-tomatoes': 7,
    'green-pepper': 7,
    'red-pepper': 7,
    'yellow-pepper': 7,
    'cabbage': 7,
    'red-cabbage': 7,
    'celery': 7,
    'cauliflower': 7,
    'romaine': 7,
    'iceberg-lettuce': 7,
    'carrot': 14,
    'beetroot': 14,
    'coriander': 14,
    'parsley': 14,
    'broccoli': 3,
    'spring-onion': 3,
    'zucchini': 3,
    'mushrooms': 2,
    'milk': 5,
    'sour-cream': 28,
    'butter': 14,
    'parmesan': 42,
    'pecorino': 42,
    'cheddar': 42,
  };
}
