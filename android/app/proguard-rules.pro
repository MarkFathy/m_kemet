# Flutter/Dart
-keepattributes *Annotation*

# Firebase Cloud Messaging entry points
-keep class com.google.firebase.messaging.** { *; }
-keep class com.google.firebase.iid.** { *; }

# Awesome Notifications builds models from payload maps
-keep class me.carda.awesome_notifications.** { *; }

# ML Kit document scanner
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

# Google Play Core (referenced by Flutter deferred components)
-dontwarn com.google.android.play.core.**
