extends Node
## Bus sinyal global untuk komunikasi lintas sistem yang saling berjauhan.
##
## Tidak menyimpan state. Pengirim memanggil `EventBus.<sinyal>.emit(...)`,
## penerima menyambung di `_ready()`.

## Dipancarkan setelah sebuah map selesai disiapkan.
@warning_ignore("unused_signal")
signal map_entered(map_id: String, display_name: String)

## Dipancarkan setiap physics frame saat pemain berpindah tempat di field.
@warning_ignore("unused_signal")
signal player_moved(world_position: Vector3)

## Dipancarkan saat nilai flag cerita berubah di GameState.
@warning_ignore("unused_signal")
signal flag_changed(flag_name: String, value: bool)

## Dipancarkan saat karakter baru bergabung ke roster.
@warning_ignore("unused_signal")
signal character_recruited(character_id: String)

## Dipancarkan saat susunan 6 slot party berubah.
@warning_ignore("unused_signal")
signal party_changed(party_slots: Array[String])
