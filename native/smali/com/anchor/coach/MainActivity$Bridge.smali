.class Lcom/anchor/coach/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/anchor/coach/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/anchor/coach/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$6oxWRDTMQAkzpXPEGl8aoOyVaaM(Lcom/anchor/coach/MainActivity$Bridge;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$share$6(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8ndLNBR2Xm19EFLMgBF3xqBToig(Lcom/anchor/coach/MainActivity$Bridge;)V
    .registers 1

    invoke-direct {p0}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$requestNotifPermission$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$GSVW9p4SJpPlhxHwxdCd1Ip3FAA(Lcom/anchor/coach/MainActivity$Bridge;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$hcRead$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$H5gMOzseXVqPHDzDFJa9unqn4so(Lcom/anchor/coach/MainActivity$Bridge;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$toast$7(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mi-T7_Vg5UYHVRRhHfGUAN-igVo(Lcom/anchor/coach/MainActivity$Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$http$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Zx3UPjc_BaBMV8ug6HRCdK8ibig(Lcom/anchor/coach/MainActivity$Bridge;)V
    .registers 1

    invoke-direct {p0}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$hcRequest$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$kDST27uQLBUNaeYM0qRv0mTB7Ao(Lcom/anchor/coach/MainActivity$Bridge;)V
    .registers 1

    invoke-direct {p0}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$requestStepPermission$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$rbXOK3ggT4yGgUne89nh7vXBGBQ(Lcom/anchor/coach/MainActivity$Bridge;)V
    .registers 1

    invoke-direct {p0}, Lcom/anchor/coach/MainActivity$Bridge;->lambda$requestStepPermission$4()V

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

    .line 138
    iput-object p1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$hcRead$2(Ljava/lang/String;)V
    .registers 5

    .line 187
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.onHealth&&window.onHealth("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/anchor/coach/MainActivity;->-$$Nest$mjs(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$hcRequest$1()V
    .registers 4

    .line 182
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    sget-object v1, Lcom/anchor/coach/HealthSync;->PERMS:[Ljava/lang/String;

    const/16 v2, 0xf

    invoke-virtual {v0, v1, v2}, Lcom/anchor/coach/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$http$0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    const/4 v0, 0x0

    .line 144
    const-string v1, ""

    move v2, v0

    move v3, v2

    :goto_5
    const/4 v4, 0x2

    if-ge v2, v4, :cond_e2

    if-nez v3, :cond_e2

    if-lez v2, :cond_11

    const-wide/16 v3, 0x5dc

    .line 145
    :try_start_e
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_11

    :catch_11
    :cond_11
    const/4 v1, 0x0

    .line 148
    :try_start_12
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_1d} :catch_a3
    .catchall {:try_start_12 .. :try_end_1d} :catchall_a1

    .line 149
    :try_start_1d
    invoke-virtual {v3, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x4e20

    .line 150
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v1, 0x1d4c0

    .line 151
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 152
    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 153
    const-string v1, "Accept"

    const-string v4, "application/json"

    invoke-virtual {v3, v1, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_35} :catch_9f
    .catchall {:try_start_1d .. :try_end_35} :catchall_da

    .line 154
    const-string v1, "UTF-8"

    if-eqz p3, :cond_6b

    :try_start_39
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6b

    .line 155
    invoke-virtual {p3, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    const/4 v5, 0x1

    .line 156
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 157
    array-length v5, v4

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 158
    const-string v5, "Content-Type"

    const-string v6, "application/json; charset=utf-8"

    invoke-virtual {v3, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_56} :catch_9f
    .catchall {:try_start_39 .. :try_end_56} :catchall_da

    :try_start_56
    invoke-virtual {v5, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5f

    if-eqz v5, :cond_6b

    :try_start_5b
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_9f
    .catchall {:try_start_5b .. :try_end_5e} :catchall_da

    goto :goto_6b

    :catchall_5f
    move-exception v1

    if-eqz v5, :cond_6a

    :try_start_62
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_65
    .catchall {:try_start_62 .. :try_end_65} :catchall_66

    goto :goto_6a

    :catchall_66
    move-exception v4

    :try_start_67
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6a
    :goto_6a
    throw v1

    .line 161
    :cond_6b
    :goto_6b
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x190

    if-lt v4, v5, :cond_78

    .line 162
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    goto :goto_7c

    :cond_78
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 163
    :goto_7c
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    if-eqz v5, :cond_94

    const/16 v7, 0x2000

    .line 164
    new-array v7, v7, [B

    :goto_87
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_91

    invoke-virtual {v6, v7, v0, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_87

    :cond_91
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 165
    :cond_94
    invoke-virtual {v6, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_98} :catch_9f
    .catchall {:try_start_67 .. :try_end_98} :catchall_da

    if-eqz v3, :cond_9d

    .line 170
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9d
    move v3, v4

    goto :goto_d6

    :catch_9f
    move-exception v1

    goto :goto_a7

    :catchall_a1
    move-exception p1

    goto :goto_dc

    :catch_a3
    move-exception v3

    move-object v9, v3

    move-object v3, v1

    move-object v1, v9

    .line 168
    :goto_a7
    :try_start_a7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ERR:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_d0
    .catchall {:try_start_a7 .. :try_end_d0} :catchall_da

    if-eqz v3, :cond_d5

    .line 170
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_d5
    move v3, v0

    :goto_d6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5

    :catchall_da
    move-exception p1

    move-object v1, v3

    :goto_dc
    if-eqz v1, :cond_e1

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 171
    :cond_e1
    throw p1

    .line 173
    :cond_e2
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "window.onHttp&&window.onHttp("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ","

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/anchor/coach/MainActivity;->-$$Nest$mjs(Lcom/anchor/coach/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$requestNotifPermission$5()V
    .registers 5

    .line 212
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Lcom/anchor/coach/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$requestStepPermission$3()V
    .registers 5

    .line 205
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.ACTIVITY_RECOGNITION"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2}, Lcom/anchor/coach/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$requestStepPermission$4()V
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0}, Lcom/anchor/coach/MainActivity;->-$$Nest$fgetsteps(Lcom/anchor/coach/MainActivity;)Lcom/anchor/coach/StepTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/anchor/coach/StepTracker;->start()V

    return-void
.end method

.method private synthetic lambda$share$6(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    .line 228
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {p1, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$toast$7(Ljava/lang/String;)V
    .registers 4

    .line 236
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public getStepLog()Ljava/lang/String;
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v1, "steps"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/anchor/coach/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "log"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    const-string v0, ""

    return-object v0
.end method

.method public getSteps()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 201
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0}, Lcom/anchor/coach/StepTracker;->json(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hcOpen()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 191
    invoke-static {}, Lcom/anchor/coach/HealthSync;->supported()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 193
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.health.connect.action.MANAGE_HEALTH_PERMISSIONS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 194
    const-string v1, "android.intent.extra.PACKAGE_NAME"

    iget-object v2, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-virtual {v2}, Lcom/anchor/coach/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 195
    iget-object v1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-virtual {v1, v0}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1e} :catch_1f

    goto :goto_2b

    .line 197
    :catch_1f
    :try_start_1f
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.health.connect.action.HEALTH_HOME_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_2b} :catch_2b

    :catch_2b
    :goto_2b
    return-void
.end method

.method public hcRead(I)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const/16 v1, 0x3c

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Lcom/anchor/coach/MainActivity$Bridge;)V

    invoke-static {v0, p1, v1}, Lcom/anchor/coach/HealthSync;->read(Landroid/content/Context;ILjava/util/function/Consumer;)V

    return-void
.end method

.method public hcRequest()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0}, Lcom/anchor/coach/HealthSync;->hcm(Landroid/content/Context;)Landroid/health/connect/HealthConnectManager;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 182
    :cond_9
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda4;-><init>(Lcom/anchor/coach/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hcStatus()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 178
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0}, Lcom/anchor/coach/HealthSync;->status(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 141
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda5;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p3

    move-object v4, p2

    move-object v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda5;-><init>(Lcom/anchor/coach/MainActivity$Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 174
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public notifAllowed()Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 217
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 218
    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public openUrl(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 232
    :try_start_0
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_10

    :catch_10
    return-void
.end method

.method public requestNotifPermission()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 210
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1a

    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 211
    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1a

    .line 212
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda6;-><init>(Lcom/anchor/coach/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1a
    return-void
.end method

.method public requestStepPermission()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 204
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_19

    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0}, Lcom/anchor/coach/StepTracker;->permitted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 205
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda1;-><init>(Lcom/anchor/coach/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_23

    .line 206
    :cond_19
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda2;-><init>(Lcom/anchor/coach/MainActivity$Bridge;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_23
    return-void
.end method

.method public setAlarm(IILjava/lang/String;I)Z
    .registers 12
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SET_ALARM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.extra.alarm.HOUR"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "android.intent.extra.alarm.MINUTES"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "android.intent.extra.alarm.MESSAGE"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.alarm.VIBRATE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz p4, :cond_3d

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x1

    :goto_24
    const/16 v5, 0x8

    if-ge v4, v5, :cond_38

    shr-int v5, p4, v4

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_35

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_38
    const-string v1, "android.intent.extra.alarm.DAYS"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    :cond_3d
    iget-object v1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-virtual {v1, v0}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_42} :catch_44

    const/4 v1, 0x1

    return v1

    :catch_44
    const/4 v1, 0x0

    return v1
.end method

.method public setReminders(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 221
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-static {v0, p1}, Lcom/anchor/coach/Reminders;->save(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public share(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 224
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 225
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 226
    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 227
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 228
    iget-object p1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0, p2}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;-><init>(Lcom/anchor/coach/MainActivity$Bridge;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showAlarms()Z
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SHOW_ALARMS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    invoke-virtual {v1, v0}, Lcom/anchor/coach/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_e

    const/4 v1, 0x1

    return v1

    :catch_e
    const/4 v1, 0x0

    return v1
.end method

.method public toast(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 236
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    new-instance v1, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda3;-><init>(Lcom/anchor/coach/MainActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public vibrate(I)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 240
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge;->this$0:Lcom/anchor/coach/MainActivity;

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Lcom/anchor/coach/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    if-eqz v0, :cond_15

    int-to-long v1, p1

    const/4 p1, -0x1

    .line 241
    invoke-static {v1, v2, p1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    :cond_15
    return-void
.end method
