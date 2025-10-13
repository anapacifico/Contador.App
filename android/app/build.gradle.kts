plugins {
    id("com.android.application")
    kotlin("android")                  // <- substitui id("kotlin-android")
    // O plugin do Flutter deve vir depois do Android e do Kotlin:
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.contador"

    // Você pode usar os valores do Flutter, mas recomendo travar números aqui:
    compileSdk = 34                    // Android 14
    // Se preferir usar os valores do Flutter, use: compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.contador"

        minSdk = flutter.minSdkVersion                    // Flutter moderno exige 21+
        targetSdk = 34                 // Exigência do Google Play (>=33); 34 é seguro

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // AGP 8+ -> Java 17
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        release {
            // Ajuste sua assinatura para release antes de subir na Play Store:
            // signingConfig = signingConfigs.getByName("release")
            // Provisório para facilitar build local:
            signingConfig = signingConfigs.getByName("debug")

            // (Opcional) Shrink/obfuscate se quiser:
            // isMinifyEnabled = true
            // proguardFiles(
            //     getDefaultProguardFile("proguard-android-optimize.txt"),
            //     "proguard-rules.pro"
            // )
        }
        debug { /* padrão */ }
    }
}

flutter {
    source = "../.."
}
