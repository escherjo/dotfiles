-- https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Verfügbare Monitore + Beschreibung: hyprctl monitors all
--
-- "Profile": jeder externe Monitor bekommt seine eigene Regel über die
-- Beschreibung (desc:...), nicht über den Port. Hyprland wendet automatisch
-- die Regel des gerade angesteckten Monitors an.

-- Fallback für unbekannte Monitore: native Auflösung, 1:1, oben über dem Laptop
hl.monitor({ output = "", mode = "preferred", position = "auto-center-up", scale = 1 })

-- X1 Carbon intern (Panel ist nativ 1920x1200; 3024x1890 ist ein Custom-Mode = 2240x1400 logisch)
hl.monitor({ output = "eDP-1", mode = "3024x1890@60.00", position = "0x0", scale = 1.35 })
-- Alternative ohne Custom-Mode:
-- hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1.25 })

-- Philips 27" (2560x1440 @ 144 Hz)
hl.monitor({ output = "desc:Philips Consumer Electronics Company 27M2N3500PF", mode = "highrr", position = "auto-center-up", scale = 1 })

-- Weitere Monitore: Beschreibung via `hyprctl monitors all` holen und hier eintragen, z.B.
-- hl.monitor({ output = "desc:HP ...",       mode = "preferred", position = "auto-center-up", scale = 1 })    -- HP 1080p
-- hl.monitor({ output = "desc:...",          mode = "preferred", position = "auto-center-up", scale = 1.5 })  -- Stephanie 4K
-- hl.monitor({ output = "desc:...",          mode = "preferred", position = "auto-center-up", scale = 1 })    -- Station 1440p
