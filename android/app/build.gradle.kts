plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Збірка для Google Play — та, яку підписує ключ завантаження. Усе інше —
// тестові збірки: у них свій ID (….test) і назва «… тест», тож вони стоять
// поруч із версією з Google Play, а підробка, підписана відкритим тестовим
// ключем із цього репозиторію, не може прикинутися її оновленням.
val isPlayBuild = System.getenv("UPLOAD_KEYSTORE_PATH") != null

android {
    namespace = "ua.repeat.repeat"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Ідентифікатор у Google Play (обрав Ігор 2026-12-16). Після публікації
        // його змінити не можна. Видання USA/DE матимуть .usa / .de.
        applicationId = "ua.vymova.uk"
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
        // Ключ завантаження для Google Play (upload key). Сам ключ НЕ в
        // репозиторії: CI бере його із секретів GitHub і передає шлях та
        // пароль через змінні середовища (див. tools/play-key/).
        val uploadStore = System.getenv("UPLOAD_KEYSTORE_PATH")
        if (uploadStore != null) {
            create("upload") {
                storeFile = file(uploadStore)
                storeType = "pkcs12"
                storePassword = System.getenv("UPLOAD_KEYSTORE_PASSWORD")
                keyAlias = "upload"
                keyPassword = System.getenv("UPLOAD_KEYSTORE_PASSWORD")
            }
        }
    }

    // Видання з одного коду (Ігор, 2026-12-18):
    //   uk  — Vymova, британська вимова, ua.vymova.uk (як і раніше);
    //   usa — Vymova USA, американська вимова, ua.vymova.usa.
    // Збірка: flutter build apk --flavor uk   або   --flavor usa   або   --flavor de   або   --flavor fr   або   --flavor es   або   --flavor it
    flavorDimensions += "edition"
    productFlavors {
        create("uk") {
            dimension = "edition"
            applicationId = "ua.vymova.uk"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova тест"
        }
        create("usa") {
            dimension = "edition"
            applicationId = "ua.vymova.usa"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova USA тест"
        }
        create("de") {
            dimension = "edition"
            applicationId = "ua.vymova.de"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova DE тест"
        }
        create("fr") {
            dimension = "edition"
            applicationId = "ua.vymova.fr"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova FR тест"
        }
        create("es") {
            dimension = "edition"
            applicationId = "ua.vymova.es"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova ES тест"
        }
        create("it") {
            dimension = "edition"
            applicationId = "ua.vymova.it"
            manifestPlaceholders["appLabel"] =
                if (isPlayBuild) "@string/app_name" else "Vymova IT тест"
        }
    }

    buildTypes {
        configureEach {
            if (!isPlayBuild) applicationIdSuffix = ".test"
        }
        release {
            // Тестові APK — тестовим ключем (ставляться поверх старих),
            // файл .aab для Google Play — ключем завантаження.
            signingConfig = signingConfigs.findByName("upload")
                ?: signingConfigs.getByName("debug")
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
