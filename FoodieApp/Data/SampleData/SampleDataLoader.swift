//
//  SampleDataLoader.swift
//  Foodie
//
//  Loads sample data for the app
//

import Foundation

class SampleDataLoader {
    static let shared = SampleDataLoader()
    
    private init() {}
    
    lazy var cultures: [Culture] = {
        [
            Culture(id: "turkish", name: "Turkish", imageName: "turkish"),
            Culture(id: "italian", name: "Italian", imageName: "italian"),
            Culture(id: "japanese", name: "Japanese", imageName: "japanese"),
            Culture(id: "mexican", name: "Mexican", imageName: "mexican"),
            Culture(id: "indian", name: "Indian", imageName: "indian"),
            Culture(id: "french", name: "French", imageName: "french")
        ]
    }()
    
    lazy var recipes: [Recipe] = {
        [
            // Turkish recipes
            Recipe(
                id: "turkish-1",
                cultureId: "turkish",
                title: "Turkish Lamb Kebab",
                imageName: "turkish-kebab",
                description: "A traditional Turkish kebab made with tender lamb, marinated in aromatic spices and grilled to perfection. Served with fresh vegetables and yogurt sauce.",
                requiredIngredients: ["Lamb", "Onion", "Garlic", "Yogurt", "Olive Oil", "Lemon"],
                steps: [
                    RecipeStep(id: "t1-s1", order: 1, text: "Cut lamb into cubes and place in a bowl", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t1-s2", order: 2, text: "Mix onion, garlic, olive oil, and lemon juice in a separate bowl", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t1-s3", order: 3, text: "Marinate lamb in the mixture for at least 2 hours", durationSeconds: 7200, isStoveStep: false),
                    RecipeStep(id: "t1-s4", order: 4, text: "Thread lamb onto skewers", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t1-s5", order: 5, text: "Grill kebabs over medium-high heat, turning occasionally", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "t1-s6", order: 6, text: "Serve with yogurt sauce and fresh vegetables", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 150
            ),
            Recipe(
                id: "turkish-2",
                cultureId: "turkish",
                title: "Baklava",
                imageName: "baklava",
                description: "Sweet, flaky pastry filled with chopped nuts and sweetened with honey syrup. A classic Turkish dessert.",
                requiredIngredients: ["Phyllo Dough", "Walnuts", "Butter", "Honey", "Sugar", "Cinnamon"],
                steps: [
                    RecipeStep(id: "t2-s1", order: 1, text: "Preheat oven to 350°F (175°C)", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t2-s2", order: 2, text: "Chop walnuts and mix with cinnamon", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t2-s3", order: 3, text: "Layer phyllo dough sheets with melted butter", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t2-s4", order: 4, text: "Spread walnut mixture between layers", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t2-s5", order: 5, text: "Bake in preheated oven until golden brown", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "t2-s6", order: 6, text: "Pour honey syrup over hot baklava", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            
            // Italian recipes
            Recipe(
                id: "italian-1",
                cultureId: "italian",
                title: "Classic Margherita Pizza",
                imageName: "margherita-pizza",
                description: "The quintessential Italian pizza with fresh mozzarella, tomato sauce, and basil. Simple, fresh, and delicious.",
                requiredIngredients: ["Pizza Dough", "Tomato Sauce", "Mozzarella", "Basil", "Olive Oil", "Salt"],
                steps: [
                    RecipeStep(id: "i1-s1", order: 1, text: "Preheat oven to 475°F (245°C)", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i1-s2", order: 2, text: "Roll out pizza dough on a floured surface", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i1-s3", order: 3, text: "Spread tomato sauce evenly over dough", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i1-s4", order: 4, text: "Add mozzarella slices", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i1-s5", order: 5, text: "Bake pizza for 10-12 minutes until crust is golden", durationSeconds: 660, isStoveStep: true),
                    RecipeStep(id: "i1-s6", order: 6, text: "Top with fresh basil leaves and drizzle with olive oil", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 25
            ),
            Recipe(
                id: "italian-2",
                cultureId: "italian",
                title: "Spaghetti Carbonara",
                imageName: "carbonara",
                description: "Creamy Roman pasta dish with eggs, cheese, pancetta, and black pepper. No cream needed!",
                requiredIngredients: ["Spaghetti", "Eggs", "Parmesan", "Pancetta", "Black Pepper", "Garlic"],
                steps: [
                    RecipeStep(id: "i2-s1", order: 1, text: "Bring large pot of salted water to boil", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i2-s2", order: 2, text: "Cook spaghetti according to package directions", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i2-s3", order: 3, text: "Cook pancetta in a large pan until crispy", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "i2-s4", order: 4, text: "Whisk eggs with grated parmesan and black pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i2-s5", order: 5, text: "Toss hot pasta with pancetta, then mix in egg mixture off heat", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i2-s6", order: 6, text: "Serve immediately with extra parmesan", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 20
            ),
            
            // Japanese recipes
            Recipe(
                id: "japanese-1",
                cultureId: "japanese",
                title: "Chicken Teriyaki",
                imageName: "teriyaki",
                description: "Tender chicken glazed with sweet and savory teriyaki sauce. A popular Japanese dish that's easy to make at home.",
                requiredIngredients: ["Chicken Breast", "Soy Sauce", "Mirin", "Sugar", "Ginger", "Garlic"],
                steps: [
                    RecipeStep(id: "j1-s1", order: 1, text: "Mix soy sauce, mirin, sugar, ginger, and garlic for teriyaki sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j1-s2", order: 2, text: "Cut chicken into bite-sized pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j1-s3", order: 3, text: "Cook chicken in a pan over medium heat until browned", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "j1-s4", order: 4, text: "Pour teriyaki sauce over chicken", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j1-s5", order: 5, text: "Simmer until sauce thickens and glazes the chicken", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j1-s6", order: 6, text: "Serve over rice with steamed vegetables", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 25
            ),
            Recipe(
                id: "japanese-2",
                cultureId: "japanese",
                title: "Miso Soup",
                imageName: "miso-soup",
                description: "Traditional Japanese soup made with miso paste, dashi stock, and tofu. A comforting start to any meal.",
                requiredIngredients: ["Miso Paste", "Dashi Stock", "Tofu", "Wakame", "Green Onions"],
                steps: [
                    RecipeStep(id: "j2-s1", order: 1, text: "Heat dashi stock in a pot", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j2-s2", order: 2, text: "Cut tofu into small cubes", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j2-s3", order: 3, text: "Add wakame to the stock", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j2-s4", order: 4, text: "Bring stock to a gentle simmer", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "j2-s5", order: 5, text: "Dissolve miso paste in a small amount of stock, then add to pot", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j2-s6", order: 6, text: "Add tofu and simmer for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "j2-s7", order: 7, text: "Garnish with green onions and serve", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            
            // Additional Turkish recipes (10 more)
            Recipe(
                id: "turkish-3",
                cultureId: "turkish",
                title: "İskender Kebab",
                imageName: "iskender-kebab",
                description: "Famous Bursa-style kebab with döner meat, served over pita bread with tomato sauce and melted butter, topped with yogurt.",
                requiredIngredients: ["Döner Meat", "Pita Bread", "Tomato Sauce", "Butter", "Yogurt", "Red Pepper"],
                steps: [
                    RecipeStep(id: "t3-s1", order: 1, text: "Slice pita bread into bite-sized pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t3-s2", order: 2, text: "Heat tomato sauce in a pan", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "t3-s3", order: 3, text: "Arrange pita pieces on serving plate", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t3-s4", order: 4, text: "Heat döner meat in a pan until warm", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "t3-s5", order: 5, text: "Place meat over pita, pour hot tomato sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t3-s6", order: 6, text: "Drizzle melted butter and top with yogurt", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "turkish-4",
                cultureId: "turkish",
                title: "Manti (Turkish Dumplings)",
                imageName: "manti",
                description: "Tiny Turkish dumplings filled with spiced ground meat, served with garlic yogurt and melted butter with paprika.",
                requiredIngredients: ["Flour", "Ground Beef", "Onion", "Garlic", "Yogurt", "Butter", "Paprika"],
                steps: [
                    RecipeStep(id: "t4-s1", order: 1, text: "Mix flour, water, and salt to make dough", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t4-s2", order: 2, text: "Let dough rest for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "t4-s3", order: 3, text: "Mix ground beef, grated onion, salt, and pepper for filling", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t4-s4", order: 4, text: "Roll dough thin and cut into small squares", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t4-s5", order: 5, text: "Place filling in center of each square and fold", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t4-s6", order: 6, text: "Boil manti in salted water until they float", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t4-s7", order: 7, text: "Serve with garlic yogurt and melted butter with paprika", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "turkish-5",
                cultureId: "turkish",
                title: "Lahmacun",
                imageName: "lahmacun",
                description: "Turkish flatbread topped with spiced minced meat, vegetables, and herbs. Often called Turkish pizza.",
                requiredIngredients: ["Flour", "Yeast", "Ground Lamb", "Tomato", "Bell Pepper", "Onion", "Parsley", "Spices"],
                steps: [
                    RecipeStep(id: "t5-s1", order: 1, text: "Prepare dough with flour, yeast, water, and salt", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t5-s2", order: 2, text: "Let dough rise for 1 hour", durationSeconds: 3600, isStoveStep: false),
                    RecipeStep(id: "t5-s3", order: 3, text: "Blend tomato, bell pepper, onion, and spices for topping", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t5-s4", order: 4, text: "Mix ground lamb with vegetable mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t5-s5", order: 5, text: "Roll out dough into thin circles", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t5-s6", order: 6, text: "Spread meat mixture on dough", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t5-s7", order: 7, text: "Bake in preheated oven at 450°F until crispy", durationSeconds: 480, isStoveStep: true),
                    RecipeStep(id: "t5-s8", order: 8, text: "Garnish with fresh parsley and lemon", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "turkish-6",
                cultureId: "turkish",
                title: "Köfte (Turkish Meatballs)",
                imageName: "kofte",
                description: "Seasoned meatballs made with ground beef or lamb, served with rice, bulgur, or in a sandwich.",
                requiredIngredients: ["Ground Beef", "Onion", "Breadcrumbs", "Egg", "Parsley", "Cumin", "Paprika"],
                steps: [
                    RecipeStep(id: "t6-s1", order: 1, text: "Grate onion and squeeze out excess water", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t6-s2", order: 2, text: "Mix ground beef, onion, breadcrumbs, egg, and spices", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t6-s3", order: 3, text: "Knead mixture until well combined", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t6-s4", order: 4, text: "Shape into oval meatballs", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t6-s5", order: 5, text: "Cook köfte in a pan with oil until browned on all sides", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t6-s6", order: 6, text: "Add a little water and simmer for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t6-s7", order: 7, text: "Serve with rice or in bread with vegetables", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 35
            ),
            Recipe(
                id: "turkish-7",
                cultureId: "turkish",
                title: "Imam Bayildi",
                imageName: "imam-bayildi",
                description: "Stuffed eggplant dish with tomatoes, onions, and garlic, cooked slowly in olive oil. A classic Turkish vegetarian dish.",
                requiredIngredients: ["Eggplant", "Tomatoes", "Onions", "Garlic", "Olive Oil", "Parsley", "Sugar"],
                steps: [
                    RecipeStep(id: "t7-s1", order: 1, text: "Cut eggplants lengthwise and score the flesh", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t7-s2", order: 2, text: "Salt eggplants and let sit for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "t7-s3", order: 3, text: "Rinse and pat dry eggplants", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t7-s4", order: 4, text: "Fry eggplants in olive oil until golden", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t7-s5", order: 5, text: "Sauté onions and garlic until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "t7-s6", order: 6, text: "Add chopped tomatoes and cook until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "t7-s7", order: 7, text: "Stuff eggplants with tomato mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t7-s8", order: 8, text: "Bake in oven at 350°F for 45 minutes", durationSeconds: 2700, isStoveStep: true),
                    RecipeStep(id: "t7-s9", order: 9, text: "Serve cold or at room temperature with parsley", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "turkish-8",
                cultureId: "turkish",
                title: "Pide (Turkish Flatbread)",
                imageName: "pide",
                description: "Soft, boat-shaped bread topped with various fillings like cheese, meat, or vegetables. A staple of Turkish cuisine.",
                requiredIngredients: ["Flour", "Yeast", "Feta Cheese", "Egg", "Sesame Seeds", "Olive Oil"],
                steps: [
                    RecipeStep(id: "t8-s1", order: 1, text: "Prepare dough with flour, yeast, water, and salt", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s2", order: 2, text: "Knead dough until smooth and elastic", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s3", order: 3, text: "Let dough rise for 1 hour", durationSeconds: 3600, isStoveStep: false),
                    RecipeStep(id: "t8-s4", order: 4, text: "Divide dough and shape into oval boats", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s5", order: 5, text: "Fill with crumbled feta cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s6", order: 6, text: "Pinch edges to form boat shape", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s7", order: 7, text: "Brush with egg wash and sprinkle sesame seeds", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t8-s8", order: 8, text: "Bake at 450°F for 12-15 minutes until golden", durationSeconds: 780, isStoveStep: true)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "turkish-9",
                cultureId: "turkish",
                title: "Menemen",
                imageName: "menemen",
                description: "Traditional Turkish scrambled eggs with tomatoes, peppers, and onions. A popular breakfast dish.",
                requiredIngredients: ["Eggs", "Tomatoes", "Green Peppers", "Onion", "Olive Oil", "Red Pepper Flakes"],
                steps: [
                    RecipeStep(id: "t9-s1", order: 1, text: "Heat olive oil in a pan", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t9-s2", order: 2, text: "Sauté chopped onions until translucent", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "t9-s3", order: 3, text: "Add diced green peppers and cook for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "t9-s4", order: 4, text: "Add chopped tomatoes and cook until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "t9-s5", order: 5, text: "Season with salt, pepper, and red pepper flakes", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t9-s6", order: 6, text: "Crack eggs directly into pan and scramble gently", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "t9-s7", order: 7, text: "Serve hot with bread", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "turkish-10",
                cultureId: "turkish",
                title: "Şiş Kebab",
                imageName: "sis-kebab",
                description: "Marinated cubes of meat grilled on skewers. One of the most popular Turkish kebabs.",
                requiredIngredients: ["Lamb or Beef", "Onion", "Olive Oil", "Lemon", "Yogurt", "Garlic", "Oregano"],
                steps: [
                    RecipeStep(id: "t10-s1", order: 1, text: "Cut meat into 1-inch cubes", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t10-s2", order: 2, text: "Mix olive oil, lemon juice, yogurt, garlic, and oregano for marinade", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t10-s3", order: 3, text: "Marinate meat for at least 4 hours", durationSeconds: 14400, isStoveStep: false),
                    RecipeStep(id: "t10-s4", order: 4, text: "Thread meat onto skewers", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t10-s5", order: 5, text: "Grill over medium-high heat, turning every 2 minutes", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "t10-s6", order: 6, text: "Serve with rice, grilled vegetables, and yogurt sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 270
            ),
            Recipe(
                id: "turkish-11",
                cultureId: "turkish",
                title: "Dolma (Stuffed Grape Leaves)",
                imageName: "dolma",
                description: "Grape leaves stuffed with rice, herbs, and sometimes meat, cooked in olive oil. A beloved Turkish dish.",
                requiredIngredients: ["Grape Leaves", "Rice", "Onion", "Pine Nuts", "Currants", "Dill", "Mint", "Olive Oil"],
                steps: [
                    RecipeStep(id: "t11-s1", order: 1, text: "Rinse grape leaves and blanch in boiling water", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "t11-s2", order: 2, text: "Sauté onions and pine nuts until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "t11-s3", order: 3, text: "Mix rice, sautéed mixture, currants, dill, and mint", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t11-s4", order: 4, text: "Place filling on each grape leaf and roll tightly", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t11-s5", order: 5, text: "Arrange dolma in a pot, seam side down", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t11-s6", order: 6, text: "Add water and olive oil, cover and simmer for 45 minutes", durationSeconds: 2700, isStoveStep: true),
                    RecipeStep(id: "t11-s7", order: 7, text: "Let cool and serve at room temperature", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 70
            ),
            Recipe(
                id: "turkish-12",
                cultureId: "turkish",
                title: "Karnıyarık",
                imageName: "karniyarik",
                description: "Split and stuffed eggplant baked with a rich tomato and meat filling. A hearty Turkish main course.",
                requiredIngredients: ["Eggplant", "Ground Beef", "Onions", "Tomatoes", "Bell Peppers", "Garlic", "Tomato Paste"],
                steps: [
                    RecipeStep(id: "t12-s1", order: 1, text: "Peel eggplants in stripes and score lengthwise", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t12-s2", order: 2, text: "Fry eggplants in oil until golden brown", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t12-s3", order: 3, text: "Sauté onions and ground beef until meat is browned", durationSeconds: 420, isStoveStep: true),
                    RecipeStep(id: "t12-s4", order: 4, text: "Add diced tomatoes, bell peppers, and tomato paste", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t12-s5", order: 5, text: "Cook filling for 10 minutes until vegetables are soft", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "t12-s6", order: 6, text: "Split eggplants and stuff with meat mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "t12-s7", order: 7, text: "Top with tomato slices and bake at 375°F for 30 minutes", durationSeconds: 1800, isStoveStep: true)
                ],
                totalTimeMinutes: 60
            ),
            
            // Additional Italian recipes (10 more)
            Recipe(
                id: "italian-3",
                cultureId: "italian",
                title: "Risotto alla Milanese",
                imageName: "risotto-milanese",
                description: "Creamy Italian rice dish from Milan, flavored with saffron and finished with butter and parmesan.",
                requiredIngredients: ["Arborio Rice", "Saffron", "Onion", "White Wine", "Chicken Stock", "Butter", "Parmesan"],
                steps: [
                    RecipeStep(id: "i3-s1", order: 1, text: "Heat chicken stock in a separate pot and keep warm", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i3-s2", order: 2, text: "Sauté finely chopped onion in butter until translucent", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "i3-s3", order: 3, text: "Add rice and toast for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "i3-s4", order: 4, text: "Add white wine and stir until absorbed", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "i3-s5", order: 5, text: "Add warm stock one ladle at a time, stirring constantly", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "i3-s6", order: 6, text: "Dissolve saffron in hot stock and add to risotto", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i3-s7", order: 7, text: "Finish with butter and grated parmesan, stir vigorously", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 30
            ),
            Recipe(
                id: "italian-4",
                cultureId: "italian",
                title: "Osso Buco",
                imageName: "osso-buco",
                description: "Milanese specialty of braised veal shanks cooked slowly with vegetables, white wine, and broth.",
                requiredIngredients: ["Veal Shanks", "Onion", "Carrot", "Celery", "White Wine", "Tomato Paste", "Beef Stock", "Gremolata"],
                steps: [
                    RecipeStep(id: "i4-s1", order: 1, text: "Season veal shanks with salt and pepper, dust with flour", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i4-s2", order: 2, text: "Brown shanks in a large pot on all sides", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i4-s3", order: 3, text: "Remove shanks and sauté diced vegetables until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "i4-s4", order: 4, text: "Add tomato paste and cook for 1 minute", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "i4-s5", order: 5, text: "Return shanks, add wine and let it reduce", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "i4-s6", order: 6, text: "Add stock, cover and braise in oven at 325°F for 2 hours", durationSeconds: 7200, isStoveStep: true),
                    RecipeStep(id: "i4-s7", order: 7, text: "Serve with gremolata and risotto", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 150
            ),
            Recipe(
                id: "italian-5",
                cultureId: "italian",
                title: "Lasagna",
                imageName: "lasagna",
                description: "Layered pasta dish with meat sauce, béchamel, and cheese. A classic Italian comfort food.",
                requiredIngredients: ["Lasagna Noodles", "Ground Beef", "Tomato Sauce", "Mozzarella", "Parmesan", "Ricotta", "Onion", "Garlic"],
                steps: [
                    RecipeStep(id: "i5-s1", order: 1, text: "Cook lasagna noodles according to package, drain and set aside", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i5-s2", order: 2, text: "Sauté onion and garlic until fragrant", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "i5-s3", order: 3, text: "Brown ground beef and add tomato sauce, simmer for 20 minutes", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "i5-s4", order: 4, text: "Mix ricotta with egg and parmesan", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i5-s5", order: 5, text: "Layer noodles, meat sauce, ricotta mixture, and mozzarella", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i5-s6", order: 6, text: "Repeat layers, ending with cheese on top", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i5-s7", order: 7, text: "Bake covered at 375°F for 25 minutes", durationSeconds: 1500, isStoveStep: true),
                    RecipeStep(id: "i5-s8", order: 8, text: "Uncover and bake for 15 more minutes until bubbly", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "i5-s9", order: 9, text: "Let rest for 10 minutes before serving", durationSeconds: 600, isStoveStep: false)
                ],
                totalTimeMinutes: 75
            ),
            Recipe(
                id: "italian-6",
                cultureId: "italian",
                title: "Chicken Parmigiana",
                imageName: "chicken-parm",
                description: "Breaded chicken cutlets topped with marinara sauce and melted mozzarella. An Italian-American favorite.",
                requiredIngredients: ["Chicken Breast", "Breadcrumbs", "Eggs", "Flour", "Marinara Sauce", "Mozzarella", "Parmesan", "Basil"],
                steps: [
                    RecipeStep(id: "i6-s1", order: 1, text: "Pound chicken breasts to even thickness", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i6-s2", order: 2, text: "Dredge in flour, then egg, then breadcrumbs", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i6-s3", order: 3, text: "Fry chicken in oil until golden brown on both sides", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i6-s4", order: 4, text: "Place in baking dish and top with marinara sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i6-s5", order: 5, text: "Add mozzarella and parmesan cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i6-s6", order: 6, text: "Bake at 400°F until cheese is melted and bubbly", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i6-s7", order: 7, text: "Garnish with fresh basil and serve", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 30
            ),
            Recipe(
                id: "italian-7",
                cultureId: "italian",
                title: "Bruschetta",
                imageName: "bruschetta",
                description: "Toasted bread topped with fresh tomatoes, basil, garlic, and olive oil. A simple Italian appetizer.",
                requiredIngredients: ["Baguette", "Tomatoes", "Basil", "Garlic", "Olive Oil", "Balsamic Vinegar", "Salt"],
                steps: [
                    RecipeStep(id: "i7-s1", order: 1, text: "Dice tomatoes and mix with chopped basil", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i7-s2", order: 2, text: "Add minced garlic, olive oil, and salt", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i7-s3", order: 3, text: "Let tomato mixture marinate for 15 minutes", durationSeconds: 900, isStoveStep: false),
                    RecipeStep(id: "i7-s4", order: 4, text: "Slice baguette and brush with olive oil", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i7-s5", order: 5, text: "Toast bread in oven or grill until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "i7-s6", order: 6, text: "Rub warm bread with garlic clove", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i7-s7", order: 7, text: "Top with tomato mixture and drizzle with balsamic", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 25
            ),
            Recipe(
                id: "italian-8",
                cultureId: "italian",
                title: "Tiramisu",
                imageName: "tiramisu",
                description: "Classic Italian dessert with coffee-soaked ladyfingers layered with mascarpone cream.",
                requiredIngredients: ["Ladyfingers", "Mascarpone", "Eggs", "Sugar", "Coffee", "Cocoa Powder", "Marsala Wine"],
                steps: [
                    RecipeStep(id: "i8-s1", order: 1, text: "Brew strong coffee and let cool", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s2", order: 2, text: "Separate eggs and beat yolks with sugar until pale", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s3", order: 3, text: "Mix mascarpone into yolk mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s4", order: 4, text: "Whip egg whites to stiff peaks and fold into mascarpone", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s5", order: 5, text: "Dip ladyfingers quickly in coffee", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s6", order: 6, text: "Layer ladyfingers and mascarpone cream in dish", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i8-s7", order: 7, text: "Refrigerate for at least 4 hours", durationSeconds: 14400, isStoveStep: false),
                    RecipeStep(id: "i8-s8", order: 8, text: "Dust with cocoa powder before serving", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 270
            ),
            Recipe(
                id: "italian-9",
                cultureId: "italian",
                title: "Cacio e Pepe",
                imageName: "cacio-e-pepe",
                description: "Simple Roman pasta with just cheese and black pepper. Elegant in its simplicity.",
                requiredIngredients: ["Spaghetti", "Pecorino Romano", "Black Pepper", "Butter", "Pasta Water"],
                steps: [
                    RecipeStep(id: "i9-s1", order: 1, text: "Toast black peppercorns in a pan until fragrant", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "i9-s2", order: 2, text: "Coarsely grind toasted pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i9-s3", order: 3, text: "Cook spaghetti in salted water until al dente", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i9-s4", order: 4, text: "Reserve pasta water and drain pasta", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i9-s5", order: 5, text: "Melt butter in pan, add pepper and pasta water", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "i9-s6", order: 6, text: "Add pasta and toss, then add grated pecorino off heat", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i9-s7", order: 7, text: "Toss vigorously until creamy sauce forms", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "italian-10",
                cultureId: "italian",
                title: "Arancini",
                imageName: "arancini",
                description: "Crispy fried rice balls filled with cheese, meat, or vegetables. A popular Sicilian street food.",
                requiredIngredients: ["Arborio Rice", "Saffron", "Mozzarella", "Breadcrumbs", "Eggs", "Parmesan", "Peas"],
                steps: [
                    RecipeStep(id: "i10-s1", order: 1, text: "Cook risotto with saffron and let cool completely", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i10-s2", order: 2, text: "Mix cooled risotto with parmesan and egg", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i10-s3", order: 3, text: "Form rice into balls, stuffing center with mozzarella and peas", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i10-s4", order: 4, text: "Roll in flour, then egg, then breadcrumbs", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i10-s5", order: 5, text: "Refrigerate for 30 minutes to firm up", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "i10-s6", order: 6, text: "Deep fry until golden brown and crispy", durationSeconds: 360, isStoveStep: true),
                    RecipeStep(id: "i10-s7", order: 7, text: "Drain on paper towels and serve hot", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "italian-11",
                cultureId: "italian",
                title: "Fettuccine Alfredo",
                imageName: "fettuccine-alfredo",
                description: "Rich and creamy pasta dish with butter, cream, and parmesan. A Roman classic.",
                requiredIngredients: ["Fettuccine", "Butter", "Heavy Cream", "Parmesan", "Nutmeg", "Black Pepper"],
                steps: [
                    RecipeStep(id: "i11-s1", order: 1, text: "Cook fettuccine in salted water until al dente", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i11-s2", order: 2, text: "Melt butter in a large pan", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i11-s3", order: 3, text: "Add heavy cream and bring to a gentle simmer", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "i11-s4", order: 4, text: "Add grated parmesan and stir until melted", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "i11-s5", order: 5, text: "Season with nutmeg, salt, and pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i11-s6", order: 6, text: "Add drained pasta and toss to coat", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i11-s7", order: 7, text: "Serve immediately with extra parmesan", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "italian-12",
                cultureId: "italian",
                title: "Minestrone Soup",
                imageName: "minestrone",
                description: "Hearty vegetable soup with beans, pasta, and vegetables. A comforting Italian classic.",
                requiredIngredients: ["Cannellini Beans", "Pasta", "Tomatoes", "Carrots", "Celery", "Zucchini", "Onion", "Garlic", "Vegetable Stock"],
                steps: [
                    RecipeStep(id: "i12-s1", order: 1, text: "Sauté onion, carrots, and celery until softened", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "i12-s2", order: 2, text: "Add garlic and cook for 1 minute", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "i12-s3", order: 3, text: "Add diced tomatoes and cook until they break down", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "i12-s4", order: 4, text: "Add vegetable stock and bring to a boil", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "i12-s5", order: 5, text: "Add beans and diced zucchini, simmer for 20 minutes", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "i12-s6", order: 6, text: "Add pasta and cook until al dente", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "i12-s7", order: 7, text: "Season with salt, pepper, and fresh herbs", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "i12-s8", order: 8, text: "Serve hot with grated parmesan", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 35
            ),
            
            // Indian recipes (10)
            Recipe(
                id: "indian-1",
                cultureId: "indian",
                title: "Butter Chicken",
                imageName: "butter-chicken",
                description: "Creamy tomato-based curry with tender chicken pieces. One of the most popular Indian dishes worldwide.",
                requiredIngredients: ["Chicken", "Tomatoes", "Onion", "Garlic", "Ginger", "Garam Masala", "Heavy Cream", "Butter"],
                steps: [
                    RecipeStep(id: "in1-s1", order: 1, text: "Marinate chicken in yogurt, lemon, and spices for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "in1-s2", order: 2, text: "Grill or pan-fry chicken until cooked through", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in1-s3", order: 3, text: "Sauté onions, garlic, and ginger until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in1-s4", order: 4, text: "Add tomatoes and cook until soft and pulpy", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in1-s5", order: 5, text: "Blend mixture into smooth sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in1-s6", order: 6, text: "Return sauce to pan, add spices and simmer for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in1-s7", order: 7, text: "Add chicken, cream, and butter, simmer for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in1-s8", order: 8, text: "Garnish with cilantro and serve with naan or rice", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "indian-2",
                cultureId: "indian",
                title: "Chicken Tikka Masala",
                imageName: "chicken-tikka-masala",
                description: "Tender chicken pieces in a rich, creamy tomato-based sauce with aromatic spices.",
                requiredIngredients: ["Chicken Breast", "Yogurt", "Tomato Sauce", "Heavy Cream", "Garam Masala", "Turmeric", "Cumin", "Coriander"],
                steps: [
                    RecipeStep(id: "in2-s1", order: 1, text: "Cut chicken into bite-sized pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in2-s2", order: 2, text: "Marinate in yogurt and spices for at least 2 hours", durationSeconds: 7200, isStoveStep: false),
                    RecipeStep(id: "in2-s3", order: 3, text: "Grill or bake chicken until charred and cooked", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "in2-s4", order: 4, text: "Sauté onions and spices until fragrant", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "in2-s5", order: 5, text: "Add tomato sauce and cook for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in2-s6", order: 6, text: "Add cream and simmer for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in2-s7", order: 7, text: "Add chicken pieces and heat through", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "in2-s8", order: 8, text: "Garnish with cilantro and serve", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 150
            ),
            Recipe(
                id: "indian-3",
                cultureId: "indian",
                title: "Biryani",
                imageName: "biryani",
                description: "Fragrant basmati rice layered with spiced meat and cooked together. A celebratory dish.",
                requiredIngredients: ["Basmati Rice", "Chicken or Lamb", "Onions", "Yogurt", "Saffron", "Garam Masala", "Mint", "Cilantro"],
                steps: [
                    RecipeStep(id: "in3-s1", order: 1, text: "Soak basmati rice for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "in3-s2", order: 2, text: "Marinate meat in yogurt and spices for 1 hour", durationSeconds: 3600, isStoveStep: false),
                    RecipeStep(id: "in3-s3", order: 3, text: "Fry sliced onions until golden brown and crispy", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in3-s4", order: 4, text: "Cook marinated meat until tender", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "in3-s5", order: 5, text: "Parboil rice until 70% cooked", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in3-s6", order: 6, text: "Layer rice and meat in heavy-bottomed pot", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in3-s7", order: 7, text: "Add saffron milk, fried onions, and herbs", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in3-s8", order: 8, text: "Seal pot and cook on low heat for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "in3-s9", order: 9, text: "Let rest for 10 minutes, then fluff and serve", durationSeconds: 600, isStoveStep: false)
                ],
                totalTimeMinutes: 120
            ),
            Recipe(
                id: "indian-4",
                cultureId: "indian",
                title: "Palak Paneer",
                imageName: "palak-paneer",
                description: "Creamy spinach curry with cubes of paneer cheese. A popular North Indian vegetarian dish.",
                requiredIngredients: ["Spinach", "Paneer", "Onion", "Tomatoes", "Garlic", "Ginger", "Garam Masala", "Cream"],
                steps: [
                    RecipeStep(id: "in4-s1", order: 1, text: "Blanch spinach in boiling water for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "in4-s2", order: 2, text: "Drain and blend spinach into smooth puree", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in4-s3", order: 3, text: "Cut paneer into cubes and lightly fry until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in4-s4", order: 4, text: "Sauté onions, garlic, and ginger until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in4-s5", order: 5, text: "Add tomatoes and cook until mushy", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in4-s6", order: 6, text: "Add spinach puree and spices, simmer for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in4-s7", order: 7, text: "Add paneer and cream, simmer for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in4-s8", order: 8, text: "Serve hot with naan or rice", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 30
            ),
            Recipe(
                id: "indian-5",
                cultureId: "indian",
                title: "Chana Masala",
                imageName: "chana-masala",
                description: "Spicy chickpea curry with tomatoes and aromatic spices. A staple North Indian dish.",
                requiredIngredients: ["Chickpeas", "Tomatoes", "Onion", "Garlic", "Ginger", "Cumin", "Coriander", "Turmeric", "Garam Masala"],
                steps: [
                    RecipeStep(id: "in5-s1", order: 1, text: "Soak chickpeas overnight or use canned", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in5-s2", order: 2, text: "Cook chickpeas until tender if using dried", durationSeconds: 3600, isStoveStep: true),
                    RecipeStep(id: "in5-s3", order: 3, text: "Sauté onions until golden brown", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in5-s4", order: 4, text: "Add garlic, ginger, and spices, cook for 1 minute", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "in5-s5", order: 5, text: "Add tomatoes and cook until oil separates", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in5-s6", order: 6, text: "Add chickpeas and water, simmer for 20 minutes", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "in5-s7", order: 7, text: "Mash some chickpeas to thicken the curry", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in5-s8", order: 8, text: "Garnish with cilantro and serve", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 75
            ),
            Recipe(
                id: "indian-6",
                cultureId: "indian",
                title: "Tandoori Chicken",
                imageName: "tandoori-chicken",
                description: "Yogurt-marinated chicken cooked in a tandoor or oven, with a distinctive red color and smoky flavor.",
                requiredIngredients: ["Chicken", "Yogurt", "Lemon", "Garam Masala", "Turmeric", "Paprika", "Cumin", "Coriander", "Ginger", "Garlic"],
                steps: [
                    RecipeStep(id: "in6-s1", order: 1, text: "Make deep cuts in chicken pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in6-s2", order: 2, text: "Mix yogurt with all spices, lemon, and salt", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in6-s3", order: 3, text: "Coat chicken thoroughly with marinade", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in6-s4", order: 4, text: "Marinate in refrigerator for at least 4 hours", durationSeconds: 14400, isStoveStep: false),
                    RecipeStep(id: "in6-s5", order: 5, text: "Preheat oven to 450°F or prepare grill", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in6-s6", order: 6, text: "Cook chicken for 25-30 minutes, turning halfway", durationSeconds: 1650, isStoveStep: true),
                    RecipeStep(id: "in6-s7", order: 7, text: "Brush with oil and cook 5 more minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in6-s8", order: 8, text: "Serve with lemon wedges and onion rings", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 270
            ),
            Recipe(
                id: "indian-7",
                cultureId: "indian",
                title: "Dal Makhani",
                imageName: "dal-makhani",
                description: "Creamy black lentils cooked slowly with butter and cream. A rich and indulgent Punjabi dish.",
                requiredIngredients: ["Black Lentils", "Kidney Beans", "Onion", "Tomatoes", "Butter", "Cream", "Garam Masala", "Ginger", "Garlic"],
                steps: [
                    RecipeStep(id: "in7-s1", order: 1, text: "Soak lentils and beans overnight", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in7-s2", order: 2, text: "Pressure cook lentils and beans until very soft", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "in7-s3", order: 3, text: "Sauté onions, ginger, and garlic until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in7-s4", order: 4, text: "Add tomatoes and spices, cook until oil separates", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in7-s5", order: 5, text: "Add cooked lentils and beans with their water", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in7-s6", order: 6, text: "Simmer on low heat for 30 minutes, stirring occasionally", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "in7-s7", order: 7, text: "Add butter and cream, simmer for 10 more minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in7-s8", order: 8, text: "Garnish with cream and serve hot", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "indian-8",
                cultureId: "indian",
                title: "Samosas",
                imageName: "samosas",
                description: "Crispy fried pastries filled with spiced potatoes and peas. A popular Indian snack.",
                requiredIngredients: ["Flour", "Potatoes", "Peas", "Cumin", "Coriander", "Garam Masala", "Oil"],
                steps: [
                    RecipeStep(id: "in8-s1", order: 1, text: "Make dough with flour, oil, and water, let rest 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "in8-s2", order: 2, text: "Boil potatoes until tender, then mash coarsely", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "in8-s3", order: 3, text: "Sauté cumin seeds until fragrant", durationSeconds: 30, isStoveStep: true),
                    RecipeStep(id: "in8-s4", order: 4, text: "Add peas and cook for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "in8-s5", order: 5, text: "Mix with potatoes and spices, let cool", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in8-s6", order: 6, text: "Roll dough and cut into circles, fill with potato mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in8-s7", order: 7, text: "Fold into triangle shape and seal edges", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in8-s8", order: 8, text: "Deep fry until golden brown and crispy", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in8-s9", order: 9, text: "Serve hot with chutney", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "indian-9",
                cultureId: "indian",
                title: "Rogan Josh",
                imageName: "rogan-josh",
                description: "Aromatic lamb curry from Kashmir with a rich, red sauce. A signature dish of Kashmiri cuisine.",
                requiredIngredients: ["Lamb", "Yogurt", "Onions", "Tomatoes", "Ginger", "Garlic", "Kashmiri Red Chili", "Garam Masala", "Fennel"],
                steps: [
                    RecipeStep(id: "in9-s1", order: 1, text: "Cut lamb into chunks and marinate in yogurt and spices", durationSeconds: 3600, isStoveStep: false),
                    RecipeStep(id: "in9-s2", order: 2, text: "Sauté whole spices until fragrant", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "in9-s3", order: 3, text: "Add sliced onions and cook until golden", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in9-s4", order: 4, text: "Add ginger-garlic paste and cook for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "in9-s5", order: 5, text: "Add marinated lamb and brown on all sides", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in9-s6", order: 6, text: "Add tomatoes and cook until oil separates", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "in9-s7", order: 7, text: "Add water, cover and simmer for 1.5 hours until tender", durationSeconds: 5400, isStoveStep: true),
                    RecipeStep(id: "in9-s8", order: 8, text: "Garnish with fresh cilantro and serve", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 120
            ),
            Recipe(
                id: "indian-10",
                cultureId: "indian",
                title: "Aloo Gobi",
                imageName: "aloo-gobi",
                description: "Simple and flavorful dish of potatoes and cauliflower cooked with Indian spices. A North Indian favorite.",
                requiredIngredients: ["Potatoes", "Cauliflower", "Onion", "Tomatoes", "Turmeric", "Cumin", "Coriander", "Garam Masala", "Ginger", "Garlic"],
                steps: [
                    RecipeStep(id: "in10-s1", order: 1, text: "Cut potatoes and cauliflower into florets", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in10-s2", order: 2, text: "Heat oil and add cumin seeds until they splutter", durationSeconds: 30, isStoveStep: true),
                    RecipeStep(id: "in10-s3", order: 3, text: "Add onions and sauté until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in10-s4", order: 4, text: "Add ginger, garlic, and spices, cook for 1 minute", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "in10-s5", order: 5, text: "Add potatoes and cook for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "in10-s6", order: 6, text: "Add cauliflower and tomatoes, mix well", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "in10-s7", order: 7, text: "Cover and cook on low heat for 20 minutes", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "in10-s8", order: 8, text: "Garnish with cilantro and serve hot", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 35
            ),
            
            // Mexican recipes (10)
            Recipe(
                id: "mexican-1",
                cultureId: "mexican",
                title: "Chicken Enchiladas",
                imageName: "chicken-enchiladas",
                description: "Tortillas filled with shredded chicken, rolled and covered in sauce and cheese. A classic Mexican comfort food.",
                requiredIngredients: ["Chicken", "Tortillas", "Enchilada Sauce", "Cheese", "Onion", "Cilantro", "Sour Cream"],
                steps: [
                    RecipeStep(id: "m1-s1", order: 1, text: "Cook and shred chicken", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "m1-s2", order: 2, text: "Mix chicken with diced onions and some sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m1-s3", order: 3, text: "Warm tortillas to make them pliable", durationSeconds: 30, isStoveStep: true),
                    RecipeStep(id: "m1-s4", order: 4, text: "Fill each tortilla with chicken mixture and roll", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m1-s5", order: 5, text: "Place seam-side down in baking dish", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m1-s6", order: 6, text: "Cover with enchilada sauce and cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m1-s7", order: 7, text: "Bake at 350°F for 20 minutes until bubbly", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "m1-s8", order: 8, text: "Garnish with cilantro and serve with sour cream", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 45
            ),
            Recipe(
                id: "mexican-2",
                cultureId: "mexican",
                title: "Carnitas",
                imageName: "carnitas",
                description: "Slow-cooked pork that's crispy on the outside and tender inside. Perfect for tacos.",
                requiredIngredients: ["Pork Shoulder", "Orange Juice", "Lime", "Garlic", "Cumin", "Oregano", "Bay Leaves"],
                steps: [
                    RecipeStep(id: "m2-s1", order: 1, text: "Cut pork into large chunks", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m2-s2", order: 2, text: "Season with salt, pepper, cumin, and oregano", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m2-s3", order: 3, text: "Place in Dutch oven with orange juice, lime, garlic, and bay leaves", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m2-s4", order: 4, text: "Cover and cook in oven at 325°F for 3 hours", durationSeconds: 10800, isStoveStep: true),
                    RecipeStep(id: "m2-s5", order: 5, text: "Remove lid and increase heat to 400°F", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m2-s6", order: 6, text: "Cook for 30 more minutes until crispy", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "m2-s7", order: 7, text: "Shred meat and serve in tacos with onions and cilantro", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 210
            ),
            Recipe(
                id: "mexican-3",
                cultureId: "mexican",
                title: "Chiles Rellenos",
                imageName: "chiles-rellenos",
                description: "Poblano peppers stuffed with cheese, battered and fried. A traditional Mexican dish.",
                requiredIngredients: ["Poblano Peppers", "Cheese", "Eggs", "Flour", "Tomato Sauce", "Onion", "Garlic"],
                steps: [
                    RecipeStep(id: "m3-s1", order: 1, text: "Roast poblano peppers until charred", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m3-s2", order: 2, text: "Steam peppers in a bag, then peel off skin", durationSeconds: 300, isStoveStep: false),
                    RecipeStep(id: "m3-s3", order: 3, text: "Make a slit and remove seeds carefully", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m3-s4", order: 4, text: "Stuff peppers with cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m3-s5", order: 5, text: "Separate eggs and whip whites to stiff peaks", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m3-s6", order: 6, text: "Fold in yolks and flour to make batter", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m3-s7", order: 7, text: "Dip peppers in flour, then batter, and fry until golden", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m3-s8", order: 8, text: "Serve with tomato sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 30
            ),
            Recipe(
                id: "mexican-4",
                cultureId: "mexican",
                title: "Pozole",
                imageName: "pozole",
                description: "Traditional Mexican soup with hominy and pork, garnished with radishes, cabbage, and lime.",
                requiredIngredients: ["Pork Shoulder", "Hominy", "Onion", "Garlic", "Chili Powder", "Oregano", "Cabbage", "Radishes", "Lime"],
                steps: [
                    RecipeStep(id: "m4-s1", order: 1, text: "Cook pork shoulder in water with onion and garlic for 2 hours", durationSeconds: 7200, isStoveStep: true),
                    RecipeStep(id: "m4-s2", order: 2, text: "Remove pork, shred, and return to broth", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m4-s3", order: 3, text: "Add hominy and bring to a boil", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "m4-s4", order: 4, text: "Add chili powder and oregano, simmer for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "m4-s5", order: 5, text: "Season with salt and pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m4-s6", order: 6, text: "Serve hot with shredded cabbage, radishes, and lime wedges", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 150
            ),
            Recipe(
                id: "mexican-5",
                cultureId: "mexican",
                title: "Mole Poblano",
                imageName: "mole-poblano",
                description: "Complex sauce with chocolate, chilies, and spices. Mexico's national dish served with chicken.",
                requiredIngredients: ["Chicken", "Dried Chilies", "Chocolate", "Tomatoes", "Onions", "Garlic", "Almonds", "Raisins", "Cinnamon"],
                steps: [
                    RecipeStep(id: "m5-s1", order: 1, text: "Toast dried chilies, seeds, and spices", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "m5-s2", order: 2, text: "Soak chilies in hot water for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "m5-s3", order: 3, text: "Roast tomatoes, onions, and garlic", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m5-s4", order: 4, text: "Blend all ingredients with soaked chilies into smooth paste", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m5-s5", order: 5, text: "Strain sauce through fine mesh", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m5-s6", order: 6, text: "Cook sauce in oil for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m5-s7", order: 7, text: "Add chicken and simmer for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "m5-s8", order: 8, text: "Serve over rice with sesame seeds", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "mexican-6",
                cultureId: "mexican",
                title: "Tamales",
                imageName: "tamales",
                description: "Masa dough filled with meat or cheese, wrapped in corn husks and steamed. A traditional Mexican dish.",
                requiredIngredients: ["Masa Harina", "Pork or Chicken", "Corn Husks", "Lard", "Chili Powder", "Cumin", "Garlic"],
                steps: [
                    RecipeStep(id: "m6-s1", order: 1, text: "Soak corn husks in warm water for 1 hour", durationSeconds: 3600, isStoveStep: false),
                    RecipeStep(id: "m6-s2", order: 2, text: "Cook and shred meat, season with spices", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "m6-s3", order: 3, text: "Mix masa with lard and broth until fluffy", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m6-s4", order: 4, text: "Spread masa on corn husk, add filling in center", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m6-s5", order: 5, text: "Fold husk to enclose filling", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m6-s6", order: 6, text: "Steam tamales for 1.5 hours", durationSeconds: 5400, isStoveStep: true),
                    RecipeStep(id: "m6-s7", order: 7, text: "Let rest for 10 minutes before serving", durationSeconds: 600, isStoveStep: false)
                ],
                totalTimeMinutes: 120
            ),
            Recipe(
                id: "mexican-7",
                cultureId: "mexican",
                title: "Chiles en Nogada",
                imageName: "chiles-en-nogada",
                description: "Poblano peppers stuffed with meat and fruits, covered in walnut sauce. A patriotic Mexican dish.",
                requiredIngredients: ["Poblano Peppers", "Ground Pork", "Fruits", "Walnuts", "Cream Cheese", "Pomegranate", "Parsley"],
                steps: [
                    RecipeStep(id: "m7-s1", order: 1, text: "Roast and peel poblano peppers", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m7-s2", order: 2, text: "Cook ground pork with onions and spices", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "m7-s3", order: 3, text: "Add diced fruits and cook for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "m7-s4", order: 4, text: "Stuff peppers with meat mixture", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m7-s5", order: 5, text: "Blend walnuts, cream cheese, and milk for sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m7-s6", order: 6, text: "Cover peppers with walnut sauce", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m7-s7", order: 7, text: "Garnish with pomegranate seeds and parsley", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 30
            ),
            Recipe(
                id: "mexican-8",
                cultureId: "mexican",
                title: "Quesadillas",
                imageName: "quesadillas",
                description: "Tortillas filled with cheese and other ingredients, folded and cooked until crispy. A quick Mexican favorite.",
                requiredIngredients: ["Tortillas", "Cheese", "Chicken", "Bell Peppers", "Onions", "Cilantro"],
                steps: [
                    RecipeStep(id: "m8-s1", order: 1, text: "Heat a large skillet or griddle", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m8-s2", order: 2, text: "Place tortilla in pan and add cheese and fillings to one half", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m8-s3", order: 3, text: "Fold tortilla over and cook for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "m8-s4", order: 4, text: "Flip and cook other side until golden and cheese is melted", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "m8-s5", order: 5, text: "Cut into wedges and serve with salsa and sour cream", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 10
            ),
            Recipe(
                id: "mexican-9",
                cultureId: "mexican",
                title: "Elote (Mexican Street Corn)",
                imageName: "elote",
                description: "Grilled corn on the cob slathered with mayo, cheese, and spices. A popular Mexican street food.",
                requiredIngredients: ["Corn", "Mayonnaise", "Cotija Cheese", "Lime", "Chili Powder", "Cilantro"],
                steps: [
                    RecipeStep(id: "m9-s1", order: 1, text: "Preheat grill to medium-high heat", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m9-s2", order: 2, text: "Grill corn, turning occasionally, until charred", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "m9-s3", order: 3, text: "Brush corn with mayonnaise", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m9-s4", order: 4, text: "Roll in crumbled cotija cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m9-s5", order: 5, text: "Sprinkle with chili powder and cilantro", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m9-s6", order: 6, text: "Serve with lime wedges", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 20
            ),
            Recipe(
                id: "mexican-10",
                cultureId: "mexican",
                title: "Flan",
                imageName: "flan",
                description: "Creamy caramel custard dessert. A classic Mexican sweet treat.",
                requiredIngredients: ["Eggs", "Condensed Milk", "Evaporated Milk", "Sugar", "Vanilla"],
                steps: [
                    RecipeStep(id: "m10-s1", order: 1, text: "Melt sugar in a pan until golden caramel", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "m10-s2", order: 2, text: "Pour caramel into ramekins, swirling to coat bottom", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m10-s3", order: 3, text: "Blend eggs, milks, and vanilla until smooth", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m10-s4", order: 4, text: "Strain mixture into ramekins", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m10-s5", order: 5, text: "Place ramekins in water bath", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "m10-s6", order: 6, text: "Bake at 350°F for 45 minutes until set", durationSeconds: 2700, isStoveStep: true),
                    RecipeStep(id: "m10-s7", order: 7, text: "Chill in refrigerator for at least 4 hours", durationSeconds: 14400, isStoveStep: false),
                    RecipeStep(id: "m10-s8", order: 8, text: "Invert onto plate to serve with caramel sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 270
            ),
            
            // Additional Japanese recipes (10 more)
            Recipe(
                id: "japanese-3",
                cultureId: "japanese",
                title: "Ramen",
                imageName: "ramen",
                description: "Rich, flavorful noodle soup with various toppings. A beloved Japanese comfort food.",
                requiredIngredients: ["Ramen Noodles", "Pork Belly", "Eggs", "Kombu", "Bonito Flakes", "Soy Sauce", "Mirin", "Green Onions"],
                steps: [
                    RecipeStep(id: "j3-s1", order: 1, text: "Make dashi stock with kombu and bonito flakes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "j3-s2", order: 2, text: "Cook pork belly until tender, then slice", durationSeconds: 3600, isStoveStep: true),
                    RecipeStep(id: "j3-s3", order: 3, text: "Soft boil eggs for 6 minutes, then marinate in soy mixture", durationSeconds: 360, isStoveStep: true),
                    RecipeStep(id: "j3-s4", order: 4, text: "Season dashi with soy sauce and mirin for broth", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j3-s5", order: 5, text: "Cook ramen noodles according to package", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "j3-s6", order: 6, text: "Assemble: noodles in bowl, add hot broth", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j3-s7", order: 7, text: "Top with pork, egg, green onions, and nori", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "japanese-4",
                cultureId: "japanese",
                title: "Sushi Rolls",
                imageName: "sushi-rolls",
                description: "Vinegared rice rolled with fish, vegetables, and nori. The art of Japanese cuisine.",
                requiredIngredients: ["Sushi Rice", "Nori", "Fish", "Cucumber", "Avocado", "Rice Vinegar", "Sugar", "Wasabi"],
                steps: [
                    RecipeStep(id: "j4-s1", order: 1, text: "Cook sushi rice and season with vinegar mixture", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "j4-s2", order: 2, text: "Let rice cool to room temperature", durationSeconds: 600, isStoveStep: false),
                    RecipeStep(id: "j4-s3", order: 3, text: "Cut fish and vegetables into strips", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j4-s4", order: 4, text: "Place nori on bamboo mat, spread rice evenly", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j4-s5", order: 5, text: "Add fillings in center, roll tightly", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j4-s6", order: 6, text: "Cut roll into pieces with sharp knife", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j4-s7", order: 7, text: "Serve with soy sauce, wasabi, and pickled ginger", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 40
            ),
            Recipe(
                id: "japanese-5",
                cultureId: "japanese",
                title: "Tonkatsu",
                imageName: "tonkatsu",
                description: "Breaded and deep-fried pork cutlet. A popular Japanese dish served with cabbage and tonkatsu sauce.",
                requiredIngredients: ["Pork Cutlets", "Flour", "Eggs", "Panko Breadcrumbs", "Cabbage", "Tonkatsu Sauce", "Rice"],
                steps: [
                    RecipeStep(id: "j5-s1", order: 1, text: "Pound pork cutlets to even thickness", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j5-s2", order: 2, text: "Season with salt and pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j5-s3", order: 3, text: "Dredge in flour, then egg, then panko", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j5-s4", order: 4, text: "Heat oil to 350°F", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j5-s5", order: 5, text: "Fry cutlets for 5-6 minutes until golden and cooked", durationSeconds: 360, isStoveStep: true),
                    RecipeStep(id: "j5-s6", order: 6, text: "Drain on paper towels and slice", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j5-s7", order: 7, text: "Serve with shredded cabbage, rice, and tonkatsu sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 25
            ),
            Recipe(
                id: "japanese-6",
                cultureId: "japanese",
                title: "Okonomiyaki",
                imageName: "okonomiyaki",
                description: "Savory Japanese pancake with cabbage and various toppings. Often called Japanese pizza.",
                requiredIngredients: ["Flour", "Eggs", "Cabbage", "Pork Belly", "Okonomiyaki Sauce", "Mayonnaise", "Bonito Flakes", "Green Onions"],
                steps: [
                    RecipeStep(id: "j6-s1", order: 1, text: "Mix flour, eggs, dashi, and shredded cabbage", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j6-s2", order: 2, text: "Heat griddle or large pan with oil", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j6-s3", order: 3, text: "Pour batter and shape into round pancake", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j6-s4", order: 4, text: "Place pork belly slices on top", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j6-s5", order: 5, text: "Cook for 5 minutes until bottom is golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j6-s6", order: 6, text: "Flip and cook other side for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j6-s7", order: 7, text: "Drizzle with okonomiyaki sauce and mayonnaise", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j6-s8", order: 8, text: "Top with bonito flakes and green onions", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 20
            ),
            Recipe(
                id: "japanese-7",
                cultureId: "japanese",
                title: "Yakitori",
                imageName: "yakitori",
                description: "Grilled chicken skewers glazed with tare sauce. A popular Japanese street food.",
                requiredIngredients: ["Chicken", "Soy Sauce", "Mirin", "Sake", "Sugar", "Green Onions"],
                steps: [
                    RecipeStep(id: "j7-s1", order: 1, text: "Cut chicken into bite-sized pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j7-s2", order: 2, text: "Thread chicken and green onions onto skewers", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j7-s3", order: 3, text: "Make tare sauce: simmer soy, mirin, sake, and sugar", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "j7-s4", order: 4, text: "Grill skewers, turning frequently", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "j7-s5", order: 5, text: "Brush with tare sauce and continue grilling", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j7-s6", order: 6, text: "Serve hot with extra tare sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 20
            ),
            Recipe(
                id: "japanese-8",
                cultureId: "japanese",
                title: "Katsu Curry",
                imageName: "katsu-curry",
                description: "Breaded pork cutlet served over rice with Japanese curry sauce. A fusion favorite.",
                requiredIngredients: ["Pork Cutlets", "Curry Roux", "Onions", "Carrots", "Potatoes", "Rice", "Panko"],
                steps: [
                    RecipeStep(id: "j8-s1", order: 1, text: "Cook rice and keep warm", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "j8-s2", order: 2, text: "Sauté onions, carrots, and potatoes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j8-s3", order: 3, text: "Add water and bring to a boil, simmer for 15 minutes", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "j8-s4", order: 4, text: "Add curry roux and simmer until thickened", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j8-s5", order: 5, text: "Bread and fry pork cutlets until golden", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "j8-s6", order: 6, text: "Slice cutlet and serve over rice with curry", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 40
            ),
            Recipe(
                id: "japanese-9",
                cultureId: "japanese",
                title: "Takoyaki",
                imageName: "takoyaki",
                description: "Round ball-shaped snacks with octopus pieces, cooked in special takoyaki pans. A popular Osaka street food.",
                requiredIngredients: ["Flour", "Eggs", "Dashi", "Octopus", "Green Onions", "Takoyaki Sauce", "Mayonnaise", "Bonito Flakes"],
                steps: [
                    RecipeStep(id: "j9-s1", order: 1, text: "Mix batter with flour, eggs, and dashi", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j9-s2", order: 2, text: "Cut octopus into small pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j9-s3", order: 3, text: "Heat takoyaki pan and oil each well", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j9-s4", order: 4, text: "Pour batter into wells, add octopus and green onions", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j9-s5", order: 5, text: "Cook for 2 minutes, then turn with skewers", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "j9-s6", order: 6, text: "Continue turning until round and golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "j9-s7", order: 7, text: "Drizzle with takoyaki sauce and mayonnaise", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j9-s8", order: 8, text: "Top with bonito flakes and serve hot", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "japanese-10",
                cultureId: "japanese",
                title: "Tempura",
                imageName: "tempura",
                description: "Light, crispy battered and fried seafood and vegetables. A delicate Japanese cooking technique.",
                requiredIngredients: ["Shrimp", "Vegetables", "Flour", "Egg", "Ice Water", "Tempura Dipping Sauce"],
                steps: [
                    RecipeStep(id: "j10-s1", order: 1, text: "Prepare vegetables and shrimp", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j10-s2", order: 2, text: "Mix ice-cold water with egg, add flour and mix lightly", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j10-s3", order: 3, text: "Heat oil to 350°F", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j10-s4", order: 4, text: "Dip ingredients in batter and fry until golden", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "j10-s5", order: 5, text: "Drain on paper towels", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j10-s6", order: 6, text: "Serve immediately with tempura dipping sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 20
            ),
            Recipe(
                id: "japanese-11",
                cultureId: "japanese",
                title: "Chawanmushi",
                imageName: "chawanmushi",
                description: "Delicate steamed egg custard with various ingredients. A refined Japanese appetizer.",
                requiredIngredients: ["Eggs", "Dashi", "Soy Sauce", "Mirin", "Chicken", "Shiitake Mushrooms", "Ginkgo Nuts"],
                steps: [
                    RecipeStep(id: "j11-s1", order: 1, text: "Beat eggs gently with dashi, soy sauce, and mirin", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j11-s2", order: 2, text: "Strain mixture through fine sieve", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j11-s3", order: 3, text: "Prepare small pieces of chicken and mushrooms", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j11-s4", order: 4, text: "Place ingredients in small cups", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j11-s5", order: 5, text: "Pour egg mixture over ingredients", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j11-s6", order: 6, text: "Cover with foil and steam for 15 minutes", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "j11-s7", order: 7, text: "Serve warm as appetizer", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 25
            ),
            Recipe(
                id: "japanese-12",
                cultureId: "japanese",
                title: "Karaage",
                imageName: "karaage",
                description: "Japanese-style fried chicken marinated in soy sauce and ginger. Crispy on the outside, juicy inside.",
                requiredIngredients: ["Chicken Thighs", "Soy Sauce", "Sake", "Ginger", "Garlic", "Potato Starch", "Lemon"],
                steps: [
                    RecipeStep(id: "j12-s1", order: 1, text: "Cut chicken into bite-sized pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j12-s2", order: 2, text: "Marinate in soy sauce, sake, ginger, and garlic for 30 minutes", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "j12-s3", order: 3, text: "Coat chicken pieces with potato starch", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j12-s4", order: 4, text: "Heat oil to 340°F", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "j12-s5", order: 5, text: "Fry chicken for 3-4 minutes until golden", durationSeconds: 240, isStoveStep: true),
                    RecipeStep(id: "j12-s6", order: 6, text: "Drain and let rest for 1 minute", durationSeconds: 60, isStoveStep: false),
                    RecipeStep(id: "j12-s7", order: 7, text: "Fry again for 1 minute until extra crispy", durationSeconds: 60, isStoveStep: true),
                    RecipeStep(id: "j12-s8", order: 8, text: "Serve hot with lemon wedges", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 35
            ),
            
            // French recipes (10)
            Recipe(
                id: "french-1",
                cultureId: "french",
                title: "Coq au Vin",
                imageName: "coq-au-vin",
                description: "Classic French dish of chicken braised in wine with mushrooms, onions, and bacon. A bistro favorite.",
                requiredIngredients: ["Chicken", "Red Wine", "Bacon", "Mushrooms", "Pearl Onions", "Carrots", "Thyme", "Bay Leaves"],
                steps: [
                    RecipeStep(id: "f1-s1", order: 1, text: "Marinate chicken in wine with herbs overnight", durationSeconds: 86400, isStoveStep: false),
                    RecipeStep(id: "f1-s2", order: 2, text: "Cook bacon until crispy, remove and set aside", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f1-s3", order: 3, text: "Brown chicken pieces in bacon fat", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "f1-s4", order: 4, text: "Sauté mushrooms and onions until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f1-s5", order: 5, text: "Return chicken, add wine marinade and vegetables", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f1-s6", order: 6, text: "Simmer covered for 1.5 hours until chicken is tender", durationSeconds: 5400, isStoveStep: true),
                    RecipeStep(id: "f1-s7", order: 7, text: "Serve with crusty bread or mashed potatoes", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 1440
            ),
            Recipe(
                id: "french-2",
                cultureId: "french",
                title: "Bouillabaisse",
                imageName: "bouillabaisse",
                description: "Provençal fish stew with various fish and shellfish, flavored with saffron and herbs.",
                requiredIngredients: ["Mixed Fish", "Shellfish", "Tomatoes", "Saffron", "Fennel", "Onion", "Garlic", "White Wine", "Herbs"],
                steps: [
                    RecipeStep(id: "f2-s1", order: 1, text: "Make fish stock with fish bones and heads", durationSeconds: 3600, isStoveStep: true),
                    RecipeStep(id: "f2-s2", order: 2, text: "Sauté fennel, onion, and garlic until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f2-s3", order: 3, text: "Add tomatoes and cook until broken down", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f2-s4", order: 4, text: "Add wine and fish stock, bring to a boil", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "f2-s5", order: 5, text: "Add saffron and herbs, simmer for 20 minutes", durationSeconds: 1200, isStoveStep: true),
                    RecipeStep(id: "f2-s6", order: 6, text: "Add firm fish first, cook for 5 minutes", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f2-s7", order: 7, text: "Add delicate fish and shellfish, cook for 3 minutes", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "f2-s8", order: 8, text: "Serve with rouille and crusty bread", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "french-3",
                cultureId: "french",
                title: "Ratatouille",
                imageName: "ratatouille",
                description: "Provençal vegetable stew with eggplant, zucchini, peppers, and tomatoes. A celebration of summer vegetables.",
                requiredIngredients: ["Eggplant", "Zucchini", "Bell Peppers", "Tomatoes", "Onion", "Garlic", "Herbs de Provence", "Olive Oil"],
                steps: [
                    RecipeStep(id: "f3-s1", order: 1, text: "Cut all vegetables into uniform pieces", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f3-s2", order: 2, text: "Salt eggplant and let sit for 30 minutes, then rinse", durationSeconds: 1800, isStoveStep: false),
                    RecipeStep(id: "f3-s3", order: 3, text: "Sauté each vegetable separately until tender", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "f3-s4", order: 4, text: "Sauté onions and garlic until soft", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f3-s5", order: 5, text: "Add tomatoes and cook until saucy", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f3-s6", order: 6, text: "Combine all vegetables, add herbs, and simmer for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "f3-s7", order: 7, text: "Serve warm or at room temperature", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "french-4",
                cultureId: "french",
                title: "Beef Bourguignon",
                imageName: "beef-bourguignon",
                description: "Rich beef stew braised in red wine with vegetables. A classic French comfort dish.",
                requiredIngredients: ["Beef Chuck", "Red Wine", "Bacon", "Mushrooms", "Pearl Onions", "Carrots", "Thyme", "Bay Leaves"],
                steps: [
                    RecipeStep(id: "f4-s1", order: 1, text: "Cut beef into large chunks and season", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f4-s2", order: 2, text: "Cook bacon until crispy, remove and set aside", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f4-s3", order: 3, text: "Brown beef in batches in bacon fat", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "f4-s4", order: 4, text: "Sauté vegetables until golden", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f4-s5", order: 5, text: "Return beef, add wine and stock, bring to a boil", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "f4-s6", order: 6, text: "Cover and braise in oven at 325°F for 3 hours", durationSeconds: 10800, isStoveStep: true),
                    RecipeStep(id: "f4-s7", order: 7, text: "Add mushrooms and onions, cook for 30 more minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "f4-s8", order: 8, text: "Serve hot with crusty bread or mashed potatoes", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 240
            ),
            Recipe(
                id: "french-5",
                cultureId: "french",
                title: "Croque Monsieur",
                imageName: "croque-monsieur",
                description: "Grilled ham and cheese sandwich with béchamel sauce. A classic French bistro sandwich.",
                requiredIngredients: ["Bread", "Ham", "Gruyère Cheese", "Butter", "Flour", "Milk", "Nutmeg"],
                steps: [
                    RecipeStep(id: "f5-s1", order: 1, text: "Make béchamel: melt butter, add flour, cook for 2 minutes", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "f5-s2", order: 2, text: "Gradually add milk, whisking until smooth", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "f5-s3", order: 3, text: "Simmer until thickened, season with nutmeg", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "f5-s4", order: 4, text: "Layer ham and cheese between bread slices", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f5-s5", order: 5, text: "Spread béchamel on top, add more cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f5-s6", order: 6, text: "Broil until golden and bubbly", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f5-s7", order: 7, text: "Serve hot", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 15
            ),
            Recipe(
                id: "french-6",
                cultureId: "french",
                title: "Quiche Lorraine",
                imageName: "quiche-lorraine",
                description: "Savory tart with bacon, eggs, and cream in a buttery pastry crust. A French brunch classic.",
                requiredIngredients: ["Pie Crust", "Bacon", "Eggs", "Heavy Cream", "Gruyère Cheese", "Nutmeg"],
                steps: [
                    RecipeStep(id: "f6-s1", order: 1, text: "Prebake pie crust at 375°F for 15 minutes", durationSeconds: 900, isStoveStep: true),
                    RecipeStep(id: "f6-s2", order: 2, text: "Cook bacon until crispy, crumble", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f6-s3", order: 3, text: "Whisk eggs with cream, nutmeg, salt, and pepper", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f6-s4", order: 4, text: "Sprinkle bacon and cheese in crust", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f6-s5", order: 5, text: "Pour egg mixture over filling", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f6-s6", order: 6, text: "Bake at 375°F for 35 minutes until set", durationSeconds: 2100, isStoveStep: true),
                    RecipeStep(id: "f6-s7", order: 7, text: "Let cool for 10 minutes before slicing", durationSeconds: 600, isStoveStep: false)
                ],
                totalTimeMinutes: 60
            ),
            Recipe(
                id: "french-7",
                cultureId: "french",
                title: "Cassoulet",
                imageName: "cassoulet",
                description: "Slow-cooked bean casserole with duck, sausage, and pork. A hearty dish from southwestern France.",
                requiredIngredients: ["White Beans", "Duck Confit", "Sausage", "Pork", "Tomatoes", "Onion", "Garlic", "Herbs"],
                steps: [
                    RecipeStep(id: "f7-s1", order: 1, text: "Soak beans overnight", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f7-s2", order: 2, text: "Cook beans until tender", durationSeconds: 3600, isStoveStep: true),
                    RecipeStep(id: "f7-s3", order: 3, text: "Sauté onions, garlic, and pork until browned", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "f7-s4", order: 4, text: "Add tomatoes and herbs, cook for 10 minutes", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "f7-s5", order: 5, text: "Layer beans, meat, and sausage in casserole", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f7-s6", order: 6, text: "Add duck confit on top", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f7-s7", order: 7, text: "Bake at 350°F for 2 hours, breaking crust occasionally", durationSeconds: 7200, isStoveStep: true),
                    RecipeStep(id: "f7-s8", order: 8, text: "Serve hot from the casserole", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 240
            ),
            Recipe(
                id: "french-8",
                cultureId: "french",
                title: "Soupe à l'Oignon",
                imageName: "french-onion-soup",
                description: "Caramelized onion soup topped with cheese and bread. A classic French bistro soup.",
                requiredIngredients: ["Onions", "Butter", "Beef Stock", "White Wine", "Gruyère Cheese", "Baguette", "Thyme"],
                steps: [
                    RecipeStep(id: "f8-s1", order: 1, text: "Slice onions thinly", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f8-s2", order: 2, text: "Caramelize onions in butter over low heat for 45 minutes", durationSeconds: 2700, isStoveStep: true),
                    RecipeStep(id: "f8-s3", order: 3, text: "Add wine and deglaze pan", durationSeconds: 120, isStoveStep: true),
                    RecipeStep(id: "f8-s4", order: 4, text: "Add stock and thyme, simmer for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "f8-s5", order: 5, text: "Toast baguette slices", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f8-s6", order: 6, text: "Ladle soup into bowls, top with bread and cheese", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f8-s7", order: 7, text: "Broil until cheese is golden and bubbly", durationSeconds: 180, isStoveStep: true)
                ],
                totalTimeMinutes: 90
            ),
            Recipe(
                id: "french-9",
                cultureId: "french",
                title: "Duck à l'Orange",
                imageName: "duck-a-lorange",
                description: "Roasted duck with a sweet and tangy orange sauce. An elegant French classic.",
                requiredIngredients: ["Duck", "Oranges", "Orange Liqueur", "Vinegar", "Sugar", "Stock", "Butter"],
                steps: [
                    RecipeStep(id: "f9-s1", order: 1, text: "Score duck skin and season", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f9-s2", order: 2, text: "Roast duck at 425°F for 30 minutes", durationSeconds: 1800, isStoveStep: true),
                    RecipeStep(id: "f9-s3", order: 3, text: "Reduce heat to 350°F and roast for 1.5 hours", durationSeconds: 5400, isStoveStep: true),
                    RecipeStep(id: "f9-s4", order: 4, text: "Make orange sauce: caramelize sugar, add vinegar", durationSeconds: 180, isStoveStep: true),
                    RecipeStep(id: "f9-s5", order: 5, text: "Add orange juice, zest, and stock, reduce", durationSeconds: 600, isStoveStep: true),
                    RecipeStep(id: "f9-s6", order: 6, text: "Finish sauce with butter and orange liqueur", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f9-s7", order: 7, text: "Carve duck and serve with orange sauce", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 150
            ),
            Recipe(
                id: "french-10",
                cultureId: "french",
                title: "Crème Brûlée",
                imageName: "creme-brulee",
                description: "Rich custard topped with a layer of hard caramelized sugar. A classic French dessert.",
                requiredIngredients: ["Heavy Cream", "Egg Yolks", "Sugar", "Vanilla Bean"],
                steps: [
                    RecipeStep(id: "f10-s1", order: 1, text: "Heat cream with vanilla bean until just boiling", durationSeconds: 300, isStoveStep: true),
                    RecipeStep(id: "f10-s2", order: 2, text: "Whisk egg yolks with sugar until pale", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f10-s3", order: 3, text: "Temper eggs with hot cream", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f10-s4", order: 4, text: "Strain mixture into ramekins", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f10-s5", order: 5, text: "Bake in water bath at 325°F for 40 minutes", durationSeconds: 2400, isStoveStep: true),
                    RecipeStep(id: "f10-s6", order: 6, text: "Chill for at least 4 hours", durationSeconds: 14400, isStoveStep: false),
                    RecipeStep(id: "f10-s7", order: 7, text: "Sprinkle with sugar and caramelize with torch", durationSeconds: nil, isStoveStep: false),
                    RecipeStep(id: "f10-s8", order: 8, text: "Serve immediately", durationSeconds: nil, isStoveStep: false)
                ],
                totalTimeMinutes: 270
            )
        ]
    }()
}

