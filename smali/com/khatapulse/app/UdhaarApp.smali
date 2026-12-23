.class public Lcom/khatapulse/app/UdhaarApp;
.super Landroid/app/Application;
.source "UdhaarApp.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field public static volatile suppressNextBackgroundLock:Z


# instance fields
.field private startedCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/UdhaarApp;->suppressNextBackgroundLock:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 7
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lcom/khatapulse/app/UdhaarApp;->startedCount:I

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 19
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    .line 20
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    .line 57
    instance-of p1, p1, Lcom/khatapulse/app/AppLockActivity;

    if-eqz p1, :cond_7

    .line 58
    const/4 p1, 0x0

    sput-boolean p1, Lcom/khatapulse/app/LockSecurityHelper;->isLockActive:Z

    .line 60
    :cond_7
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    .line 40
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 33
    instance-of v0, p1, Lcom/khatapulse/app/AppLockActivity;

    if-nez v0, :cond_a

    .line 34
    const/4 v0, 0x0

    sput-boolean v0, Lcom/khatapulse/app/UdhaarApp;->suppressNextBackgroundLock:Z

    .line 35
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    .line 37
    :cond_a
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    .line 53
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    .line 24
    iget v0, p0, Lcom/khatapulse/app/UdhaarApp;->startedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/khatapulse/app/UdhaarApp;->startedCount:I

    .line 25
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->applyFlagSecure(Landroid/app/Activity;)V

    .line 26
    instance-of v0, p1, Lcom/khatapulse/app/AppLockActivity;

    if-nez v0, :cond_10

    .line 27
    invoke-static {p1}, Lcom/khatapulse/app/LockSecurityHelper;->launchLockIfNeeded(Landroid/app/Activity;)Z

    .line 29
    :cond_10
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 4

    .line 44
    iget v0, p0, Lcom/khatapulse/app/UdhaarApp;->startedCount:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/khatapulse/app/UdhaarApp;->startedCount:I

    .line 45
    if-nez v0, :cond_19

    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result p1

    if-nez p1, :cond_19

    .line 46
    sget-boolean p1, Lcom/khatapulse/app/UdhaarApp;->suppressNextBackgroundLock:Z

    if-nez p1, :cond_19

    .line 47
    sput-boolean v1, Lcom/khatapulse/app/AppLockActivity;->isSessionUnlocked:Z

    .line 50
    :cond_19
    return-void
.end method

.method public onCreate()V
    .registers 1

    .line 13
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 14
    invoke-virtual {p0, p0}, Lcom/khatapulse/app/UdhaarApp;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 15
    return-void
.end method
