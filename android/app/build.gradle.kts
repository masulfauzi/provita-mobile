import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Keystore release dibaca dari android/key.properties (tidak di-commit).
// Bila tidak ada, release dev dan staging memakai debug signing, sedangkan release
// prod digagalkan oleh tugas cekKeystoreProd di bawah.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}
val kunciKosong = listOf("storeFile", "storePassword", "keyAlias", "keyPassword")
    .filter { keystoreProperties.getProperty(it).isNullOrBlank() }
// Path relatif dihitung dari android/app.
val berkasKeystore = keystoreProperties.getProperty("storeFile")?.takeIf { it.isNotBlank() }?.let { file(it) }

android {
    namespace = "id.sch.smkn2semarang.bankprovita"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    buildFeatures {
        // Nama aplikasi per flavor lewat resValue("string", "app_name", ...).
        resValues = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "id.sch.smkn2semarang.bankprovita"
        // minSdk 23 dibutuhkan flutter_secure_storage & local_auth.
        minSdk = maxOf(23, flutter.minSdkVersion)
        // Syarat Google Play sejak 31 Agustus 2026: minimal 36 (docs/rilis.md).
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = berkasKeystore
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    flavorDimensions += "env"
    productFlavors {
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "Provita DEV")
        }
        create("staging") {
            dimension = "env"
            applicationIdSuffix = ".stg"
            versionNameSuffix = "-stg"
            resValue("string", "app_name", "Provita STG")
        }
        create("prod") {
            dimension = "env"
            resValue("string", "app_name", "Bank Provita")
        }
    }

    buildTypes {
        release {
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

// Release prod tidak boleh diam-diam ditandatangani dengan kunci debug.
val masalahKeystore = when {
    !keystorePropertiesFile.exists() -> "android/key.properties tidak ditemukan."
    kunciKosong.isNotEmpty() -> "android/key.properties belum lengkap: ${kunciKosong.joinToString()}."
    berkasKeystore?.isFile != true -> "File keystore pada storeFile di android/key.properties tidak ditemukan."
    else -> null
}
val cekKeystoreProd = tasks.register("cekKeystoreProd") {
    val masalah = masalahKeystore
    doLast {
        if (masalah != null) {
            throw GradleException(
                "Build release prod dibatalkan: $masalah " +
                    "Release prod wajib memakai keystore upload, bukan kunci debug. Lihat docs/rilis.md."
            )
        }
    }
}
tasks.matching { it.name == "preProdReleaseBuild" }.configureEach { dependsOn(cekKeystoreProd) }

flutter {
    source = "../.."
}
