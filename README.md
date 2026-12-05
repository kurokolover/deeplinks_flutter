# Диплинки во Flutter

«Сумки» — учебный каталог Chanel Classic Flap и Hermès Birkin 30 для iOS. По ссылке из сообщения можно сразу открыть карточку конкретной сумки. Если артикула нет, приложение показывает сообщение и предлагает вернуться в каталог.

[Презентация «Диплинки во Flutter» (PDF)](docs/deeplinks.pdf)

## Запуск на iPhone Duo

Понадобятся macOS, Flutter 3.50.1 и Xcode с iOS Simulator. Открой iPhone Duo в Xcode → Open Developer Tool → Device Hub и дождись домашнего экрана. На другом симуляторе iPhone шаги те же.

```sh
git clone https://github.com/kurokolover/deeplinks_flutter.git
cd deeplinks_flutter
flutter pub get
xcrun simctl list devices booted
```

Скопируй UUID из строки нужного iPhone и подставь его вместо `UUID_СИМУЛЯТОРА`. Выполни следующие команды в одном окне терминала. Сборка установится на выбранный симулятор, даже если запущено несколько устройств.

```sh
SIM_ID='UUID_СИМУЛЯТОРА'
flutter build ios --simulator --debug
xcrun simctl install "$SIM_ID" build/ios/iphonesimulator/Runner.app
xcrun simctl launch "$SIM_ID" com.flutterdemo.bagCatalog
```

При обычном запуске откроется каталог с двумя сумками. Для проверки холодного запуска ниже используется `terminate`: эта команда завершает процесс приложения. Открывай ссылки из того же окна терминала. Если iOS запросит подтверждение, нажми **Open**.

## Проверка 1. Карточка Chanel из закрытого приложения

Тестовая ссылка — `flutterdemo://catalog/products/42`.

1. Останови запущенное приложение. Покажи домашний экран симулятора.

   ```sh
   xcrun simctl terminate "$SIM_ID" com.flutterdemo.bagCatalog
   ```

2. Передай ссылку системе. Это воспроизводит открытие ссылки извне.

   ```sh
   xcrun simctl openurl "$SIM_ID" 'flutterdemo://catalog/products/42'
   ```

3. Проверь результат. Открылась карточка **Chanel Classic Flap** с подписью **«Артикул 42»**.

## Проверка 2. Неизвестный артикул

Тестовая ссылка — `flutterdemo://catalog/products/999`.

```sh
xcrun simctl terminate "$SIM_ID" com.flutterdemo.bagCatalog
xcrun simctl openurl "$SIM_ID" 'flutterdemo://catalog/products/999'
```

Проверь, что на экране написано **«Сумка не найдена»** и указан артикул **999**. Нажми **«В каталог»**. Снова должны появиться обе сумки.

## Как ссылка превращается в маршрут

1. iOS находит приложение по схеме `flutterdemo`, зарегистрированной в [Info.plist](ios/Runner/Info.plist). В адресе `flutterdemo://catalog/products/42` слово `catalog` — хост, а `/products/42` — путь.
2. Во Flutter [роутер](lib/main.dart) сопоставляет путь с шаблоном `/products/:id`. Обработчик читает `state.pathParameters['id']` и ищет сумку в локальном каталоге.
3. Оба тестовых пути подходят под этот шаблон. Для `42` обработчик находит сумку и открывает карточку. Для `999` поиск возвращает `null`, поэтому появляется экран «Сумка не найдена».

## Автоматические проверки

```sh
flutter analyze
flutter test
```
