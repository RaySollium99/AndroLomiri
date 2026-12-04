-keep class net.sollium.androlomiri.KeyboardShortcutsPrompt {
    public static void showIfNeeded(android.app.Activity);
}

-keep class net.sollium.androlomiri.ExternalDisplay {
    public static void start(android.app.Activity);
    public static void background(android.app.Activity);
    public static void showKeyboard(android.app.Activity);
    public static void stop(android.app.Activity);
    native <methods>;
}

-keep class net.sollium.androlomiri.TrackpadControls {
    native <methods>;
}

-keep class net.sollium.androlomiri.PhoneKeyboard {
    native <methods>;
}

-keep class net.sollium.androlomiri.SetupWebView {
    public static void show(android.app.Activity, java.lang.String);
}
