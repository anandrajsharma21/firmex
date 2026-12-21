plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val firmexReleaseSigning = providers.gradleProperty("firmexReleaseSigning")
    .orElse(providers.gradleProperty("nexuReleaseSigning"))
    .map(String::toBoolean)
    .orElse(false)

android {
    namespace = "com.example.nexu"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.nexu"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    if (firmexReleaseSigning.get()) {
        signingConfigs.create("firmexRelease") {
            fun signingValue(name: String): String =
                providers.environmentVariable(name)
                    .orElse(providers.environmentVariable(name.replaceFirst("FIRMEX_", "NEXU_")))
                    .orNull
                    ?.takeIf(String::isNotBlank)
                    ?: error("Set $name before enabling Firmex release signing.")
            storeFile = file(signingValue("FIRMEX_RELEASE_STORE_FILE"))
            storePassword = signingValue("FIRMEX_RELEASE_STORE_PASSWORD")
            keyAlias = signingValue("FIRMEX_RELEASE_KEY_ALIAS")
            keyPassword = signingValue("FIRMEX_RELEASE_KEY_PASSWORD")
        }
    }

    flavorDimensions += "environment"

    productFlavors {
        create("production") {
            dimension = "environment"
            applicationId = "com.example.nexu"
            manifestPlaceholders["firmexAppName"] = "Firmex"
        }

        create("beta") {
            dimension = "environment"
            applicationId = "com.example.nexu.beta"
            manifestPlaceholders["firmexAppName"] = "Firmex Beta"
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("firmexRelease")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
