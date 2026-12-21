.class Lcom/anchor/coach/MainActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/anchor/coach/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/anchor/coach/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$Vjmy3OEX2Kwc2KWlLYpLR2MW_O8(Lcom/anchor/coach/MainActivity$2;Landroid/webkit/PermissionRequest;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity$2;->lambda$onPermissionRequest$0(Landroid/webkit/PermissionRequest;)V

    return-void
.end method

.method constructor <init>(Lcom/anchor/coach/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method private synthetic lambda$onPermissionRequest$0(Landroid/webkit/PermissionRequest;)V
    .registers 5

    .line 65
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    .line 66
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_24

    .line 68
    :cond_12
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0, p1}, Lcom/anchor/coach/MainActivity;->-$$Nest$fputpendingCam(Lcom/anchor/coach/MainActivity;Landroid/webkit/PermissionRequest;)V

    .line 69
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0xd

    invoke-virtual {p1, v0, v1}, Lcom/anchor/coach/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :goto_24
    return-void
.end method


# virtual methods
.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .registers 4

    .line 64
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/anchor/coach/MainActivity$2$$ExternalSyntheticLambda0;-><init>(Lcom/anchor/coach/MainActivity$2;Landroid/webkit/PermissionRequest;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 74
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {p1}, Lcom/anchor/coach/MainActivity;->-$$Nest$fgetfileCb(Lcom/anchor/coach/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {p1}, Lcom/anchor/coach/MainActivity;->-$$Nest$fgetfileCb(Lcom/anchor/coach/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 75
    :cond_12
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {p1, p2}, Lcom/anchor/coach/MainActivity;->-$$Nest$fputfileCb(Lcom/anchor/coach/MainActivity;Landroid/webkit/ValueCallback;)V

    .line 77
    :try_start_17
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 78
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    const-string p2, "image/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    iget-object p2, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v0, "Choose a food photo"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0xe

    invoke-virtual {p2, p1, v0}, Lcom/anchor/coach/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_35} :catch_37

    const/4 p1, 0x1

    return p1

    .line 81
    :catch_37
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$2;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {p1, p3}, Lcom/anchor/coach/MainActivity;->-$$Nest$fputfileCb(Lcom/anchor/coach/MainActivity;Landroid/webkit/ValueCallback;)V

    const/4 p1, 0x0

    return p1
.end method
