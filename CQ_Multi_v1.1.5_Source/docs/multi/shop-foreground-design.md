# Shop item image search, same-version update

The user asks to reduce the influence of image backgrounds and allow different item sizes and width/height proportions, while preserving version 1.0.8. They also request an image showing the improvement.

Use a shop-local Java matcher after the existing trusted SHOP/BUY scene decision. Match selected foreground evidence over a bounded set of independent horizontal and vertical scales. Keep original RGB matching as trusted evidence and preserve original scene recognition, purchase type checks, click coordinate conventions, timer, counters, quiz, duel, and gesture scheduling.

Global threshold reduction was rejected because it could affect unrelated screens and increase mistaken purchases. Replacing all original core bytecode was rejected because the adapter can supply the required item-only improvement. No new AI service, network inference, or additional runtime dependency is needed.

Implementation ownership: the matcher worker owns the new pure Java matcher and unit regression; an independent evaluator owns transformed imagery, adapter/original-core behavioral checks, and comparison results; the integration owner updates the shop adapter, compile harness dependencies, documentation, same-version APK/source packaging and persistence.

Verification covers original merchant/arena fixtures, dark/light/patterned background changes, scale changes, independent width/height changes, wrong-item and empty/solid-color negatives, original coordinate/counter semantics and full app regression. Comparison images must label artificial transformations and use actual measured before/after results. They are not evidence of a device test.

Android versionName remains 1.0.8 and versionCode remains 10010; the existing release APK and source are updated in place using their original signing identity.
