plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.my_expense_habit_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973" 
    
    // ⭐ تم التحديث: إضافة multiDexEnabled
    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.my_expense_habit_app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // ⭐ تم التحديث: هذا مطلوب لدعم coreLibraryDesugaring
        multiDexEnabled = true
    }

    compileOptions {
        // ⭐ تم التحديث: تفعيل coreLibraryDesugaring (الصيغة الجديدة)
        isCoreLibraryDesugaringEnabled = true // ⭐ تم التحديث: هذا السطر مهم
        sourceCompatibility = JavaVersion.VERSION_1_8 // ⭐ تم التحديث: استخدام VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8 // ⭐ تم التحديث: استخدام VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_1_8.toString() // ⭐ تم التحديث: استخدام VERSION_1_8
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

// ⭐ تم التحديث: إضافة التبعية المطلوبة
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.3") // ⭐ هذا السطر مهم
}

apply(plugin = "com.google.gms.google-services") // ← صيغة Kotlin

// --- أضف هذا فقط إذا كنت ترغب في رؤية تفاصيل التحذيرات ---
// tasks.withType<JavaCompile> {
//     options.compilerArgs = listOf("-Xlint:deprecation")
// }