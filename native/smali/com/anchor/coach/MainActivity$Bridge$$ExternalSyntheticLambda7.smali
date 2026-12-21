.class public final synthetic Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/anchor/coach/MainActivity$Bridge;

.field public final synthetic f$1:Landroid/content/Intent;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/anchor/coach/MainActivity$Bridge;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$0:Lcom/anchor/coach/MainActivity$Bridge;

    iput-object p2, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$1:Landroid/content/Intent;

    iput-object p3, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$0:Lcom/anchor/coach/MainActivity$Bridge;

    iget-object v1, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$1:Landroid/content/Intent;

    iget-object v2, p0, Lcom/anchor/coach/MainActivity$Bridge$$ExternalSyntheticLambda7;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/anchor/coach/MainActivity$Bridge;->$r8$lambda$6oxWRDTMQAkzpXPEGl8aoOyVaaM(Lcom/anchor/coach/MainActivity$Bridge;Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method
