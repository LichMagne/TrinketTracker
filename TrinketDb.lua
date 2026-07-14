-- Declaración de la tabla global para que Core.lua pueda leerla
TrinketTrackerDB = {}

-- ==========================================
-- DICCIONARIO BILINGÜE DE ABALORIOS (WOTLK 3.3.5a)
-- ==========================================
-- Formato: [ID_Objeto] = { buffName = {"Nombre_Inglés", "Nombre_Español"}, icd = Segundos }

local db = {
    -- ==========================================
    -- CIUDADELA DE LA CORONA DE HIELO (ICC)
    -- ==========================================
    -- Testamento del Libramorte (Deathbringer's Will)
    [50362] = {
        buffName = {
            "Agility of the Vrykul", "Strength of the Taunka", "Power of the Iron Dwarves", "Aim of the Vrykul",
            "Speed of the Vrykul", "Power of the Taunka", -- English
            "Agilidad de los vrykul", "Fuerza de los taunka", "Poder de los hierro negro", "Puntería de los vrykul",
            "Velocidad de los vrykul"                     -- Español
        },
        icd = 105
    },
    [50363] = {
        buffName = {
            "Agility of the Vrykul", "Strength of the Taunka", "Power of the Iron Dwarves", "Aim of the Vrykul",
            "Speed of the Vrykul", "Power of the Taunka",
            "Agilidad de los vrykul", "Fuerza de los taunka", "Poder de los hierro negro", "Puntería de los vrykul",
            "Velocidad de los vrykul"
        },
        icd = 105
    },

    -- Calavera dentuda susurrante (Whispering Fanged Skull)
    [50342] = { buffName = { "Icy Rage", "Furia gélida" }, icd = 45 },
    [50343] = { buffName = { "Icy Rage", "Furia gélida" }, icd = 45 },

    -- Objeto desprendido extraño / DFO (Dislodged Foreign Object)
    [50348] = { buffName = { "Expansive Magic", "Magia expansiva" }, icd = 45 },
    [50365] = { buffName = { "Expansive Magic", "Magia expansiva" }, icd = 45 },

    -- Filacteria del exánime innombrable (Phylactery of the Nameless Lich)
    [50360] = { buffName = { "Immense Power", "Poder inmenso" }, icd = 100 },
    [50346] = { buffName = { "Immense Power", "Poder inmenso" }, icd = 100 },

    -- Abominación diminuta en un tarro (Tiny Abomination in a Jar)
    [50316] = { buffName = { "Mote of Anger", "Mota de ira" } },
    [50328] = { buffName = { "Mote of Anger", "Mota de ira" } },

    -- Moneda de la lengua de un cadáver (Corpse Tongue Coin)
    [50345] = { buffName = { "Assimilated Armor", "Armadura asimilada" }, icd = 45 },
    [50364] = { buffName = { "Assimilated Armor", "Armadura asimilada" }, icd = 45 },

    -- Catalejo de Muradin (Muradin's Spyglass)
    [50340] = { buffName = { "Accumulation of Intellect", "Acumulación de intelecto" } },
    [50366] = { buffName = { "Accumulation of Intellect", "Acumulación de intelecto" } },

    -- ==========================================
    -- SAGRARIO RUBÍ (RS)
    -- ==========================================
    -- Escama Crepuscular afilada (Sharpened Twilight Scale)
    [54569] = { buffName = { "Twilight Might", "Poderío Crepuscular" }, icd = 45 },
    [54590] = { buffName = { "Twilight Might", "Poderío Crepuscular" }, icd = 45 },

    -- Escama Crepuscular carbonizada (Charred Twilight Scale)
    [54572] = { buffName = { "Twilight Flames", "Llamas crepusculares" }, icd = 45 },
    [54588] = { buffName = { "Twilight Flames", "Llamas crepusculares" }, icd = 45 },

    -- Escama Crepuscular resplandeciente (Glowing Twilight Scale)
    [54573] = { buffName = { "Glowing Light", "Luz resplandeciente" }, icd = 15 },
    [54589] = { buffName = { "Glowing Light", "Luz resplandeciente" }, icd = 15 },

    -- ==========================================
    -- PRUEBA DEL CRUZADO (TOC)
    -- ==========================================
    -- Veredicto de la Muerte / Elección de la Muerte (Death's Choice / Death's Verdict)
    [47115] = { buffName = { "Paragon", "Supremacy", "Paragón", "Dechado", "Supremacía" }, icd = 45, duration = 15 },
    [47131] = { buffName = { "Paragon", "Supremacy", "Paragón", "Dechado", "Supremacía" }, icd = 45, duration = 15 },
    [47303] = { buffName = { "Paragon", "Supremacy", "Paragón", "Dechado", "Supremacía" }, icd = 45, duration = 15 },
    [47464] = { buffName = { "Paragon", "Supremacy", "Paragón", "Dechado", "Supremacía" }, icd = 45, duration = 15 },

    -- Consuelo de los caídos / derrotados (Solace of the Fallen / Defeated)
    [47041] = { buffName = { "Energize", "Energizar" } },
    [47059] = { buffName = { "Energize", "Energizar" } },
    [47271] = { buffName = { "Energize", "Energizar" } },
    [47432] = { buffName = { "Energize", "Energizar" } },

    -- ==========================================
    -- ULDUAR (10 y 25 / Normal y Hard Mode)
    -- ==========================================
    -- Cristal meteorítico (Meteorite Crystal)
    [46051] = {
        buffName = {
            "Meteoric Inspiration", "Inspiración meteórica",
            "Meteorite Energy", "Energía meteórica"
        },
        stackMultiplier = 75
    },

    -- Piedra rúnica de Mjolnir (Mjolnir Runestone)
    [45931] = { buffName = { "Mjolnir Runestone", "Piedra rúnica de Mjolnir" }, icd = 45 },

    -- Materia oscura (Dark Matter)
    [46038] = { buffName = { "Implosion", "Implosión" }, icd = 45 },

    -- Rastro del cometa (Comet's Trail)
    [45609] = { buffName = { "Comet's Trail", "Rastro del cometa" }, icd = 45 },

    -- Llama de los cielos (Flare of the Heavens)
    [45518] = { buffName = { "Flare of the Heavens", "Llama de los cielos" }, icd = 45 },

    -- Ruego de Pandora (Pandora's Plea)
    [45490] = { buffName = { "Pandora's Plea", "Ruego de Pandora" }, icd = 45 },

    -- Sangre del dios antiguo (Blood of the Old God)
    [45522] = { buffName = { "Blood of the Old God", "Power of the Old God", "Sangre del dios antiguo", "Poder del dios antiguo" }, icd = 45 },

    -- Ojo de la linfa madre (Eye of the Broodmother)
    [45148] = { buffName = { "Eye of the Broodmother", "Ojo de la linfa madre", "Ojo de la madre de linaje" } },

    -- Infusor de pirita (Pyrite Infuser)
    [45286] = { buffName = { "Pyrite Infusion", "Infusión de pirita" }, icd = 45 },

    -- Abalorios de USO DIRECTO de Ulduar
    [45131] = { buffName = { "Scale of Fates", "Escama de los Destinos" } },
    [45247] = { buffName = { "Wrathstone", "Piedra de ira" } },
    [45130] = { buffName = { "Energy Siphon", "Sifón de energía" } },
    [45158] = { buffName = { "Heart of Iron", "Corazón de hierro" } },
    [45258] = { buffName = { "Furnace Stone", "Piedra de horno" } },
    [45507] = { buffName = { "Repelling Charge", "Carga repelente" } },

    -- Recuerdo de Sif (Sif's Remembrance)
    [45929] = { buffName = { "Memories of Love", "Recuerdos de amor" }, icd = 45 },
    -- Demostración de fe (Show of Faith)
    [45535] = { buffName = { "Show of Faith", "Demostración de fe" }, icd = 45 },

    -- Piedra de enfoque elemental (Elemental Focus Stone)
    [45826] = { buffName = { "Elemental Focus Stone", "Piedra de enfoque elemental" }, icd = 45 },


    -- ==========================================
    -- NAXX / OS /EOE  (10 y 25 / Normal)
    -- ==========================================

    [40432] = {
        buffName = { "Illustration of the Dragon Soul", "Ilustración del Alma de Dragón" },
        stackMultiplier = 20
    },



    -- Maldición moribunda (Dying Curse)
    [40255] = { buffName = { "Dying Curse", "Maldición moribunda" }, icd = 45 },



    -- ==========================================
    -- MAZMORRAS, BANDAS TIER 7 Y EMBLEMAS
    -- ==========================================
    -- Escorpión incrustado de agujas (Needle-Encrusted Scorpion)
    [50198] = { buffName = { "Needle Strikes", "Golpes de la Aguja" }, icd = 45 },

    -- Runa de abisal (Abyssal Rune)
    [47213] = { buffName = { "Illusory Power", "Poder ilusorio" }, icd = 45 },

    -- Campana siniestra (Grim Toll)
    [40256] = { buffName = { "Grim Toll", "Tañido siniestro" }, icd = 45 },

    -- Granizo (Sundial of the Exiled)
    [40682] = { buffName = { "Lightning Growth", "Crecimiento del relámpago" }, icd = 45 },

    -- Naipe de la Luna Negra: Grandeza (Darkmoon Card: Greatness)
    [42987] = { buffName = { "Greatness", "Grandeza" }, icd = 45 },
    [44253] = { buffName = { "Greatness", "Grandeza" }, icd = 45 },
    [44254] = { buffName = { "Greatness", "Grandeza" }, icd = 45 },
    [44255] = { buffName = { "Greatness", "Grandeza" }, icd = 45 },



    [37390] = { buffName = { "Meteorite Whetstone", "Piedra de afilar de meteorito" }, icd = 45 },
}

-- Asignamos la tabla local a la global para que Core.lua la lea instantáneamente
for k, v in pairs(db) do
    TrinketTrackerDB[k] = v
end
