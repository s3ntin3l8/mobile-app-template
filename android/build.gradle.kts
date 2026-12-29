plugins {
    id("com.android.application") version "9.5.3" apply false
    // AGP 9 compiles Kotlin itself (built-in Kotlin), so org.jetbrains.kotlin.android is
    // never applied. Declaring it pins the Kotlin Gradle plugin: AGP depends on an older
    // one than the compose plugin brings, and Gradle would otherwise pick the compiler
    // by its highest-version-wins rule. Keep both Kotlin versions equal.
    id("org.jetbrains.kotlin.android") version "2.5.0" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.5.0" apply false
}
