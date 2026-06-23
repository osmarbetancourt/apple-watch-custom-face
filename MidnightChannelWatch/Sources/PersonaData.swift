// AUTO-GENERATED from megaten-fusion-tool (aqiu384) — do not hand-edit
// swiftlint:disable all
import Foundation

struct PersonaEntry {
    let name: String
    let arcana: String
    let level: Int
    let imageIndex: Int  // hex index into i_prc{imageIndex:03x}.tmx_1
    let stats: [Int]     // St Ma En Ag Lu
    let skills: [String] // base skills only
}

enum P4GArcana: String, CaseIterable {
    case Aeon = "Aeon"
    case Chariot = "Chariot"
    case Death = "Death"
    case Devil = "Devil"
    case Emperor = "Emperor"
    case Empress = "Empress"
    case Fool = "Fool"
    case Fortune = "Fortune"
    case Hanged = "Hanged"
    case Hermit = "Hermit"
    case Hierophant = "Hierophant"
    case Jester = "Jester"
    case Judgement = "Judgement"
    case Justice = "Justice"
    case Lovers = "Lovers"
    case Magician = "Magician"
    case Moon = "Moon"
    case Priestess = "Priestess"
    case Star = "Star"
    case Strength = "Strength"
    case Sun = "Sun"
    case Temperance = "Temperance"
    case Tower = "Tower"
    case World = "World"
}

let p4gPersonas: [PersonaEntry] = [
    PersonaEntry(name: "Izanagi", arcana: "Fool", level: 1, imageIndex: 1, stats: [3, 2, 2, 3, 2], skills: ["Zio", "Cleave", "Rakukaja"]),
    PersonaEntry(name: "Pixie", arcana: "Magician", level: 2, imageIndex: 2, stats: [2, 3, 2, 4, 2], skills: ["Dia", "Patra"]),
    PersonaEntry(name: "Slime", arcana: "Chariot", level: 2, imageIndex: 3, stats: [3, 2, 3, 2, 3], skills: ["Bash", "Evil Touch"]),
    PersonaEntry(name: "Ukobach", arcana: "Devil", level: 3, imageIndex: 4, stats: [3, 4, 3, 4, 2], skills: ["Agi", "Sukunda"]),
    PersonaEntry(name: "Angel", arcana: "Justice", level: 4, imageIndex: 5, stats: [4, 5, 2, 5, 3], skills: ["Garu", "Patra"]),
    PersonaEntry(name: "Apsaras", arcana: "Temperance", level: 4, imageIndex: 6, stats: [3, 5, 3, 5, 3], skills: ["Patra", "Dia"]),
    PersonaEntry(name: "Sandman", arcana: "Strength", level: 5, imageIndex: 7, stats: [4, 5, 6, 4, 3], skills: ["Garu", "Pulinpa"]),
    PersonaEntry(name: "Forneus", arcana: "Hermit", level: 6, imageIndex: 8, stats: [4, 5, 7, 6, 3], skills: ["Bufu", "Skewer", "Tarukaja"]),
    PersonaEntry(name: "Nata Taishi", arcana: "Chariot", level: 6, imageIndex: 9, stats: [6, 2, 6, 7, 4], skills: ["Bash", "Rakunda", "Dekunda"]),
    PersonaEntry(name: "Omoikane", arcana: "Hierophant", level: 7, imageIndex: 10, stats: [5, 8, 5, 4, 6], skills: ["Zio", "Sukunda", "Tarunda"]),
    PersonaEntry(name: "Yomotsu-Shikome", arcana: "Fool", level: 7, imageIndex: 11, stats: [2, 7, 7, 8, 4], skills: ["Poisma", "Skewer", "Evil Touch"]),
    PersonaEntry(name: "Orobas", arcana: "Magician", level: 8, imageIndex: 12, stats: [4, 10, 6, 7, 4], skills: ["Agi", "Hysterical Slap", "Dekaja"]),
    PersonaEntry(name: "Valkyrie", arcana: "Strength", level: 8, imageIndex: 13, stats: [7, 6, 6, 7, 5], skills: ["Bufu", "Cleave", "Rakunda"]),
    PersonaEntry(name: "Ghoul", arcana: "Death", level: 9, imageIndex: 14, stats: [8, 7, 9, 5, 5], skills: ["Bash", "Poisma"]),
    PersonaEntry(name: "Senri", arcana: "Empress", level: 9, imageIndex: 15, stats: [7, 7, 4, 11, 5], skills: ["Dia", "Makajam", "Agi"]),
    PersonaEntry(name: "Cu Sith", arcana: "Sun", level: 10, imageIndex: 16, stats: [10, 5, 6, 9, 7], skills: ["Garu", "Pulinpa", "Rakukaja"]),
    PersonaEntry(name: "Lilim", arcana: "Devil", level: 10, imageIndex: 17, stats: [4, 11, 5, 9, 8], skills: ["Zio", "Mudo", "Enervation"]),
    PersonaEntry(name: "Archangel", arcana: "Justice", level: 11, imageIndex: 18, stats: [8, 9, 7, 7, 9], skills: ["Hama", "Double Fangs", "Patra"]),
    PersonaEntry(name: "Saki Mitama", arcana: "Priestess", level: 11, imageIndex: 19, stats: [5, 12, 5, 8, 10], skills: ["Dia", "Bufu", "Sukunda"]),
    PersonaEntry(name: "Sylph", arcana: "Temperance", level: 11, imageIndex: 20, stats: [8, 10, 5, 10, 7], skills: ["Garu", "Sukukaja", "Me Patra"]),
    PersonaEntry(name: "Eligor", arcana: "Chariot", level: 12, imageIndex: 21, stats: [11, 6, 13, 8, 5], skills: ["Poison Skewer", "Agi"]),
    PersonaEntry(name: "Oberon", arcana: "Emperor", level: 12, imageIndex: 22, stats: [10, 12, 8, 8, 5], skills: ["Zio", "Arm Chopper"]),
    PersonaEntry(name: "Obariyon", arcana: "Fool", level: 13, imageIndex: 23, stats: [11, 6, 11, 9, 9], skills: ["Sonic Punch", "Tarukaja", "Dekaja"]),
    PersonaEntry(name: "Mokoi", arcana: "Death", level: 14, imageIndex: 24, stats: [13, 7, 9, 11, 9], skills: ["Sonic Punch", "Hysterical Slap", "Dekaja"]),
    PersonaEntry(name: "Titan", arcana: "Strength", level: 14, imageIndex: 25, stats: [11, 12, 10, 10, 6], skills: ["Mazio", "Skull Cracker", "Dekunda"]),
    PersonaEntry(name: "Anzu", arcana: "Hierophant", level: 15, imageIndex: 26, stats: [9, 11, 10, 13, 9], skills: ["Garu", "Balzac", "Alertness"]),
    PersonaEntry(name: "Berith", arcana: "Hanged", level: 15, imageIndex: 27, stats: [12, 10, 9, 12, 9], skills: ["Single Shot", "Mudo"]),
    PersonaEntry(name: "Jack Frost", arcana: "Magician", level: 16, imageIndex: 28, stats: [10, 14, 12, 11, 8], skills: ["Mabufu", "Ice Break", "Me Patra"]),
    PersonaEntry(name: "Xiezhai", arcana: "Temperance", level: 16, imageIndex: 29, stats: [14, 12, 9, 13, 7], skills: ["Zio", "Mazio", "Rakunda"]),
    PersonaEntry(name: "Ippon-Datara", arcana: "Hermit", level: 17, imageIndex: 30, stats: [15, 6, 14, 13, 10], skills: ["Mudo", "Maragi"]),
    PersonaEntry(name: "Sarasvati", arcana: "Priestess", level: 17, imageIndex: 31, stats: [9, 16, 10, 13, 10], skills: ["Media", "Mabufu", "Patra"]),
    PersonaEntry(name: "Ame-no-Uzume", arcana: "Aeon", level: 18, imageIndex: 32, stats: [9, 15, 12, 10, 15], skills: ["Media", "Magaru", "Hama"]),
    PersonaEntry(name: "Ara Mitama", arcana: "Chariot", level: 18, imageIndex: 33, stats: [11, 11, 11, 11, 11], skills: ["Assault Dive", "Rakunda"]),
    PersonaEntry(name: "Yaksini", arcana: "Empress", level: 18, imageIndex: 34, stats: [13, 16, 10, 12, 10], skills: ["Mabufu", "Arm Chopper", "Rakunda"]),
    PersonaEntry(name: "Principality", arcana: "Justice", level: 19, imageIndex: 35, stats: [11, 15, 10, 18, 10], skills: ["Hama", "Twin Shot"]),
    PersonaEntry(name: "Vetala", arcana: "Devil", level: 19, imageIndex: 36, stats: [17, 10, 14, 12, 11], skills: ["Foolish Whisper", "Evil Touch"]),
    PersonaEntry(name: "Andras", arcana: "Moon", level: 20, imageIndex: 37, stats: [14, 16, 13, 12, 12], skills: ["Media", "Mazio", "Sukukaja"]),
    PersonaEntry(name: "Gurr", arcana: "Jester", level: 20, imageIndex: 38, stats: [16, 11, 14, 15, 11], skills: ["Muzzle Shot", "Auto-Tarukaja"]),
    PersonaEntry(name: "Phoenix", arcana: "Sun", level: 20, imageIndex: 39, stats: [9, 15, 9, 20, 14], skills: ["Garula", "Maragi"]),
    PersonaEntry(name: "Legion", arcana: "Fool", level: 21, imageIndex: 40, stats: [14, 14, 18, 13, 11], skills: ["Tentarafoo", "Mudo", "Evil Smile"]),
    PersonaEntry(name: "Shiisaa", arcana: "Hierophant", level: 21, imageIndex: 41, stats: [18, 18, 9, 14, 11], skills: ["Mazio", "Balzac"]),
    PersonaEntry(name: "High Pixie", arcana: "Priestess", level: 22, imageIndex: 42, stats: [10, 21, 10, 19, 13], skills: ["Mazio", "Sukukaja", "Me Patra"]),
    PersonaEntry(name: "King Frost", arcana: "Emperor", level: 22, imageIndex: 43, stats: [11, 20, 17, 13, 12], skills: ["Bufula", "Mabufu", "Ice Break"]),
    PersonaEntry(name: "Yomotsu-Ikusa", arcana: "Hanged", level: 22, imageIndex: 44, stats: [17, 16, 18, 12, 10], skills: ["Cell Breaker", "Mabufu"]),
    PersonaEntry(name: "Nigi Mitama", arcana: "Temperance", level: 23, imageIndex: 45, stats: [15, 16, 14, 15, 16], skills: ["Diarama", "Me Patra", "Re Patra"]),
    PersonaEntry(name: "Rakshasa", arcana: "Strength", level: 23, imageIndex: 46, stats: [19, 12, 18, 14, 13], skills: ["Kill Rush", "Brain Shake", "Counter"]),
    PersonaEntry(name: "Kaiwan", arcana: "Star", level: 24, imageIndex: 47, stats: [16, 23, 14, 15, 11], skills: ["Tetrakarn", "Cell Breaker", "Mamudo"]),
    PersonaEntry(name: "Matador", arcana: "Death", level: 24, imageIndex: 48, stats: [17, 10, 16, 25, 11], skills: ["Mamudo", "Swift Strike", "Dekunda"]),
    PersonaEntry(name: "Narcissus", arcana: "Aeon", level: 24, imageIndex: 49, stats: [13, 18, 11, 16, 21], skills: ["Foolish Whisper", "Tentarafoo", "Magaru"]),
    PersonaEntry(name: "Ares", arcana: "Chariot", level: 25, imageIndex: 50, stats: [18, 15, 20, 15, 14], skills: ["Gale Slash", "Counter"]),
    PersonaEntry(name: "Hua Po", arcana: "Magician", level: 25, imageIndex: 51, stats: [14, 21, 15, 17, 15], skills: ["Agilao", "Rakukaja", "Re Patra"]),
    PersonaEntry(name: "Queen Mab", arcana: "Lovers", level: 25, imageIndex: 52, stats: [17, 19, 15, 17, 14], skills: ["Zionga", "Tentarafoo", "Dekunda"]),
    PersonaEntry(name: "Lamia", arcana: "Hermit", level: 26, imageIndex: 53, stats: [16, 23, 12, 20, 14], skills: ["Poison Mist", "Agilao", "Nervundi"]),
    PersonaEntry(name: "Titania", arcana: "Empress", level: 26, imageIndex: 54, stats: [12, 23, 15, 19, 16], skills: ["Diarama", "Magaru"]),
    PersonaEntry(name: "Makami", arcana: "Hanged", level: 27, imageIndex: 55, stats: [16, 21, 13, 22, 16], skills: ["Agilao", "Sukunda"]),
    PersonaEntry(name: "Nozuchi", arcana: "Moon", level: 27, imageIndex: 56, stats: [26, 13, 19, 15, 15], skills: ["Poison Mist", "Enervation", "Ailment Boost"]),
    PersonaEntry(name: "Power", arcana: "Justice", level: 27, imageIndex: 57, stats: [21, 20, 11, 17, 19], skills: ["Hama", "Tentarafoo", "Mahama"]),
    PersonaEntry(name: "Take-Minakata", arcana: "Jester", level: 27, imageIndex: 58, stats: [20, 20, 22, 14, 12], skills: ["Mazio", "Zionga"]),
    PersonaEntry(name: "Incubus", arcana: "Devil", level: 28, imageIndex: 59, stats: [17, 22, 16, 19, 17], skills: ["Agilao", "Evil Smile", "Mind Slice"]),
    PersonaEntry(name: "Kusi Mitama", arcana: "Strength", level: 28, imageIndex: 60, stats: [18, 21, 12, 19, 21], skills: ["Garula", "Zionga", "Soul Break"]),
    PersonaEntry(name: "Ganga", arcana: "Priestess", level: 29, imageIndex: 61, stats: [16, 22, 16, 19, 21], skills: ["Bufula", "Diarama", "Dekaja"]),
    PersonaEntry(name: "Unicorn", arcana: "Hierophant", level: 29, imageIndex: 62, stats: [17, 22, 19, 22, 14], skills: ["Zionga", "Mahama", "Nervundi"]),
    PersonaEntry(name: "Oni", arcana: "Strength", level: 30, imageIndex: 63, stats: [25, 12, 26, 18, 16], skills: ["Fatal End", "Counter", "Cruel Attack"]),
    PersonaEntry(name: "Gdon", arcana: "Sun", level: 31, imageIndex: 64, stats: [27, 10, 23, 22, 18], skills: ["Agilao", "Maragi", "Fire Break"]),
    PersonaEntry(name: "Mithra", arcana: "Temperance", level: 31, imageIndex: 65, stats: [22, 26, 21, 16, 15], skills: ["Mahama", "Seal Bomb"]),
    PersonaEntry(name: "Ose", arcana: "Fool", level: 31, imageIndex: 66, stats: [28, 12, 20, 25, 15], skills: ["Power Slash", "Atom Smasher", "Power Charge"]),
    PersonaEntry(name: "Sati", arcana: "Aeon", level: 31, imageIndex: 67, stats: [19, 27, 20, 17, 17], skills: ["Maragi", "Agilao", "Energy Shower"]),
    PersonaEntry(name: "Neko Shogun", arcana: "Star", level: 32, imageIndex: 68, stats: [26, 20, 19, 23, 15], skills: ["Zionga", "Elec Boost", "Black Spot"]),
    PersonaEntry(name: "Pyro Jack", arcana: "Magician", level: 32, imageIndex: 69, stats: [16, 26, 19, 22, 20], skills: ["Agilao", "Tarunda"]),
    PersonaEntry(name: "Mothman", arcana: "Hermit", level: 33, imageIndex: 70, stats: [20, 23, 17, 28, 18], skills: ["Zionga", "Valiant Dance"]),
    PersonaEntry(name: "Undine", arcana: "Lovers", level: 33, imageIndex: 71, stats: [21, 27, 13, 26, 19], skills: ["Diarama", "Bufula", "Posumudi"]),
    PersonaEntry(name: "Virtue", arcana: "Justice", level: 33, imageIndex: 72, stats: [22, 29, 21, 19, 15], skills: ["Mahama", "Garula", "Posumudi"]),
    PersonaEntry(name: "Gorgon", arcana: "Empress", level: 34, imageIndex: 73, stats: [20, 21, 25, 24, 19], skills: ["Bufula", "Me Patra"]),
    PersonaEntry(name: "Pale Rider", arcana: "Jester", level: 34, imageIndex: 74, stats: [25, 24, 21, 24, 15], skills: ["Mamudo", "Mind Slice", "Garula"]),
    PersonaEntry(name: "Setanta", arcana: "Emperor", level: 34, imageIndex: 75, stats: [23, 21, 25, 24, 16], skills: ["Fatal End", "Zionga", "Sharp Student"]),
    PersonaEntry(name: "Yamata-no-Orochi", arcana: "Moon", level: 34, imageIndex: 76, stats: [29, 21, 26, 18, 15], skills: ["Mabufula", "Garula", "Red Wall"]),
    PersonaEntry(name: "Fortuna", arcana: "Fortune", level: 35, imageIndex: 77, stats: [19, 23, 22, 26, 22], skills: ["Garula", "Rakukaja"]),
    PersonaEntry(name: "Taotie", arcana: "Tower", level: 35, imageIndex: 78, stats: [20, 27, 30, 22, 13], skills: ["Megido", "Mind Slice", "Dekunda"]),
    PersonaEntry(name: "Flauros", arcana: "Hierophant", level: 36, imageIndex: 79, stats: [30, 20, 24, 20, 21], skills: ["Fatal End", "Tarukaja", "Agilao"]),
    PersonaEntry(name: "Samael", arcana: "Death", level: 36, imageIndex: 80, stats: [24, 29, 25, 19, 18], skills: ["Mudoon", "Matarunda", "Poison Mist"]),
    PersonaEntry(name: "Parvati", arcana: "Priestess", level: 37, imageIndex: 81, stats: [20, 29, 17, 25, 27], skills: ["Diarama", "Nervundi"]),
    PersonaEntry(name: "Pazuzu", arcana: "Devil", level: 37, imageIndex: 82, stats: [27, 15, 28, 29, 19], skills: ["Mudoon", "Rakukaja", "Bufula"]),
    PersonaEntry(name: "Raja Naga", arcana: "Aeon", level: 37, imageIndex: 83, stats: [25, 26, 24, 22, 21], skills: ["Fatal End", "Tentarafoo"]),
    PersonaEntry(name: "Black Frost", arcana: "Fool", level: 38, imageIndex: 84, stats: [23, 31, 22, 23, 22], skills: ["Maragion", "Bufula", "Ice Boost"]),
    PersonaEntry(name: "Dominion", arcana: "Justice", level: 38, imageIndex: 85, stats: [22, 32, 25, 24, 18], skills: ["Hamaon", "Zionga"]),
    PersonaEntry(name: "Dis", arcana: "Magician", level: 39, imageIndex: 86, stats: [25, 31, 24, 26, 21], skills: ["Maragion", "Diarama", "Dekunda"]),
    PersonaEntry(name: "Orthrus", arcana: "Hanged", level: 39, imageIndex: 87, stats: [34, 21, 28, 23, 18], skills: ["Agilao", "Black Spot"]),
    PersonaEntry(name: "Genbu", arcana: "Temperance", level: 40, imageIndex: 88, stats: [28, 27, 39, 12, 21], skills: ["Mabufula", "Marakukaja"]),
    PersonaEntry(name: "Loa", arcana: "Jester", level: 40, imageIndex: 89, stats: [25, 30, 28, 23, 21], skills: ["Mudoon", "Life Drain", "Matarunda"]),
    PersonaEntry(name: "Yatagarasu", arcana: "Sun", level: 40, imageIndex: 90, stats: [28, 27, 22, 31, 19], skills: ["Masukukaja", "Nervundi", "Agilao"]),
    PersonaEntry(name: "Alraune", arcana: "Moon", level: 41, imageIndex: 91, stats: [17, 35, 21, 29, 28], skills: ["Mediarama", "Energy Shower", "Old One"]),
    PersonaEntry(name: "Hitokoto-Nushi", arcana: "Hermit", level: 41, imageIndex: 92, stats: [28, 33, 30, 20, 19], skills: ["Foolish Whisper", "Auto-Sukukaja", "Poison Arrow"]),
    PersonaEntry(name: "Okuninushi", arcana: "Emperor", level: 41, imageIndex: 93, stats: [29, 34, 25, 20, 22], skills: ["Zionga", "Blade of Fury"]),
    PersonaEntry(name: "Hanuman", arcana: "Strength", level: 42, imageIndex: 94, stats: [31, 25, 31, 21, 25], skills: ["Mighty Swing", "Rakunda", "Recarm"]),
    PersonaEntry(name: "Leanan Sidhe", arcana: "Lovers", level: 42, imageIndex: 95, stats: [19, 33, 26, 29, 26], skills: ["Mediarama", "Me Patra"]),
    PersonaEntry(name: "Fuu-Ki", arcana: "Star", level: 43, imageIndex: 96, stats: [25, 32, 34, 27, 18], skills: ["Garula", "Torrent Shot", "Counterstrike"]),
    PersonaEntry(name: "Triglav", arcana: "Chariot", level: 43, imageIndex: 97, stats: [33, 23, 27, 32, 21], skills: ["Heat Wave", "Counterstrike"]),
    PersonaEntry(name: "Clotho", arcana: "Fortune", level: 44, imageIndex: 98, stats: [22, 31, 28, 26, 32], skills: ["Magarula", "Mutudi"]),
    PersonaEntry(name: "Gabriel", arcana: "Empress", level: 44, imageIndex: 99, stats: [28, 34, 22, 30, 25], skills: ["Mabufula", "Mediarama"]),
    PersonaEntry(name: "Kushinada-Hime", arcana: "Aeon", level: 44, imageIndex: 100, stats: [25, 32, 27, 24, 31], skills: ["Matarukaja", "Mediarama", "Red Wall"]),
    PersonaEntry(name: "Succubus", arcana: "Devil", level: 44, imageIndex: 101, stats: [22, 33, 28, 32, 27], skills: ["Agilao", "Mudoon"]),
    PersonaEntry(name: "Hokuto Seikun", arcana: "Hierophant", level: 45, imageIndex: 102, stats: [29, 34, 31, 26, 22], skills: ["Zionga", "Elec Boost", "Navas Nebula"]),
    PersonaEntry(name: "Thoth", arcana: "Emperor", level: 45, imageIndex: 103, stats: [28, 43, 23, 21, 27], skills: ["Mazionga", "Mahama", "Megido"]),
    PersonaEntry(name: "Cu Chulainn", arcana: "Tower", level: 46, imageIndex: 104, stats: [40, 32, 28, 25, 20], skills: ["Magarula", "Deathbound"]),
    PersonaEntry(name: "Decarabia", arcana: "Fool", level: 46, imageIndex: 105, stats: [27, 36, 25, 26, 31], skills: ["Agidyne", "Matarunda", "Tetrakarn"]),
    PersonaEntry(name: "Mot", arcana: "Death", level: 46, imageIndex: 106, stats: [32, 38, 30, 24, 21], skills: ["Mudoon", "Evil Smile", "Tentarafoo"]),
    PersonaEntry(name: "Baphomet", arcana: "Jester", level: 47, imageIndex: 107, stats: [25, 35, 35, 26, 27], skills: ["Evil Smile", "Maragion", "Ghastly Wail"]),
    PersonaEntry(name: "Narasimha", arcana: "Sun", level: 47, imageIndex: 108, stats: [29, 27, 30, 35, 27], skills: ["Hamaon", "Tempest Slash"]),
    PersonaEntry(name: "Rangda", arcana: "Magician", level: 47, imageIndex: 109, stats: [24, 37, 30, 25, 32], skills: ["Maragion", "Tentarafoo"]),
    PersonaEntry(name: "Seiryu", arcana: "Temperance", level: 47, imageIndex: 110, stats: [30, 31, 33, 28, 26], skills: ["Mazionga", "Matarunda"]),
    PersonaEntry(name: "Girimehkala", arcana: "Moon", level: 48, imageIndex: 111, stats: [36, 35, 23, 30, 27], skills: ["Power Charge", "Mighty Swing", "Poison Mist"]),
    PersonaEntry(name: "Kikuri-Hime", arcana: "Priestess", level: 48, imageIndex: 112, stats: [26, 36, 28, 31, 30], skills: ["Mediarama", "Posumudi", "Agilao"]),
    PersonaEntry(name: "Kurama Tengu", arcana: "Hermit", level: 48, imageIndex: 113, stats: [30, 34, 28, 38, 21], skills: ["Garula", "Masukunda", "Vicious Strike"]),
    PersonaEntry(name: "Throne", arcana: "Justice", level: 49, imageIndex: 114, stats: [37, 30, 24, 37, 26], skills: ["Hamaon", "Agidyne", "Hama Boost"]),
    PersonaEntry(name: "Yatsufusa", arcana: "Hanged", level: 49, imageIndex: 115, stats: [32, 33, 27, 36, 26], skills: ["Agidyne", "Masukukaja", "Fire Boost"]),
    PersonaEntry(name: "Ganesha", arcana: "Star", level: 50, imageIndex: 116, stats: [38, 29, 31, 27, 32], skills: ["Garudyne", "Mustard Bomb", "Makarakarn"]),
    PersonaEntry(name: "Kali", arcana: "Strength", level: 50, imageIndex: 117, stats: [37, 25, 36, 35, 27], skills: ["Bufudyne", "Mudoon"]),
    PersonaEntry(name: "Lachesis", arcana: "Fortune", level: 51, imageIndex: 118, stats: [31, 39, 25, 34, 31], skills: ["Garudyne", "Masukukaja"]),
    PersonaEntry(name: "Pabilsag", arcana: "Emperor", level: 51, imageIndex: 119, stats: [38, 29, 30, 33, 30], skills: ["Blight", "Foolish Whisper"]),
    PersonaEntry(name: "Quetzalcoatl", arcana: "Aeon", level: 51, imageIndex: 120, stats: [30, 31, 31, 35, 33], skills: ["Magarula", "Masukukaja", "Growth 2"]),
    PersonaEntry(name: "Cerberus", arcana: "Hierophant", level: 52, imageIndex: 121, stats: [37, 30, 32, 35, 29], skills: ["Agidyne", "Gigantic Fist"]),
    PersonaEntry(name: "Skadi", arcana: "Empress", level: 52, imageIndex: 122, stats: [27, 37, 32, 36, 31], skills: ["Mabufula", "Aeon Rain"]),
    PersonaEntry(name: "Lilith", arcana: "Devil", level: 53, imageIndex: 123, stats: [30, 43, 30, 36, 27], skills: ["Ziodyne", "Makarakarn"]),
    PersonaEntry(name: "Raphael", arcana: "Lovers", level: 53, imageIndex: 124, stats: [32, 38, 24, 33, 39], skills: ["Diarahan", "Megidola"]),
    PersonaEntry(name: "Tam Lin", arcana: "Sun", level: 53, imageIndex: 125, stats: [45, 31, 34, 39, 25], skills: ["Ziodyne", "Deathbound", "High Counter"]),
    PersonaEntry(name: "Kin-Ki", arcana: "Chariot", level: 54, imageIndex: 126, stats: [41, 25, 53, 23, 27], skills: ["Vile Assault", "High Counter"]),
    PersonaEntry(name: "Suzaku", arcana: "Temperance", level: 54, imageIndex: 127, stats: [30, 36, 31, 42, 30], skills: ["Maragion", "Energy Shower"]),
    PersonaEntry(name: "Abaddon", arcana: "Tower", level: 55, imageIndex: 128, stats: [43, 27, 50, 23, 29], skills: ["Old One", "Mudoon", "Arrow Rain"]),
    PersonaEntry(name: "Kumbhanda", arcana: "Jester", level: 55, imageIndex: 129, stats: [37, 36, 35, 44, 20], skills: ["Agidyne", "Auto-Masuku"]),
    PersonaEntry(name: "Niddhoggr", arcana: "Hermit", level: 55, imageIndex: 130, stats: [23, 41, 35, 31, 42], skills: ["Mamudoon", "Evil Smile"]),
    PersonaEntry(name: "Shiki-Ouji", arcana: "Fool", level: 56, imageIndex: 131, stats: [50, 29, 31, 41, 24], skills: ["Navas Nebula", "Matarunda", "Revolution"]),
    PersonaEntry(name: "Taowu", arcana: "Hanged", level: 56, imageIndex: 132, stats: [40, 37, 31, 38, 29], skills: ["Aeon Rain", "Dekaja", "Matarukaja"]),
    PersonaEntry(name: "Garuda", arcana: "Star", level: 57, imageIndex: 133, stats: [39, 33, 28, 47, 31], skills: ["Diarama", "Garudyne", "Arrow Rain"]),
    PersonaEntry(name: "Sui-Ki", arcana: "Moon", level: 57, imageIndex: 134, stats: [42, 49, 43, 33, 17], skills: ["Bufudyne", "Power Charge", "Vicious Strike"]),
    PersonaEntry(name: "Ananta", arcana: "Fortune", level: 58, imageIndex: 135, stats: [43, 42, 45, 28, 23], skills: ["Mabufula", "White Wall"]),
    PersonaEntry(name: "Kingu", arcana: "Aeon", level: 58, imageIndex: 136, stats: [38, 44, 38, 30, 31], skills: ["Mediarama", "Evade Fire", "Auto-Masuku"]),
    PersonaEntry(name: "Uriel", arcana: "Justice", level: 58, imageIndex: 137, stats: [35, 42, 37, 36, 31], skills: ["Maragion", "Hamaon"]),
    PersonaEntry(name: "White Rider", arcana: "Death", level: 58, imageIndex: 138, stats: [49, 31, 37, 40, 24], skills: ["Mudoon", "Hamaon"]),
    PersonaEntry(name: "Anubis", arcana: "Judgement", level: 59, imageIndex: 139, stats: [38, 41, 37, 37, 31], skills: ["Hamaon", "Makarakarn", "Mudoon"]),
    PersonaEntry(name: "Hariti", arcana: "Priestess", level: 59, imageIndex: 140, stats: [31, 47, 33, 34, 39], skills: ["Diarahan", "Bufudyne", "Marakukaja"]),
    PersonaEntry(name: "Daisoujou", arcana: "Hierophant", level: 60, imageIndex: 141, stats: [34, 45, 40, 30, 41], skills: ["Hamaon", "Diarahan", "Makarakarn"]),
    PersonaEntry(name: "Mother Harlot", arcana: "Empress", level: 60, imageIndex: 142, stats: [38, 47, 37, 29, 36], skills: ["Maziodyne", "Mamudoon"]),
    PersonaEntry(name: "Belphegor", arcana: "Devil", level: 61, imageIndex: 143, stats: [40, 48, 42, 39, 21], skills: ["Maziodyne", "Evil Smile"]),
    PersonaEntry(name: "Jatayu", arcana: "Sun", level: 61, imageIndex: 144, stats: [38, 44, 35, 48, 25], skills: ["Garudyne", "Null Confuse"]),
    PersonaEntry(name: "Byakko", arcana: "Temperance", level: 62, imageIndex: 145, stats: [47, 32, 35, 49, 30], skills: ["Bufudyne", "Deathbound", "High Counter"]),
    PersonaEntry(name: "Chernobog", arcana: "Jester", level: 62, imageIndex: 146, stats: [46, 47, 32, 35, 33], skills: ["Mamudoon", "Rainy Death", "Tetra Break"]),
    PersonaEntry(name: "Jinn", arcana: "Magician", level: 62, imageIndex: 147, stats: [37, 51, 38, 39, 28], skills: ["Agidyne", "Foolish Whisper"]),
    PersonaEntry(name: "Mara", arcana: "Tower", level: 62, imageIndex: 148, stats: [44, 35, 48, 36, 30], skills: ["Agidyne", "Blight"]),
    PersonaEntry(name: "Nebiros", arcana: "Hermit", level: 63, imageIndex: 149, stats: [38, 47, 39, 40, 32], skills: ["Mamudoon", "Agidyne", "Dekaja"]),
    PersonaEntry(name: "Siegfried", arcana: "Strength", level: 63, imageIndex: 150, stats: [48, 36, 41, 38, 33], skills: ["Akasha Arts", "Power Charge", "Masukukaja"]),
    PersonaEntry(name: "Cybele", arcana: "Lovers", level: 64, imageIndex: 151, stats: [41, 47, 37, 39, 35], skills: ["Mediarama", "Vicious Strike", "Recarm"]),
    PersonaEntry(name: "Loki", arcana: "Fool", level: 64, imageIndex: 152, stats: [48, 50, 31, 47, 23], skills: ["Bufudyne", "Rakukaja", "Sharp Student"]),
    PersonaEntry(name: "Atropos", arcana: "Fortune", level: 65, imageIndex: 153, stats: [36, 48, 36, 37, 45], skills: ["Garudyne", "Wind Boost"]),
    PersonaEntry(name: "Barong", arcana: "Emperor", level: 65, imageIndex: 154, stats: [48, 44, 40, 36, 34], skills: ["Ziodyne", "Poison Mist", "Me Patra"]),
    PersonaEntry(name: "Lakshmi", arcana: "Aeon", level: 65, imageIndex: 155, stats: [36, 50, 37, 38, 41], skills: ["Bufudyne", "Mabufudyne"]),
    PersonaEntry(name: "Thor", arcana: "Chariot", level: 65, imageIndex: 156, stats: [43, 39, 53, 32, 35], skills: ["Ziodyne", "Deathbound", "High Counter"]),
    PersonaEntry(name: "Hell Biker", arcana: "Hanged", level: 66, imageIndex: 157, stats: [49, 40, 40, 48, 28], skills: ["Agidyne", "Aeon Rain"]),
    PersonaEntry(name: "Melchizedek", arcana: "Justice", level: 66, imageIndex: 158, stats: [51, 46, 46, 34, 28], skills: ["Mediarahan", "Hamaon", "Akasha Arts"]),
    PersonaEntry(name: "Kartikeya", arcana: "Star", level: 67, imageIndex: 159, stats: [47, 39, 40, 44, 38], skills: ["Maziodyne", "Auto-Mataru"]),
    PersonaEntry(name: "Trumpeter", arcana: "Judgement", level: 67, imageIndex: 160, stats: [40, 47, 39, 45, 37], skills: ["Megidola", "Ziodyne", "Elec Amp"]),
    PersonaEntry(name: "Belial", arcana: "Devil", level: 68, imageIndex: 161, stats: [51, 31, 48, 40, 41], skills: ["Mudoon", "Myriad Arrows"]),
    PersonaEntry(name: "Horus", arcana: "Sun", level: 68, imageIndex: 162, stats: [45, 48, 35, 45, 38], skills: ["Diarahan", "Mahamaon", "Magarudyne"]),
    PersonaEntry(name: "Seiten Taisei", arcana: "Jester", level: 68, imageIndex: 163, stats: [47, 34, 40, 48, 42], skills: ["Brave Blade", "Rebellion", "Evade Elec"]),
    PersonaEntry(name: "Seth", arcana: "Moon", level: 68, imageIndex: 164, stats: [46, 51, 40, 39, 35], skills: ["Magarudyne", "Garudyne"]),
    PersonaEntry(name: "Masakado", arcana: "Tower", level: 69, imageIndex: 165, stats: [51, 32, 45, 46, 40], skills: ["Mahamaon", "Tempest Slash"]),
    PersonaEntry(name: "Surt", arcana: "Magician", level: 69, imageIndex: 166, stats: [41, 54, 39, 40, 40], skills: ["Agidyne", "Deathbound", "High Counter"]),
    PersonaEntry(name: "Yurlungur", arcana: "Temperance", level: 69, imageIndex: 167, stats: [41, 50, 45, 43, 35], skills: ["Virus Wave", "Bufudyne"]),
    PersonaEntry(name: "Alilat", arcana: "Empress", level: 70, imageIndex: 168, stats: [39, 48, 49, 39, 42], skills: ["Makarakarn", "Mabufudyne"]),
    PersonaEntry(name: "Hachiman", arcana: "Hierophant", level: 70, imageIndex: 169, stats: [33, 60, 39, 38, 47], skills: ["Maziodyne", "Makarakarn", "Matarukaja"]),
    PersonaEntry(name: "Tzitzimitl", arcana: "Priestess", level: 70, imageIndex: 170, stats: [46, 56, 41, 39, 35], skills: ["Ziodyne", "Virus Wave", "Mustard Bomb"]),
    PersonaEntry(name: "Ishtar", arcana: "Lovers", level: 71, imageIndex: 171, stats: [46, 44, 33, 48, 49], skills: ["Mediarahan", "Samarecarm", "Mutudi"]),
    PersonaEntry(name: "Vasuki", arcana: "Hanged", level: 71, imageIndex: 172, stats: [48, 47, 50, 40, 35], skills: ["Hamaon", "Virus Wave"]),
    PersonaEntry(name: "Alice", arcana: "Death", level: 72, imageIndex: 173, stats: [39, 56, 33, 45, 44], skills: ["Mamudoon", "Mudo Boost", "Dekunda"]),
    PersonaEntry(name: "Atavaka", arcana: "Chariot", level: 72, imageIndex: 174, stats: [50, 41, 43, 41, 48], skills: ["Mahamaon", "Diarahan", "Amrita"]),
    PersonaEntry(name: "Michael", arcana: "Judgement", level: 72, imageIndex: 175, stats: [45, 42, 43, 48, 45], skills: ["Vorpal Blade", "Megidola", "Hamaon"]),
    PersonaEntry(name: "Norn", arcana: "Fortune", level: 72, imageIndex: 176, stats: [42, 53, 31, 48, 46], skills: ["Magarudyne", "Garudyne", "Diarahan"]),
    PersonaEntry(name: "Arahabaki", arcana: "Hermit", level: 73, imageIndex: 177, stats: [50, 55, 62, 37, 25], skills: ["Vicious Strike", "Auto-Maraku", "Null Fear"]),
    PersonaEntry(name: "Vishnu", arcana: "Temperance", level: 73, imageIndex: 178, stats: [46, 52, 34, 54, 43], skills: ["Megidolaon", "Akasha Arts", "Mabufudyne"]),
    PersonaEntry(name: "Kaguya", arcana: "Aeon", level: 74, imageIndex: 179, stats: [37, 65, 36, 44, 47], skills: ["Hamaon", "Mediarahan", "Fast Heal"]),
    PersonaEntry(name: "Odin", arcana: "Emperor", level: 74, imageIndex: 180, stats: [48, 60, 42, 39, 43], skills: ["Ziodyne", "Magarudyne"]),
    PersonaEntry(name: "Sraosha", arcana: "Justice", level: 74, imageIndex: 181, stats: [57, 36, 44, 62, 33], skills: ["Mahamaon", "Brave Blade", "Power Charge"]),
    PersonaEntry(name: "Saturnus", arcana: "Star", level: 75, imageIndex: 182, stats: [50, 57, 36, 43, 49], skills: ["Agidyne", "Maragidyne", "Fire Amp"]),
    PersonaEntry(name: "Yoshitsune", arcana: "Tower", level: 75, imageIndex: 183, stats: [52, 39, 49, 61, 34], skills: ["Brave Blade", "Power Charge", "Ziodyne"]),
    PersonaEntry(name: "Kohryu", arcana: "Hierophant", level: 76, imageIndex: 184, stats: [50, 53, 54, 40, 38], skills: ["Ziodyne", "Mediarahan", "Samarecarm"]),
    PersonaEntry(name: "Satan", arcana: "Judgement", level: 76, imageIndex: 185, stats: [45, 60, 47, 40, 43], skills: ["Megidolaon", "Maragidyne"]),
    PersonaEntry(name: "Baal Zebul", arcana: "Moon", level: 77, imageIndex: 186, stats: [48, 60, 49, 41, 40], skills: ["Mabufudyne", "Mamudoon", "Old One"]),
    PersonaEntry(name: "Magatsu-Izanagi", arcana: "Jester", level: 77, imageIndex: 187, stats: [60, 58, 55, 50, 20], skills: ["Atom Smasher", "Maziodyne", "Ghastly Wail"]),
    PersonaEntry(name: "Suparna", arcana: "Sun", level: 77, imageIndex: 188, stats: [48, 52, 45, 55, 38], skills: ["Garudyne", "Makajam"]),
    PersonaEntry(name: "Mada", arcana: "Magician", level: 78, imageIndex: 189, stats: [45, 63, 52, 38, 43], skills: ["Agidyne", "Fire Boost", "Foolish Whisper"]),
    PersonaEntry(name: "Mahakala", arcana: "Death", level: 78, imageIndex: 190, stats: [58, 38, 57, 49, 39], skills: ["Agidyne", "Myriad Arrows", "Power Charge"]),
    PersonaEntry(name: "Isis", arcana: "Empress", level: 79, imageIndex: 191, stats: [52, 48, 42, 48, 54], skills: ["Mediarahan", "Bufudyne", "Tetrakarn"]),
    PersonaEntry(name: "Scathach", arcana: "Priestess", level: 79, imageIndex: 192, stats: [54, 59, 37, 49, 45], skills: ["Mabufudyne", "Garudyne"]),
    PersonaEntry(name: "Futsunushi", arcana: "Chariot", level: 80, imageIndex: 193, stats: [59, 38, 61, 44, 45], skills: ["Primal Force", "Power Charge", "Matarukaja"]),
    PersonaEntry(name: "Shiva", arcana: "Tower", level: 80, imageIndex: 194, stats: [59, 48, 44, 54, 42], skills: ["Ziodyne", "Magarudyne", "Enduring Soul"]),
    PersonaEntry(name: "Beelzebub", arcana: "Devil", level: 81, imageIndex: 195, stats: [51, 57, 48, 50, 44], skills: ["Agidyne", "Mabufudyne", "Mind Charge"]),
    PersonaEntry(name: "Attis", arcana: "Hanged", level: 82, imageIndex: 196, stats: [51, 56, 56, 50, 40], skills: ["Agidyne", "Amrita", "Marakukaja"]),
    PersonaEntry(name: "Ongyo-Ki", arcana: "Hermit", level: 82, imageIndex: 197, stats: [59, 64, 59, 47, 24], skills: ["Foolish Whisper", "Ziodyne", "Masukukaja"]),
    PersonaEntry(name: "Metatron", arcana: "Judgement", level: 83, imageIndex: 198, stats: [54, 55, 53, 46, 48], skills: ["Mahamaon", "Heaven's Blade"]),
    PersonaEntry(name: "Sandalphon", arcana: "Moon", level: 84, imageIndex: 199, stats: [56, 61, 46, 47, 49], skills: ["Mahamaon", "Samarecarm", "Amrita"]),
    PersonaEntry(name: "Asura", arcana: "Sun", level: 86, imageIndex: 200, stats: [59, 57, 51, 50, 48], skills: ["Maragidyne", "Primal Force", "Marakukaja"]),
    PersonaEntry(name: "Helel", arcana: "Star", level: 87, imageIndex: 201, stats: [56, 57, 56, 49, 50], skills: ["Megidolaon", "Maragidyne", "God's Hand"]),
    PersonaEntry(name: "Ardha", arcana: "Judgement", level: 90, imageIndex: 202, stats: [62, 52, 64, 41, 58], skills: ["Primal Force", "God's Hand"]),
    PersonaEntry(name: "Zaou-Gongen", arcana: "Strength", level: 90, imageIndex: 203, stats: [61, 48, 71, 47, 50], skills: ["Maragidyne", "Power Charge", "God's Hand"]),
    PersonaEntry(name: "Izanagi-no-Okami", arcana: "World", level: 91, imageIndex: 204, stats: [80, 80, 80, 80, 80], skills: ["Megidolaon", "Victory Cry", "Angelic Grace", "Mind Charge"]),
    PersonaEntry(name: "Lucifer", arcana: "Judgement", level: 93, imageIndex: 205, stats: [62, 69, 61, 52, 51], skills: ["Bufudyne", "Brave Blade", "Mind Charge"]),
]

// fusionChart[arcana1]?[arcana2] -> result arcana name (nil if no fusion)
let fusionChartRaces: [String] = ["Fool", "Magician", "Priestess", "Empress", "Emperor", "Hierophant", "Lovers", "Chariot", "Justice", "Hermit", "Fortune", "Strength", "Hanged", "Death", "Temperance", "Devil", "Tower", "Star", "Moon", "Sun", "Judgement"]

let fusionChartTable: [[String]] = [
    ["Fool", "Temperance", "Death", "Moon", "Death", "Chariot", "Empress", "Sun", "Magician", "Strength", "Magician", "Magician", "Strength", "Hermit", "Hierophant", "Temperance", "Star", "Empress", "Emperor", "Devil", "Hanged"],
    ["Fortune", "Magician", "Moon", "Justice", "Strength", "Devil", "Death", "Temperance", "Strength", "Empress", "Lovers", "Justice", "Sun", "Emperor", "Strength", "Sun", "Hanged", "-", "Star", "Chariot", "Lovers"],
    ["Lovers", "Fortune", "Priestess", "Hermit", "Empress", "Sun", "Emperor", "Hierophant", "Hermit", "Death", "Hanged", "Justice", "Moon", "Magician", "Hierophant", "Justice", "Magician", "Emperor", "Star", "Devil", "Sun"],
    ["Judgement", "Sun", "Temperance", "Empress", "Moon", "Death", "Hanged", "Justice", "Magician", "Magician", "Star", "Hierophant", "Temperance", "Chariot", "Devil", "Priestess", "Hermit", "Chariot", "Temperance", "Priestess", "Priestess"],
    ["Hermit", "Death", "Justice", "Fool", "Emperor", "Empress", "Justice", "Temperance", "Devil", "Priestess", "Lovers", "Hermit", "Empress", "Moon", "Sun", "Moon", "Star", "Death", "Magician", "Chariot", "Lovers"],
    ["Tower", "Judgement", "Empress", "Priestess", "Chariot", "Hierophant", "Death", "Sun", "Temperance", "Justice", "Priestess", "Sun", "Death", "Devil", "Magician", "Emperor", "Hanged", "Moon", "Empress", "Strength", "Chariot"],
    ["Devil", "Temperance", "Hanged", "Fool", "Devil", "Hanged", "Lovers", "Hierophant", "Priestess", "Magician", "Star", "Emperor", "Moon", "Star", "Hierophant", "Hierophant", "Star", "Hermit", "Hanged", "Devil", "Strength"],
    ["Lovers", "Emperor", "Magician", "Emperor", "Tower", "Judgement", "Hierophant", "Chariot", "Temperance", "Justice", "Devil", "Magician", "Death", "Hermit", "Magician", "Moon", "Hanged", "Hierophant", "Sun", "Strength", "Temperance"],
    ["Chariot", "Chariot", "Hermit", "Death", "Devil", "Magician", "Magician", "Temperance", "Justice", "Strength", "Lovers", "Temperance", "Priestess", "Strength", "Hermit", "Magician", "Lovers", "Moon", "Strength", "Temperance", "Lovers"],
    ["Strength", "Empress", "Magician", "Fool", "Moon", "Lovers", "Hierophant", "Priestess", "Emperor", "Hermit", "Empress", "Hierophant", "Moon", "Sun", "Magician", "Justice", "Death", "Justice", "Empress", "Temperance", "Star"],
    ["Judgement", "Strength", "Strength", "Strength", "Priestess", "Hanged", "Hanged", "Temperance", "Priestess", "Judgement", "Fortune", "Star", "Death", "Hermit", "Devil", "Emperor", "Chariot", "Emperor", "Lovers", "Priestess", "Hanged"],
    ["Empress", "Tower", "Empress", "Fool", "Hermit", "Moon", "Fool", "Magician", "Priestess", "Justice", "Priestess", "Strength", "Hierophant", "Hanged", "Sun", "Hermit", "Hanged", "Emperor", "Justice", "Temperance", "-"],
    ["Star", "Fortune", "Chariot", "Sun", "Hierophant", "Star", "Justice", "Devil", "Star", "Death", "Fool", "Star", "Hanged", "Priestess", "Death", "Justice", "Hermit", "Empress", "Priestess", "Devil", "Empress"],
    ["Star", "Fool", "Chariot", "Hierophant", "Strength", "Magician", "Hanged", "Devil", "Devil", "Magician", "Moon", "Empress", "Devil", "Death", "Chariot", "Star", "Lovers", "Lovers", "Priestess", "Empress", "-"],
    ["Justice", "Sun", "Lovers", "Emperor", "Devil", "Emperor", "Fortune", "Moon", "Magician", "Devil", "Tower", "Emperor", "Justice", "Fool", "Temperance", "Hermit", "Star", "Hierophant", "Hanged", "Hermit", "-"],
    ["Lovers", "Chariot", "Hermit", "Fool", "Death", "Moon", "Tower", "Emperor", "Priestess", "Death", "Tower", "Lovers", "Justice", "Lovers", "Justice", "Devil", "Emperor", "Emperor", "Empress", "Hierophant", "-"],
    ["Fortune", "Emperor", "Moon", "Judgement", "Chariot", "Emperor", "Judgement", "Hierophant", "Chariot", "Empress", "Magician", "Devil", "Fortune", "Justice", "Judgement", "Star", "Tower", "Hanged", "Priestess", "Chariot", "-"],
    ["Hermit", "Hierophant", "Empress", "Fool", "Sun", "Lovers", "Hierophant", "Magician", "Sun", "Death", "Magician", "Devil", "Sun", "Fortune", "Hierophant", "Fortune", "Hermit", "Star", "Emperor", "Moon", "-"],
    ["Empress", "Sun", "Empress", "Moon", "Strength", "Magician", "Hanged", "Fool", "Star", "Temperance", "Strength", "Hierophant", "Magician", "Hanged", "Hanged", "Death", "Hanged", "Death", "Moon", "Strength", "-"],
    ["Empress", "Fortune", "Fool", "Lovers", "Devil", "Magician", "Emperor", "Priestess", "Judgement", "Tower", "Chariot", "Tower", "Empress", "Empress", "Fortune", "Lovers", "Death", "Chariot", "Death", "Sun", "-"],
    ["Temperance", "Sun", "Temperance", "Star", "Hanged", "Fool", "Emperor", "Tower", "Sun", "Temperance", "Fool", "Temperance", "Fool", "Strength", "Chariot", "Death", "Lovers", "Lovers", "Hermit", "Chariot", "Judgement"],
]

let fusionChartRaceIndex: [String: Int] = Dictionary(
    uniqueKeysWithValues: fusionChartRaces.enumerated().map { ($1, $0) }
)


// Returns result arcana when fusing two personas.
// Returns nil for special/impossible fusions.
func fusionResultArcana(arcana1: String, arcana2: String) -> String? {
    guard let i = fusionChartRaceIndex[arcana1],
          let j = fusionChartRaceIndex[arcana2] else { return nil }
    let result = fusionChartTable[i][j]
    return result == "-" ? nil : result
}

// Returns the fused persona given two input personas.
func fusePersonas(_ a: PersonaEntry, _ b: PersonaEntry) -> PersonaEntry? {
    guard let resultArcana = fusionResultArcana(arcana1: a.arcana, arcana2: b.arcana),
          a.name != b.name else { return nil }
    let targetLevel = (a.level + b.level) / 2 + 1
    let candidates = p4gPersonas.filter { $0.arcana == resultArcana && $0.name != a.name && $0.name != b.name }
    // Pick lowest level >= targetLevel, or highest if none qualify
    let above = candidates.filter { $0.level >= targetLevel }.sorted { $0.level < $1.level }
    let below = candidates.sorted { $0.level > $1.level }
    return above.first ?? below.first
}
