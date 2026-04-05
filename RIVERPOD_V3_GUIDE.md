# Riverpod 3.0 State Management Guide

Riverpod 3.0 ek modern, reactive, aur safe state management framework hai. Yeh purane `Provider` package ka ek behtar version hai jo compile-time safety aur behtar performance deta hai.

---

### 1. Riverpod 3 ke Core Concepts

#### A. ProviderScope
App ke root mein ise lagana zaroori hai taaki poori app providers ko access kar sake.
```dart
void main() {
  runApp(ProviderScope(child: MyApp()));
}
```

#### B. ConsumerWidget / ConsumerStatefulWidget
UI mein providers ko "listen" ya "watch" karne ke liye hum in widgets ka use karte hain. Isme humein ek `ref` object milta hai.
*   **`ref.watch(provider)`:** Jab provider badlega, UI automatically rebuild hogi. (Best for `build` method).
*   **`ref.read(provider)`:** Sirf ek baar value lene ke liye (Best for `onPressed` ya functions).

#### C. AsyncValue
Jab data server se aata hai, Riverpod humein `AsyncValue` deta hai jisme 3 states hoti hain: `data`, `loading`, aur `error`.

---

### 2. Kaunsa Provider kab use karein? (Modern Style)

Riverpod 3 mein hum `@riverpod` annotation (Generator) use karte hain.

#### i. Functional Providers (Read-only / Logic)
Jab aapko sirf kuch data calculate karna ho ya static data chahiye ho.
```dart
@riverpod
String label(Ref ref) => 'Hello World';
```
*   **Kab use karein?** Constant values ya simple logic ke liye.

#### ii. FutureProvider (Asynchronous Data)
Jab data API se ya database se aa raha ho.
```dart
@riverpod
Future<User> user(Ref ref, int id) async {
  return await api.getUser(id);
}
```
*   **Kab use karein?** API calls, File reading, ya koi bhi Future operation ke liye. Isme `AsyncValue` milta hai.

#### iii. NotifierProvider (Mutable State)
Jab aapko state ko **badalna (change)** ho (jaise Counter, Login status).
```dart
@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0; // Initial state

  void increment() => state++; // Update state
}
```
*   **Kab use karein?** Form handling, Shopping cart, Auth state, ya jab bhi `setState` jaisa kaam provider se karna ho.

---

### 3. Summary Table: Choosing the Right Tool

| Case | Provider Type | UI Usage |
| :--- | :--- | :--- |
| **Simple Data** | `Provider` (Functional) | `ref.watch(labelProvider)` |
| **API Call (GET)** | `FutureProvider` | `userAsync.when(...)` |
| **Real-time Data** | `StreamProvider` | `streamAsync.when(...)` |
| **Logic + State Change** | `NotifierProvider` | `ref.read(notifier.notifier).doSomething()` |

---

### 4. Riverpod 3 ke Best Practices

1.  **Code Generation Use Karein:** Hamesha `riverpod_generator` use karein. Isse boilerplate kam hota hai aur providers auto-dispose ho jate hain.
2.  **Logic ko UI se alag rakhein:** Saara API call aur calculation Notifiers ya Providers mein hona chahiye.
3.  **Family (Parameters):** Agar provider ko input chahiye (jaise user ID), toh function mein parameter pass karein: `userProvider(id)`.
4.  **AsyncValue.when:** UI mein loading aur error handle karne ka ye sabse safe tarika hai.

---

### 6. Functional vs Class-Based Providers

Riverpod 3 mein do main styles hain providers likhne ke. Dono hi `@riverpod` use karte hain par unka maqsad alag hai.

#### A. Functional Providers (Read-Only / Simple Logic)
Yeh ek simple function hota hai jo koi value return karta hai.

*   **Concept:** Isme aap state ko **bahar se change nahi kar sakte**. Yeh sirf data calculate ya fetch karke deta hai.
*   **Code Style:**
    ```dart
    @riverpod
    Future<User> fetchUser(Ref ref, int id) async {
      return await api.getUser(id);
    }
    ```
*   **Use Cases:**
    1.  **API GET Requests:** Jab aapko sirf server se data laana ho.
    2.  **Computed State:** Do alag providers ka data mila kar kuch naya banana.
    3.  **Static Data:** App configuration ya constants provide karna.
    4.  **Service Injection:** Database ya API service ka instance provide karna.

#### B. Class-Based Providers (Notifier)
Yeh ek class hoti hai jo `_$ClassName` ko extend karti hai. Isme aap methods likh sakte hain jo state ko modify karte hain.

*   **Concept:** Isme aap **State ko change (mutate) kar sakte hain**. Isme `state` naam ka variable pehle se hota hai.
*   **Code Style:**
    ```dart
    @riverpod
    class Counter extends _$Counter {
      @override
      int build() => 0; // Initial state

      void increment() => state++; // State change method
    }
    ```
*   **Use Cases:**
    1.  **User Input / Forms:** Jab user kuch type kare ya button dabaye aur UI update ho.
    2.  **Complex App State:** Shopping cart, authentication status, ya theme toggle.
    3.  **Pagination:** Page number track karna aur data load karna.
    4.  **Optimistic UI:** Server response se pehle hi UI update kar dena.

---

### Comparison Table:

| Feature | Functional Provider | Class-Based (Notifier) |
| :--- | :--- | :--- |
| **Pehchaan** | `ReturnType name(Ref ref)` | `class Name extends _$Name` |
| **State Mutation** | Nahi (Sirf build karta hai) | Haan (Methods ke zariye) |
| **Complexity** | Simple / Straightforward | Medium to High |
| **Main Use** | Data Fetching / Logic | State Management / UI Action |
| **Async Support** | `Future<T>` ya `Stream<T>` | `AsyncNotifier` (Auto-handled) |

---

### Summary Advice:
*   Agar aapka goal sirf **Data dikhana** hai (API se laakar), toh **Functional Provider** use karein.
*   Agar aapka goal **Data badalna** hai (User actions ke zariye), toh **Class-Based Provider** use karein.

---

### 7. Advanced Notifiers: Automatic State Management

Class-based providers (Notifiers) Riverpod ke sabse powerful features mein se ek hain. Yeh sirf state store nahi karte, balki **Loading** aur **Error** states ko automatically manage bhi karte hain.

#### A. Build Method ke Types (Automatic Switching)
Riverpod Generator (`@riverpod`) aapke `build()` method ke **Return Type** ko dekh kar provider ka behavior decide karta hai:

| Agar `build()` return kare... | Provider Type | UI mein kya milega? |
| :--- | :--- | :--- |
| `User` (Simple Object) | **Notifier** | `User` (Synchronous data) |
| `Future<User>` | **AsyncNotifier** | `AsyncValue<User>` (Auto Loading/Error) |
| `Stream<User>` | **StreamNotifier** | `AsyncValue<User>` (Real-time + Auto Loading/Error) |

#### B. Automatic Loading/Error Handling
Jab aap `Future` ya `Stream` return karte hain, toh Riverpod:
1.  Jab tak data nahi aata -> UI ko `AsyncLoading` bhejta hai.
2.  Agar error aata hai -> UI ko `AsyncError` bhejta hai.
3.  Data aane par -> UI ko `AsyncData` bhejta hai.

#### C. Power of `ref` (Providers ka Connection)
Class ke andar aap `ref` use karke dusre providers ko **watch** ya **read** kar sakte hain. Isse aap complex logic bina kisi extra code ke likh sakte hain.

**Example Code:**
```dart
@riverpod
class UserProfileNotifier extends _$UserProfileNotifier {
  @override
  Future<User> build() async {
    // 1. Dusre provider (ID) ko watch karein
    final id = ref.watch(selectedUserIdProvider);
    
    // 2. API call karein (Riverpod auto-handles states)
    return await api.getUser(id);
  }

  // 3. Custom Methods (State change karne ke liye)
  Future<void> updateName(String newName) async {
    state = const AsyncLoading(); 
    try {
      final updatedUser = await api.updateName(newName);
      state = AsyncData(updatedUser); // Data update karein
    } catch (e, st) {
      state = AsyncError(e, st); // Error handle karein
    }
  }
}
```

---

### 8. Common Commands

Riverpod generator ke liye ye command chalate rehna chahiye:
```bash
dart run build_runner watch --delete-conflicting-outputs
```
