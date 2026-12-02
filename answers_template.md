# Lab L2 · answers.md (TH)

ชื่อ-สกุล: ชิตากานต์ ไสวศรี
รหัสนักศึกษา: 67121509
ลิงก์ repo: https://github.com/chitakan0762548-hub/lab02_grade

## Q1 · ลำดับเงื่อนไข
ต้องเรียงจากมากไปหาน้อย (จากเกรดสูงลงมา) เพราะ `if-else` จะหยุดทันทีเมื่อเจอเงื่อนไขแรกที่เป็นจริง ถ้าเอา `if (score >= 50) return 'D';` ขึ้นก่อน `gradeFor(85)` จะคืน `'D'` เพราะ 85 >= 50 เป็นจริงตั้งแต่เงื่อนไขแรก ส่วนคะแนน 101 ต้อง `throw` เพราะอยู่นอกช่วงคะแนนที่ถูกต้อง (0–100) ถ้าคืน `'F'` จะทำให้ข้อมูลผิดพลาดและปนกับคะแนนตกจริง

## Q2 · null safety
`name` เป็น `String` เพราะนักศึกษาทุกคนต้องมีชื่อจริงเสมอ แต่ `nickname` เป็น `String?` เพราะบางคนอาจไม่มีชื่อเล่น (`null` ได้) สำหรับ `nickname ?? name` ในแอปจะได้ค่าดังนี้:
- Nok Srisuk: `'Nok Srisuk'` (เพราะไม่มี nickname เลย fallback ไปใช้ `name`)
- Somchai Jaidee (nickname: `'Chai'`): `'Chai'`
- Supitcha Wongsawat-Rattanaporn Na Ayutthaya: `'Supitcha Wongsawat-Rattanaporn Na Ayutthaya'` (ไม่มี nickname เลยใช้ `name`)

## Q3 · Layout
ถ้าลบ `Expanded` รอบ `Column` ของชื่อใน `ResultCard` จะเจอ RenderFlex overflow (แถบเหลืองดำและข้อความ `A RenderFlex overflowed by ... pixels on the right`) เพราะ `Row` ให้พื้นที่แนวนอนกับลูกแบบไม่จำกัด เมื่อมี `Text` ชื่อยืดยาวจึงดันจนล้นขอบเขตการ์ด `LayoutBuilder` ใช้ `constraints.maxWidth` (เทียบกับ `breakpoint` ที่ `600`) เพื่อเลือก `Row` หรือ `Column` ซึ่งดีกว่ากำหนดความกว้างตายตัวเพราะปรับตามพื้นที่จริงของหน้าจอ/parent widget ได้ทั้งแนวตั้ง แนวนอน หรือหลายขนาดจอ

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | วงกลมแสดง A |
| Boundary | แก้เป็น 80 แล้วกด r | A | A |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | B+ |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | F |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | จอแดง RangeError (แล้วแก้กลับเป็น 85) |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ |
| Automated | `flutter test` | “All tests passed!” | ผ่านครบทุกเทสต์ (`All tests passed!`) |

## การใช้ AI
ใช้ AI (Gemini) ช่วยเขียนโค้ดบางส่วน ตรวจเทสต์ และช่วยเรียบเรียงคำตอบ


# Lab L2 · answers.md (EN)

Name: Chitakan Sawaisri
Student ID: 67121509
Repo link: https://github.com/chitakan0762548-hub/lab02_grade

## Q1 · Order of checks
The `if` checks in `gradeFor()` must go from highest grade down to lowest because `if-else` stops at the first matching condition. If `if (score >= 50) return 'D';` were first, `gradeFor(85)` would return `'D'` since `85 >= 50` is true first. A score of `101` throws instead of returning `'F'` because it is outside the valid `0–100` range, and returning `'F'` would hide invalid input and mix it up with a real failing score.

## Q2 · null safety
`name` is a non-nullable `String` because every student must have a name, whereas `nickname` is a `String?` because a student might not have one (`null`). With `nickname ?? name` for each student in the app:
- Nok Srisuk: `'Nok Srisuk'` (falls back to `name` since `nickname` is `null`)
- Somchai Jaidee (nickname: `'Chai'`): `'Chai'`
- Supitcha Wongsawat-Rattanaporn Na Ayutthaya: `'Supitcha Wongsawat-Rattanaporn Na Ayutthaya'` (falls back to `name` since `nickname` is `null`)

## Q3 · Layout
Removing `Expanded` around the name/column in `ResultCard` causes a `RenderFlex` overflow (yellow-and-black stripes and an error message like `A RenderFlex overflowed by ... pixels on the right`) because a `Row` gives unbounded horizontal space to its children and the long name pushes past the card boundary. `LayoutBuilder` uses `constraints.maxWidth` (compared against `breakpoint = 600`) to choose between `Row` and `Column`, which is better than a fixed width because it adapts to the actual available space across portrait, landscape, and different screen sizes.

## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | Nok’s score = 85 (as given) | the circle shows A | the circle shows A |
| Boundary | change it to 80, press r | A | A |
| Boundary | change it to 79.9, press r | B+ | B+ |
| Boundary | change it to 49.9, press r | F | F |
| Failure | change it to 101, press r | red screen, RangeError (then set it back to 85) | red screen, RangeError (then set it back to 85) |
| Layout | rotate to landscape | 3 cards in one row, the long name wraps, no stripes | 3 cards in one row, the long name wraps, no stripes |
| Automated | `flutter test` | “All tests passed!” | “All tests passed!” |

## AI use
Used AI (Gemini) to help draft parts of the code, verify tests, and refine the answers.