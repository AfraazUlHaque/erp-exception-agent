# LEARN (Hinglish notes)

## Phase 1: Plan and discovery

### Kya banaya, kyun
Abhi tak koi code nahi, sirf foundation:
- **Environment check**: pehle dekha ki laptop pe ERPNext Docker mein chal sakta hai ya nahi. Answer: abhi nahi. RAM 5.9 GB hai, C: drive pe sirf 2.1 GB free, aur Docker/WSL installed nahi. `pwd.yml` 11 containers chalata hai (MariaDB, 2 Redis, 8 Frappe services). Isliye options diye, khud system change nahi kiya.
- **Prior art**: AWS, Sage Intacct, Tungsten, Medius, Peakflo, ChatFin dekhe. Sab ka pattern same hai: deterministic matching exception pakadta hai, AI explain karta hai, human approve karta hai. Humara difference: open evaluation with rules baseline, LLM ke paas write credentials hi nahi, evidence code se verify hota hai, attack aur crash tests ke results.
- **Scope + assumptions**: har assumption ko "U" (unconfirmed) mark kiya, taaki baad mein interview ya installed version se verify ho.

**Rejected alternatives:**
- Bina ERPNext ke ek fake ERP mock pe kaam shuru karna: rejected (abhi ke liye), kyunki brief bolta hai field names installed version se verify karo. Mock pe bani cheez real ERPNext pe toot sakti hai.
- Memory se ERPNext field names likhna: rejected. Docs mein sirf UI labels ("On Hold", "Is Return (Debit Note)") confirm hue, internal names nahi.

### Key "code" (abhi config)
```
# .env.example
ERP_READ_API_KEY=
ERP_READ_API_SECRET=
ERP_WRITE_API_KEY=
ERP_WRITE_API_SECRET=
```
Do alag ERP users. LLM / MCP process ko sirf READ pair milta hai. Agar model prompt injection se confuse bhi ho jaye, uske paas write karne ka credential hi nahi hai. Ye "defence by construction" hai, "defence by instruction" nahi.

```
# .gitignore
evals/answers_private/
```
Ground truth answers aise folder mein jo agent ke tools nahi padh sakte. Warna evaluation leak ho jayega.

### Interview questions
1. **Q: LLM ko write access kyun nahi diya, prompt mein "don't write" likh dete?**
   A: Prompt ek request hai, guarantee nahi. Invoice ke andar hidden instruction model ko bhatka sakti hai. Credentials alag rakhne se unsafe write structurally impossible hai; policy engine (plain code) decide karta hai kya allowed hai.
2. **Q: Rules-only baseline kyun banana, sirf agent kaafi nahi?**
   A: Bina baseline ke "agent achha hai" ka koi matlab nahi. Agar simple rules 90% solve karte hain, to LLM ka cost justify nahi hota. Hum honestly report karenge jahan rules jeetein.
3. **Q: Assumptions ko unconfirmed kyun mark kiya?**
   A: Taaki koi number ya design choice galti se "fact" na ban jaye. Interview ke baad har ek ko confirm ya reject karenge.
4. **Q: Commercial tools se kya alag hai?**
   A: Unke paas real data aur OCR hai, humare paas nahi. Humara fark hai measured evaluation, credential separation, code-verified evidence aur published failure tests.
5. **Q: Machine pe ERPNext nahi chal raha to kya karoge?**
   A: Options compare kiye: local WSL2+Docker (system change, RAM tight), Codespaces (free quota, private repo), cloud VM (paisa lagta hai). Decision owner ka hai kyunki teeno mein system change, push ya kharcha hai.

### Customer-style question
**"Ye software seedha invoice pay kyun nahi kar deta?"**
Kyunki galat payment wapas lena bahut mushkil hai, aur fraud (jaise bank details change) ka sabse bada risk payment pe hi hota hai. Ye tool sirf investigate karta hai aur draft fix taiyaar karta hai; paisa bhejne ka faisla hamesha aapka rahega.

### Exercise (bina AI ke)
Ek invoice socho: PO 100 units @ 50.00, receipt 90 units, invoice 100 units @ 50.00, tax 18%. Haath se calculate karo: debit note ka amount (tax ke saath) kitna hoga? Phir likho ki ye calculation float mein karne se kya galat ho sakta hai, aur Python `Decimal` mein kaise likhoge.
