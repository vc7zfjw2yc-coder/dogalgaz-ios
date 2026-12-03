#!/bin/bash
# iOS 27 SDK ile derlenen uygulamalar UIScene yaşam döngüsünü kullanmak zorunda,
# yoksa açılır açılmaz kapanır. Bu betik Capacitor projesine SceneDelegate ekler.
set -e
AD=ios/App/App/AppDelegate.swift
PL=ios/App/App/Info.plist
grep -q "class SceneDelegate" "$AD" || cat >> "$AD" <<'SWIFT'

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard scene is UIWindowScene else { return }
        if let app = UIApplication.shared.delegate as? AppDelegate { app.window = window }
    }
}
SWIFT
B=/usr/libexec/PlistBuddy
$B -c "Delete :UIApplicationSceneManifest" "$PL" 2>/dev/null || true
$B -c "Add :UIApplicationSceneManifest dict" "$PL"
$B -c "Add :UIApplicationSceneManifest:UIApplicationSupportsMultipleScenes bool false" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations dict" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations:UIWindowSceneSessionRoleApplication array" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations:UIWindowSceneSessionRoleApplication:0 dict" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations:UIWindowSceneSessionRoleApplication:0:UISceneConfigurationName string Default Configuration" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations:UIWindowSceneSessionRoleApplication:0:UISceneDelegateClassName string App.SceneDelegate" "$PL"
$B -c "Add :UIApplicationSceneManifest:UISceneConfigurations:UIWindowSceneSessionRoleApplication:0:UISceneStoryboardFile string Main" "$PL"
echo "UIScene eklendi"
tail -12 "$AD"
