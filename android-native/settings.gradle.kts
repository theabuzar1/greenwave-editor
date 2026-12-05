// The spike shell: a native Kotlin + Jetpack Compose app over the Rust
// engine (src/crates/concat-mobile). Its own application id, so it installs
// beside the shipping Slint app and never replaces it.
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        // Google's mirror of Maven Central first: the runners get 429 (too many requests) from repo.maven.apache.org now and then.
        maven { url = uri("https://maven-central.storage-download.googleapis.com/maven2/") }
        mavenCentral()
    }
}
rootProject.name = "concat-spike"
include(":app")

// GreenWave Store: the second brand patch. CI applies
// .github/workflows/2-greenwave-brand.patch first, then Gradle applies this
// one on top (name, backup and restore, UI work). On a plain checkout the
// check fails and nothing is applied, so local builds are untouched.
run {
    val patch = file("brand/store.patch")
    if (patch.exists()) {
        val repo = rootDir.parentFile
        fun git(vararg args: String): Int {
            val proc = ProcessBuilder(listOf("git", "-C", repo.path) + args).redirectErrorStream(true).start()
            proc.inputStream.readBytes()
            return proc.waitFor()
        }
        if (git("apply", "--check", patch.absolutePath) == 0) {
            git("apply", patch.absolutePath)
            println("Applied brand/store.patch")
        }
    }
}
