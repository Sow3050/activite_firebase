# Configuration Gradle pour Firebase (Android)

Les projets Flutter récents utilisent des fichiers **Kotlin** (`.kts`).
Si votre projet a des fichiers `build.gradle` (sans `.kts`), voir la section « Ancien format » en bas.

## 1. `android/settings.gradle.kts`

Dans le bloc `plugins { ... }`, ajouter la ligne du plugin Google Services :

```kotlin
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "..." apply false
    id("org.jetbrains.kotlin.android") version "..." apply false
    // Plugin Google Services (lecture de google-services.json)
    id("com.google.gms.google-services") version "4.4.4" apply false
}
```

> Le cours indique `android/build.gradle`. Dans les projets Flutter récents, les versions
> des plugins sont déclarées dans `settings.gradle.kts` : c'est là qu'il faut ajouter la ligne.

## 2. `android/app/build.gradle.kts`

Dans le bloc `plugins { ... }`, ajouter :

```kotlin
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    // Plugin Google Services
    id("com.google.gms.google-services")
}
```

À la fin du fichier, ajouter (ou compléter) le bloc `dependencies` avec le BoM Firebase :

```kotlin
dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.11.0"))
}
```

Toujours dans ce fichier, noter l'identifiant de l'application (à saisir dans la console Firebase) :

```kotlin
defaultConfig {
    applicationId = "com.example.activite_firebase"
    ...
}
```

Si la compilation signale un `minSdk` trop bas, remplacer `minSdk = flutter.minSdkVersion` par `minSdk = 23`.

## 3. `google-services.json`

Le fichier téléchargé depuis la console Firebase va dans **`android/app/google-services.json`**.

## Ancien format (`build.gradle` en Groovy)

`android/build.gradle` :

```groovy
plugins {
    id 'com.google.gms.google-services' version '4.4.4' apply false
}
```

`android/app/build.gradle` :

```groovy
plugins {
    id 'com.google.gms.google-services'
}
dependencies {
    implementation platform('com.google.firebase:firebase-bom:34.11.0')
}
```
