# Дополнение к Info.plist (задание 2)

Если создаёте проект со **Storyboard** по умолчанию:

1. Удалите `Main.storyboard` или не используйте его.
2. В **Info → Application Scene Manifest → Scene Configuration → Application Session Role → Item 0**  
   очистите поле **Storyboard name** (оставьте пустым), если `SceneDelegate` создаёт окно в коде (как в примере из репозитория).
3. Убедитесь, что класс **SceneDelegate** указан в **Info.plist** внутри сцены (Xcode делает это автоматически при наличии файла `SceneDelegate`).

Альтернатива: удалить весь блок **Application Scene Manifest** и создавать `UIWindow` в `AppDelegate` (lifecycle без Scene) — не забудьте перенести создание `rootViewController` из `SceneDelegate` в `AppDelegate`.
