plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "ua.repeat.repeat"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "ua.repeat.repeat"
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

    // Один і той самий тестовий ключ для всіх збірок, щоб нова версія
    // ставилася поверх старої. Це НЕ ключ для Google Play: перед публікацією
    // потрібен окремий секретний ключ (див. README).
    signingConfigs {
        getByName("debug") {
            storeFile = file("debug.keystore")
            storePassword = "android"
            keyAlias = "androiddebugkey"
            keyPassword = "android"
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

android {
    // Тестовий APK з GitHub збирається лише для 64-бітних ARM-телефонів
    // (--target-platform android-arm64), тож бібліотеки розпізнавання для
    // інших процесорів там зайві (~56 МБ). CI вмикає це через APK_ARM64_ONLY.
    // Для Google Play (.aab) змінна не задається: там є всі процесори,
    // і кожен телефон отримує тільки свою частину.
    if (System.getenv("APK_ARM64_ONLY") == "true") {
        packaging {
            jniLibs {
                excludes += listOf("lib/x86_64/**", "lib/armeabi-v7a/**", "lib/x86/**")
            }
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
