.class public Lcom/anchor/coach/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/anchor/coach/MainActivity$Bridge;
    }
.end annotation


# static fields
.field private static final REQ_CAM:I = 0xd

.field private static final REQ_FILE:I = 0xe

.field private static final REQ_HC:I = 0xf

.field private static final REQ_NOTIF:I = 0xc

.field private static final REQ_STEPS:I = 0xb


# instance fields
.field private fileCb:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private pendingCam:Landroid/webkit/PermissionRequest;

.field private steps:Lcom/anchor/coach/StepTracker;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$EDrYbp31U-Qt8UigODu0iO6_fIE(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity;->lambda$js$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$I-2ZYSGSGYE6R1NhprBSy9h5mug(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity;->lambda$onBackPressed$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pSuJ07xyyCnI4rmvHayJvCyU83Q(Lcom/anchor/coach/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/anchor/coach/MainActivity;->lambda$onCreate$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetfileCb(Lcom/anchor/coach/MainActivity;)Landroid/webkit/ValueCallback;
    .registers 1

    iget-object p0, p0, Lcom/anchor/coach/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsteps(Lcom/anchor/coach/MainActivity;)Lcom/anchor/coach/StepTracker;
    .registers 1

    iget-object p0, p0, Lcom/anchor/coach/MainActivity;->steps:Lcom/anchor/coach/StepTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputfileCb(Lcom/anchor/coach/MainActivity;Landroid/webkit/ValueCallback;)V
    .registers 2

    iput-object p1, p0, Lcom/anchor/coach/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpendingCam(Lcom/anchor/coach/MainActivity;Landroid/webkit/PermissionRequest;)V
    .registers 2

    iput-object p1, p0, Lcom/anchor/coach/MainActivity;->pendingCam:Landroid/webkit/PermissionRequest;

    return-void
.end method

.method static bridge synthetic -$$Nest$mjs(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$001(Lcom/anchor/coach/MainActivity;)V
    .registers 1

    .line 29
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method private js(Ljava/lang/String;)V
    .registers 3

    .line 92
    new-instance v0, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$js$1(Ljava/lang/String;)V
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private synthetic lambda$onBackPressed$2(Ljava/lang/String;)V
    .registers 3

    .line 111
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    # invokes: Landroid/app/Activity;->onBackPressed()V
    invoke-static {p0}, Lcom/anchor/coach/MainActivity;->access$001(Lcom/anchor/coach/MainActivity;)V

    :cond_b
    return-void
.end method

.method private synthetic lambda$onCreate$0()V
    .registers 2

    .line 87
    const-string v0, "window.onSteps&&window.onSteps()"

    invoke-direct {p0, v0}, Lcom/anchor/coach/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 129
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0xe

    if-ne p1, v0, :cond_2a

    .line 130
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_2a

    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_22

    if-eqz p3, :cond_22

    .line 132
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/net/Uri;

    const/4 p2, 0x0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    aput-object p3, p1, p2

    goto :goto_23

    :cond_22
    move-object p1, v0

    .line 133
    :goto_23
    iget-object p2, p0, Lcom/anchor/coach/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 134
    iput-object v0, p0, Lcom/anchor/coach/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    :cond_2a
    return-void
.end method

.method public onBackPressed()V
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/anchor/coach/MainActivity;)V

    const-string v2, "window.anchorBack?window.anchorBack():false"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    .line 44
    const-string v0, "#F6F6F3"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 45
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    .line 46
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 47
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 48
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    const/16 v0, 0x64

    .line 50
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 51
    iget-object v0, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/anchor/coach/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$1;-><init>(Lcom/anchor/coach/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    const/4 v0, 0x0

    .line 61
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 62
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/anchor/coach/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/anchor/coach/MainActivity$2;-><init>(Lcom/anchor/coach/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 85
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/anchor/coach/MainActivity$Bridge;

    invoke-direct {v0, p0}, Lcom/anchor/coach/MainActivity$Bridge;-><init>(Lcom/anchor/coach/MainActivity;)V

    const-string v1, "Android"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lcom/anchor/coach/MainActivity;->setContentView(Landroid/view/View;)V

    .line 87
    new-instance p1, Lcom/anchor/coach/StepTracker;

    new-instance v0, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/anchor/coach/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/anchor/coach/MainActivity;)V

    invoke-direct {p1, p0, v0}, Lcom/anchor/coach/StepTracker;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/anchor/coach/MainActivity;->steps:Lcom/anchor/coach/StepTracker;

    .line 88
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->web:Landroid/webkit/WebView;

    const-string v0, "file:///android_asset/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 104
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 105
    iget-object v0, p0, Lcom/anchor/coach/MainActivity;->steps:Lcom/anchor/coach/StepTracker;

    invoke-virtual {v0}, Lcom/anchor/coach/StepTracker;->stop()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 4

    .line 117
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0xb

    if-ne p1, p2, :cond_12

    .line 118
    invoke-static {p0}, Lcom/anchor/coach/StepTracker;->permitted(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_12

    iget-object p2, p0, Lcom/anchor/coach/MainActivity;->steps:Lcom/anchor/coach/StepTracker;

    invoke-virtual {p2}, Lcom/anchor/coach/StepTracker;->start()V

    :cond_12
    const/16 p2, 0xd

    if-ne p1, p2, :cond_30

    .line 119
    iget-object p1, p0, Lcom/anchor/coach/MainActivity;->pendingCam:Landroid/webkit/PermissionRequest;

    if-eqz p1, :cond_30

    .line 120
    array-length p2, p3

    if-lez p2, :cond_2a

    const/4 p2, 0x0

    aget p2, p3, p2

    if-nez p2, :cond_2a

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_2d

    .line 121
    :cond_2a
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    :goto_2d
    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, Lcom/anchor/coach/MainActivity;->pendingCam:Landroid/webkit/PermissionRequest;

    .line 124
    :cond_30
    const-string p1, "window.onNativeResume&&window.onNativeResume()"

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 97
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 98
    invoke-static {p0}, Lcom/anchor/coach/StepTracker;->permitted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/anchor/coach/MainActivity;->steps:Lcom/anchor/coach/StepTracker;

    invoke-virtual {v0}, Lcom/anchor/coach/StepTracker;->start()V

    .line 99
    :cond_e
    const-string v0, "window.onNativeResume&&window.onNativeResume()"

    invoke-direct {p0, v0}, Lcom/anchor/coach/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method
