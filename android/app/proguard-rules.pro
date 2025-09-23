# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Flutter specific rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Firebase rules
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Stripe SDK rules
-keep class com.stripe.android.** { *; }
-keep class com.stripe.android.pushProvisioning.** { *; }
-keep class com.reactnativestripesdk.** { *; }

# Keep Stripe classes that are being referenced
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivity$g { *; }
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Args { *; }
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Error { *; }
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter { *; }
-keep class com.stripe.android.pushProvisioning.PushProvisioningEphemeralKeyProvider { *; }

# Keep the specific missing classes mentioned in the error
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivity$g
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Args
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter$Error
-keep class com.stripe.android.pushProvisioning.PushProvisioningActivityStarter
-keep class com.stripe.android.pushProvisioning.PushProvisioningEphemeralKeyProvider

# Keep all Stripe push provisioning related classes
-keep class com.stripe.android.pushProvisioning.** { *; }

# Keep React Native Stripe SDK classes
-keep class com.reactnativestripesdk.pushprovisioning.** { *; }

# Flutter Stripe specific rules
-keep class com.flutter.stripe.** { *; }
-keep class io.flutter.plugins.flutter_stripe.** { *; }

# Additional Stripe rules for better compatibility
-keep class com.stripe.android.core.** { *; }
-keep class com.stripe.android.model.** { *; }
-keep class com.stripe.android.payments.** { *; }
-keep class com.stripe.android.paymentsheet.** { *; }
-keep class com.stripe.android.paymentmethod.** { *; }

# Keep all classes that might be referenced by Stripe
-dontwarn com.stripe.android.pushProvisioning.**
-dontwarn com.reactnativestripesdk.pushprovisioning.**
-dontwarn com.flutter.stripe.**
-dontwarn io.flutter.plugins.flutter_stripe.**

# Additional rules for Stripe compatibility
-keepclassmembers class com.stripe.android.** {
    public <methods>;
    public <fields>;
}

# Keep all enum classes (Stripe uses many enums)
-keepclassmembers enum com.stripe.android.** {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep all classes that might be used via reflection
-keep class com.stripe.android.** { *; }
-keepclassmembers class com.stripe.android.** {
    <fields>;
    <methods>;
}

# General rules for third-party libraries
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes InnerClasses
-keepattributes EnclosingMethod

# Keep native methods
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep Parcelable implementations
-keep class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# Keep Serializable classes
-keepnames class * implements java.io.Serializable
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    !static !transient <fields>;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}
