# Заказы (Orders)

Flutter-приложение для создания заказов через API. Реализовано тестовое задание: модель заказа, API-клиент (Dio + Retrofit), обработка ошибок и экран с кнопкой создания заказа. Дополнительно используется **connectivity_plus** для проверки наличия интернет-соединения перед запросом; при отсутствии сети пользователю показывается сообщение на экране.

## Запуск проекта

```bash
# Установка зависимостей
flutter pub get

# Запуск приложения (выберите устройство/эмулятор при необходимости)
flutter run
```

По умолчанию используется **мок API** — реальные HTTP-запросы не выполняются. После нажатия «Создать заказ» отображается индикатор загрузки, затем карточка с тестовым заказом.

---

## Реализация

### 1. Модель Order (`lib/models/order.dart`)

- Поля: `orderId`, `status`, `paymentUrl` (nullable).
- Метод `fromJson` через `json_serializable` (файл `order.g.dart` написан вручную).

### 2. ApiException (`lib/exceptions/api_exception.dart`)

- Кастомное исключение с полем `message` для ошибок API.

### 3. createOrder (`lib/services/order_service.dart`)

- Используется **async/await**.
- **Статус 200** — парсится ответ в `Order`.
- **Статус 400+** — из тела ответа извлекается сообщение и выбрасывается `ApiException`.
- **Отсутствие интернета** — перед запросом проверка через **connectivity_plus** (`checkConnectivity()`); при отсутствии соединения запрос не выполняется и на экране показывается сообщение. Дополнительно обрабатываются ошибки Dio: `connectionError`, `connectionTimeout`, `unknown` → то же сообщение.
- **Таймаут 10 секунд** — через `Future.timeout(Duration(seconds: 10))`, при срабатывании — `ApiException` с текстом о таймауте.
- При любой ошибке выбрасывается `ApiException`.

### 4. OrderController (`lib/controllers/order_controller.dart`)

- Состояния: `initial`, `loading`, `success`, `error`.
- Метод `submitOrder(userId, serviceId)` перед запросом выставляет `loading`, при успехе — `success`, при ошибке — `error` и сохраняет текст в `errorMessage`.
- Наследует `ChangeNotifier` для обновления UI.

### 5. Виджет экрана (`lib/widgets/order_screen.dart`)

- Кнопка «Создать заказ».
- Во время запроса — индикатор загрузки и блокировка кнопки (`onPressed: null` при `loading`).
- При ошибке — текст ошибки и кнопка «Повторить попытку».
- При успехе — карточка с данными заказа.

### Стек и мок

- **Dio + Retrofit**: интерфейс в `lib/api/orders_api.dart`, реализация в `lib/api/orders_api.g.dart` (ручная из-за несовместимости версий retrofit_generator).
- **connectivity_plus**: проверка наличия соединения перед запросом в `OrderService` (геттер `hasConnection`); при отсутствии сети показывается сообщение на экране.
- **Мок**: `OrdersApiMock` в `lib/api/orders_api_mock.dart` — без реального HTTP, задержка ~800 мс и возврат тестового `Order`.

Для использования реального API замени в `main.dart` создание API на:

```dart
final dio = Dio()
  ..options.connectTimeout = const Duration(seconds: 10)
  ..options.receiveTimeout = const Duration(seconds: 10);
final api = OrdersApi(dio, baseUrl: 'https://your-api.com');
```

---

## Getting Started (Flutter)

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Online documentation](https://docs.flutter.dev/)
