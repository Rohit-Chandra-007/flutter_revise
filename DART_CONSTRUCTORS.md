# Dart Constructors Guide

Dart mein 4 main types ke constructors aur ek special **Copy Constructor (`copyWith`)** pattern sabse zyada use hota hai. Neeche unka simple explanation aur examples diye gaye hain:

---

### 1. Default / Generative Constructor
Yeh sabse basic constructor hai jo class ke variables ko value dene ke liye use hota hai.

```dart
class User {
  String name;
  User(this.name); // Generative constructor
}
```
*   **Simple Meaning:** "Bhai, ye lo name aur ek naya User bana do."

---

### 2. Named Constructor
Agar aap chahte hain ki ek hi class ko alag-alag tareeqon se (different entry points se) create kiya ja sake, toh hum unko **naam** de dete hain.

```dart
class User {
  String name;
  String role;

  User.admin(this.name) : role = "Admin"; // Named Constructor 1
  User.guest() : name = "Guest", role = "Viewer"; // Named Constructor 2
}
```
*   **Simple Meaning:** "Ek hi class ke liye alag-alag darwaze (gates) bana dena."

---

### 3. Const Constructor (Performance)
Jab aapka data **kabhi nahi badalne wala (Immutable)** ho, toh `const` constructor use karte hain. Isse Flutter app fast chalti hai kyunki memory save hoti hai.

```dart
class MyWidget {
  final String title;
  const MyWidget(this.title); // Const Constructor
}
```
*   **Simple Meaning:** "Yeh object 'pathar ki lakeer' hai, banne ke baad kabhi nahi badlega."

---

### 4. Factory Constructor (Smart Constructor)
Yeh hamesha naya object create nahi karta. Yeh pehle se bana hua object ya kisi subclass ka object return kar sakta hai. Isme aap **logic** (jaise `if-else`) laga sakte hain.

**JSON Deserialization Example:**
```dart
factory User.fromJson(Map<String, dynamic> json) {
  return User(
    name: json['name'] ?? 'No Name',
    email: json['email'] ?? 'No Email',
  );
}
```
*   **Simple Meaning:** "Yeh ek smart receptionist ki tarah hai jo data check karke sahi object return karta hai."

---

### 5. Copy Constructor (`copyWith` Pattern)
Dart mein built-in copy constructor nahi hota, isliye hum `copyWith` method banate hain. Iska kaam ek purane object ka data lekar ek **naya object** banana hota hai, jisme hum kuch fields badal sakte hain.

```dart
class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  // copyWith pattern
  User copyWith({String? name, String? email}) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }
}
```
*   **Usage:**
    ```dart
    User user1 = User(name: "Rahul", email: "rahul@test.com");
    User user2 = user1.copyWith(email: "rahul.new@test.com"); // Name wahi rahega, email badal jayega
    ```
*   **Simple Meaning:** "Purana object copy karo, jo cheez badalni hai badlo, aur naya object le lo."

---

### Summary Table:

| Type | Kab Use Karein? | Pehchaan |
| :--- | :--- | :--- |
| **Default** | Normal object banane ke liye. | `User(this.name)` |
| **Named** | Alag-alag settings se object banane ke liye. | `User.guest()` |
| **Const** | UI performance ke liye (Immutable data). | `const User(...)` |
| **Factory** | API data (JSON) parsing ke liye. | `factory User.fromJson(...)` |
| **copyWith** | State change karne ke liye (Clone with changes). | `user.copyWith(...)` |
