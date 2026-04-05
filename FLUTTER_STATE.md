# Flutter State Guide

Flutter mein **"State"** ka matlab hai wo **Data** jo aapki screen par dikh raha hai aur jo user ke interaction ya data aane par **badal (change)** sakta hai.

---

### 1. Simple Definition
State ek "Screenshot" ki tarah hai. Aapki app ki screen abhi kaisi dikh rahi hai (kya text hai, kaunsa button dabaya hua hai, spinner ghoom raha hai ya nahi), wahi uski **State** hai.

Flutter ka rule hai:
> **UI = f(State)**
*(Matlab: UI ek machine hai jisme aap State daalte ho aur wo screen nikaal kar deta hai)*

---

### 2. Real-Life Examples

*   **Checkbox:** Jab aap checkbox par click karte ho, toh wo "Empty" se "Checked" ho jata hai. Wo "True/False" ka value hi uski **State** hai.
*   **Counter App:** Wo number (0, 1, 2...) jo screen par dikh raha hai, wo **State** hai.
*   **API Call:** Jab humne `isLoading = true` kiya tha, toh wo app ki **Loading State** thi. Jab data aa gaya, toh wo **Success State** ban gayi.

---

### 3. Flutter mein State kaise kaam karti hai?

Flutter do tarah ke widgets deta hai:
1.  **StatelessWidget:** Iski state kabhi nahi badalti (Jaise ek static logo ya icon).
2.  **StatefulWidget:** Iski state user interaction ya data aane par badal sakti hai.

**Magic Word: `setState()`**
Jab aapko state badalni hoti hai, aap `setState(() { ... })` call karte ho. Iska matlab hota hai: *"Hey Flutter! Maine data badal diya hai, ab screen ko dobara refresh (rebuild) karo!"*

---

### 4. State ke do main Types

#### A. Ephemeral State (Local State)
Jo sirf ek hi widget ke andar rehti hai. Iske liye hum `setState` use karte hain.
*   *Example:* Ek single page par loading spinner ya page view ka current index.

#### B. App State (Global State)
Jo poori app mein kahin bhi chahiye ho sakti hai. Iske liye hum **Provider, Bloc, ya Riverpod** jaise tools use karte hain.
*   *Example:* User ka login status, theme (Dark/Light mode), ya shopping cart ka data.

---

### Summary Table:

| Point | Detail |
| :--- | :--- |
| **Kya Hai?** | Wo data jo screen par dikhta hai aur badal sakta hai. |
| **Kyun Chahiye?** | Taaki UI dynamic ban sake (jaise data load hona). |
| **Update Kaise Karein?** | `setState(() { ... })` function ke zariye. |
| **Rebuild Kya Hai?** | Jab state badalti hai, Flutter poore widget tree ko refresh karta hai. |
