# Inline JSON payload
When you deserialize a JSON payload into classes, declare every class of the payload as a private nested class inside the class that loads it. Do not create separate files for them. Map the payload classes to the domain types and return those.

## Example
```kotlin
// good: SettingsLoader.kt
class SettingsLoader {
    @Serializable
    private data class Vec(val x: Float, val y: Float, val z: Float = 0f)

    @Serializable
    private data class StructureItem(val id: String, val min: Vec, val max: Vec)

    @Serializable
    private data class SettingsData(val name: String, val structure: Collection<StructureItem>)

    fun loadFromFile(path: String): GameSettings {
        val data = Json.decodeFromString<SettingsData>(readResource(path))
        val segments = data.structure.map { WallSegment(it.id, it.min.toVector3(), it.max.toVector3()) }
        return GameSettings(data.name, segments)
    }
}

// bad: Vec.kt
@Serializable
data class Vec(val x: Float, val y: Float, val z: Float = 0f)

// bad: StructureItem.kt
@Serializable
data class StructureItem(val id: String, val min: Vec, val max: Vec)

// bad: SettingsData.kt
@Serializable
data class SettingsData(val name: String, val structure: Collection<StructureItem>)
```
