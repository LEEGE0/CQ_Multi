#!/usr/bin/env python3
"""Apply the audited minimal Smali hooks to a freshly decoded v0.1.9 APK.

Not needed for ordinary rebuilds: app/ already contains the applied hooks.
"""
from pathlib import Path
import re
import shutil
import sys


def one(text, old, new):
    if text.count(old) != 1:
        raise RuntimeError('Expected exactly one hook site: ' + old[:100])
    return text.replace(old, new, 1)


def method(text, signature, transform):
    pattern = r'(?ms)^\.method ' + re.escape(signature) + r'\n.*?^\.end method$'
    matches = list(re.finditer(pattern, text))
    if len(matches) != 1:
        raise RuntimeError('Method not unique: ' + signature)
    m = matches[0]
    return text[:m.start()] + transform(m.group()) + text[m.end():]


def apply(root):
    smali = root / 'smali/com/cq/popo'
    path = smali / 'PopoService.smali'
    s = path.read_text()
    s = one(s, '# instance fields\n', '# instance fields\n.field private final quizBridge:Lcom/cq/popo/PopoQuizBridge;\n\n')
    s = method(s, 'public constructor <init>()V', lambda m: one(m,
        '    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V',
        '    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V\n\n'
        '    new-instance v0, Lcom/cq/popo/PopoQuizBridge;\n'
        '    invoke-direct {v0, p0}, Lcom/cq/popo/PopoQuizBridge;-><init>(Lcom/cq/popo/PopoService;)V\n'
        '    iput-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;'))
    for signature, action in (('public stopRun()V', 'reset'),
                              ('public onDestroy()V', 'reset'),
                              ('private unavailable(Ljava/lang/String;I)V', 'suspend')):
        s = method(s, signature, lambda m, a=action: re.sub(r'(\.locals \d+\n)', r'\1\n'
            '    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;\n'
            '    invoke-virtual {v0}, Lcom/cq/popo/PopoQuizBridge;->' + a + '()V\n', m, count=1))
    s = method(s, 'private startRun()V', lambda m: one(m,
        '    invoke-virtual {v1, v0}, Lcom/cq/popo/core/SessionGate;->start(Ljava/lang/String;)I',
        '    invoke-virtual {v1, v0}, Lcom/cq/popo/core/SessionGate;->start(Ljava/lang/String;)I\n\n'
        '    iget-object v1, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;\n'
        '    invoke-virtual {v1}, Lcom/cq/popo/PopoQuizBridge;->reset()V'))
    s += '''
.method public quizHandle(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    .locals 1
    iget-object v0, p0, Lcom/cq/popo/PopoService;->quizBridge:Lcom/cq/popo/PopoQuizBridge;
    invoke-virtual {v0, p1, p2, p3}, Lcom/cq/popo/PopoQuizBridge;->onFrame(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    move-result v0
    return v0
.end method

.method public quizCurrentBounds()Landroid/graphics/Rect;
    .locals 3
    new-instance v0, Landroid/util/DisplayMetrics;
    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V
    iget-object v1, p0, Lcom/cq/popo/PopoService;->wm:Landroid/view/WindowManager;
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    invoke-direct {p0, v1, v2}, Lcom/cq/popo/PopoService;->gameBounds(II)Landroid/graphics/Rect;
    move-result-object v0
    return-object v0
.end method
'''
    path.write_text(s)

    path = smali / 'core/Observation.smali'
    s = path.read_text()
    path.write_text(one(s, '# instance fields\n',
        '# instance fields\n.field public quiz:Lcom/cq/popo/QuizSnapshot;\n\n'))

    path = smali / 'PopoService$2.smali'
    s = path.read_text()
    s = method(s, 'synthetic lambda$0$com-cq-popo-PopoService$2(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)V',
        lambda m: one(m, '    .line 138\n    :cond_2\n', '''    .line 138
    :cond_2
    iget-object v0, p0, Lcom/cq/popo/PopoService$2;->this$0:Lcom/cq/popo/PopoService;
    invoke-virtual {v0, p1, p2, p3}, Lcom/cq/popo/PopoService;->quizHandle(ILcom/cq/popo/core/Observation;Landroid/graphics/Rect;)Z
    move-result v0
    if-eqz v0, :popo_normal_frame
    return-void
    :popo_normal_frame
'''))
    s = method(s, 'public onSuccess(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V',
        lambda m: one(one(m,
            '    .line 134\n    :cond_0\n', '''    .line 134
    :cond_0
    move-object v9, v5
    move-object v10, v0
    iget-object v11, v1, Lcom/cq/popo/PopoService$2;->val$controls:Landroid/graphics/Rect;
    invoke-virtual/range {p1 .. p1}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getTimestamp()J
    move-result-wide v12
    invoke-static/range {v9 .. v13}, Lcom/cq/popo/QuizSnapshot;->capture(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;J)Lcom/cq/popo/QuizSnapshot;
    move-result-object v9
    iget-object v10, v9, Lcom/cq/popo/QuizSnapshot;->observation:Lkr/cq/common/quiz/QuizVision$Observation;
    iget-boolean v10, v10, Lkr/cq/common/quiz/QuizVision$Observation;->present:Z
    if-eqz v10, :popo_recognize_frame
    new-instance v2, Lcom/cq/popo/core/Observation;
    sget-object v10, Lcom/cq/popo/core/Observation$Screen;->UNKNOWN:Lcom/cq/popo/core/Observation$Screen;
    invoke-direct {v2, v10}, Lcom/cq/popo/core/Observation;-><init>(Lcom/cq/popo/core/Observation$Screen;)V
    goto :popo_attach_quiz
    :popo_recognize_frame
'''), '    .line 135\n    new-instance v7, Landroid/graphics/Rect;',
            '    :popo_attach_quiz\n'
            '    iput-object v9, v2, Lcom/cq/popo/core/Observation;->quiz:Lcom/cq/popo/QuizSnapshot;\n\n'
            '    .line 135\n    new-instance v7, Landroid/graphics/Rect;'))
    path.write_text(s)

    path = smali / 'MainActivity.smali'
    s = path.read_text().replace('v0.1.9  ', 'v2.0  ')
    # Match only the existing title string; layout and sizes remain unchanged.
    s = s.replace('"CQ \\ud3ec\\ud3ec\\uc791"', '"\\ud06c\\ud018 \\ud3ec\\ud3ec\\uc791"')
    path.write_text(s)
    for path in (root/'AndroidManifest.xml', root/'res/values/strings.xml'):
        path.write_text(path.read_text().replace('CQ 포포작', '크퀘 포포작'))
    path = root / 'apktool.yml'
    s = path.read_text().replace('versionCode: 10\n', 'versionCode: 200\n')
    s = s.replace('versionName: 0.1.9\n', "versionName: '2.0'\n")
    s = s.replace('apkFileName: CQ_Popo_v0.1.9.apk', 'apkFileName: CQ_Popo_v2.0.apk')
    path.write_text(s)


if __name__ == '__main__':
    root = Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).parent/'app')
    apply(root)
    print('Minimal Popo quiz hooks applied:', root)
