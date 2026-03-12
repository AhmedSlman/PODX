# Research: Profile Rule Alignment

## Decision: View-Section-Widget Strict Enforcement

### Rationale
الالتزام بالقواعد البرمجية (RULE[user_global]) اللي بتنص بوضوح على:
- **Sections**: "Groups related widgets... connect to cubit and pass data... MUST NOT contain design code or styling."
- **Widgets**: "Pure UI only - NO logic."

في الكود الحالي لـ `ProfileHeaderSection` و `ProfileOptionsSection` ، فيه `BoxDecoration` و `TextStyle` ودول يعتبروا "Design Code". عشان كده لازم نفصلهم في Widgets مستقلة.

### Findings
1.  **Style Leaks**: الـ `ProfileHeaderSection` بيحدد لون وبنط الخط لاسم المستخدم، وده المفروض يكون جوه الـ Widget نفسه.
2.  **Layout Leaks**: الـ `ProfileOptionsSection` بيحدد شكل الكارت (Radius, Color, Border)، وده لازم يتنقل لـ `ProfileOptionsContainerWidget`.

## Decision: Premium Theme Usage

### Rationale
استخدام `AppColors.borderLight` و `AppColors.white` و `AppText.s20Bold` لضمان إن الشكل هيفضل Premium حتى بعد إعادة هيكلة الكود.

### Alternatives Considered
1.  **Keep it as is**: مرفوض لأن اليوزر طلب الصراحة اتباع القواعد (Speckit & Rules).
2.  **Generic Widgets**: استخدام Widgets عامة من الـ `core` زي `Card` العادي، بس ده هيفقدنا الـ Premium look والتحكم الكامل في الـ Design system بتاعنا.
