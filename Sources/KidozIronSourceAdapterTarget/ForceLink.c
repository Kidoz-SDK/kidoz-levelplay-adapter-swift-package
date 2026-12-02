// LevelPlay finds the adapter classes by name at runtime, so nothing references them at link time
// and a static link without -ObjC leaves them out. Referencing their class symbols here makes the
// linker load them. A class missing from the adapter binary fails the app's link.
extern char OBJC_CLASS_$_ISKidozCustomAdapter;
extern char OBJC_CLASS_$_ISKidozCustomBanner;
extern char OBJC_CLASS_$_ISKidozCustomInterstitial;
extern char OBJC_CLASS_$_ISKidozCustomRewardedVideo;

__attribute__((used)) static void *const kidozIronSourceAdapterClasses[] = {
    &OBJC_CLASS_$_ISKidozCustomAdapter,
    &OBJC_CLASS_$_ISKidozCustomBanner,
    &OBJC_CLASS_$_ISKidozCustomInterstitial,
    &OBJC_CLASS_$_ISKidozCustomRewardedVideo,
};
