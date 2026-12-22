class_name ShopRules
extends RefCounted
## Aturan jumlah beli di toko, dari `quantity` di `shop_rules.json`. Dipakai `ShopUI` (pemilih
## jumlah) dan `GameState.buy_item()` / `buy_rune()`, supaya batas yang ditampilkan dan yang
## diperiksa saat membayar selalu sama.


## Paling banyak sekian dibeli sekaligus.
static func get_max_per_purchase() -> int:
	return maxi(1, DataManager.read_int(_get_rules(), "max_per_purchase", 1))


## Paling banyak sekian disimpan untuk satu barang (inventori atau simpanan Rune).
static func get_max_owned() -> int:
	return maxi(1, DataManager.read_int(_get_rules(), "max_owned", 1))


## Jumlah terbanyak yang bisa dibeli sekarang: dibatasi Potch, batas sekali beli, dan sisa
## tempat di tas. 0 bila satu pun tidak bisa.
static func get_buy_limit(price: int, owned: int, potch: int) -> int:
	var by_potch: int = get_max_per_purchase() if price <= 0 else potch / price
	return maxi(0, mini(mini(by_potch, get_max_per_purchase()), get_max_owned() - owned))


## Alasan `amount` tidak bisa dibeli, atau `""` bila bisa. Kuncinya teks `shop` di `menu_text.json`.
static func get_block_reason(price: int, owned: int, potch: int, amount: int) -> String:
	if owned + maxi(amount, 1) > get_max_owned():
		return "hint_full"
	if potch < price * maxi(amount, 1):
		return "hint_potch"
	return ""


static func _get_rules() -> Dictionary:
	return DataManager.get_entry("shop_rules", "quantity")
