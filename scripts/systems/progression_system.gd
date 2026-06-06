class_name ProgressionSystem
extends RefCounted


static func grant_experience(profile: CharacterProfile, amount: int) -> int:
	if profile == null:
		return 0
	profile.experience += max(0, amount)
	var levels_gained := 0
	while profile.experience >= profile.experience_to_next_level:
		profile.experience -= profile.experience_to_next_level
		profile.level += 1
		levels_gained += 1
		profile.max_hp += 10
		profile.hp = profile.max_hp
		profile.experience_to_next_level = int(profile.experience_to_next_level * 1.35) + 25
	return levels_gained

