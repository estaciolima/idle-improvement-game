class_name CharacterCustomization
extends RefCounted

const BODY_STYLES := ["body_a", "body_b", "body_c"]
const HAIR_STYLES := ["hair_short", "hair_bob", "hair_spiky"]
const OUTFITS := ["outfit_rookie", "outfit_mage", "outfit_knight"]
const PALETTES := ["palette_sakura", "palette_mint", "palette_sky"]

var body_style := BODY_STYLES[0]
var hair_style := HAIR_STYLES[0]
var outfit := OUTFITS[0]
var palette := PALETTES[0]


static func from_dict(data: Dictionary):
	var customization = load("res://scripts/models/character_customization.gd").new()
	customization.body_style = str(data.get("body_style", customization.body_style))
	customization.hair_style = str(data.get("hair_style", customization.hair_style))
	customization.outfit = str(data.get("outfit", customization.outfit))
	customization.palette = str(data.get("palette", customization.palette))
	return customization


func to_dict() -> Dictionary:
	return {
		"body_style": body_style,
		"hair_style": hair_style,
		"outfit": outfit,
		"palette": palette,
	}


func is_valid() -> bool:
	return body_style in BODY_STYLES \
		and hair_style in HAIR_STYLES \
		and outfit in OUTFITS \
		and palette in PALETTES


func sanitize() -> void:
	if body_style not in BODY_STYLES:
		body_style = BODY_STYLES[0]
	if hair_style not in HAIR_STYLES:
		hair_style = HAIR_STYLES[0]
	if outfit not in OUTFITS:
		outfit = OUTFITS[0]
	if palette not in PALETTES:
		palette = PALETTES[0]
