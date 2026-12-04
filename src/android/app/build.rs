use winit::event_loop::EventLoopProxy;
use winit::platform::android::activity::AndroidApp;

use crate::android::{
    accessibility::AppUserEvent,
    backend::{wayland::WaylandBackend, webview::WebviewBackend},
    proot::setup::setup,
};

pub struct AndroLomiriApp {
    pub frontend: AndroLomiriFrontend,
    pub backend: AndroLomiriBackend,
}

pub struct AndroLomiriFrontend {
    pub android_app: AndroidApp,
    pub proxy: EventLoopProxy<AppUserEvent>,
}

pub enum AndroLomiriBackend {
    /// Use a webview to report setup progress to the user
    /// The setup progress should only be done once, when the user first installed the app
    WebView(WebviewBackend),

    /// Use a wayland compositor to render Linux GUI applications back to the Android Native Activity
    Wayland(WaylandBackend),
}

impl AndroLomiriApp {
    pub fn build(android_app: AndroidApp, proxy: EventLoopProxy<AppUserEvent>) -> Self {
        Self {
            backend: setup(android_app.clone()),
            frontend: AndroLomiriFrontend { android_app, proxy },
        }
    }
}
