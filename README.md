# AUREX starter

AUREX is a Flutter starter app with a dark purple dashboard, educational grooming guides, and a local daily-habit checklist.

## Current limitations
- This is a starter/demo, not a finished AI product.
- No face recognition, attractiveness scores, photo upload, account system, ads, or payments.
- The checklist is stored only in app memory and resets when the app restarts.
- The app intentionally avoids attractiveness rankings and appearance-based judgments.

## Build an Android APK
The included GitHub Actions workflow can build an APK in the cloud:
1. Create a GitHub repository and upload the contents of this folder.
2. Open the repository's Actions tab.
3. Run **Build AUREX APK** (or push to the `main` branch).
4. Open the completed workflow run and download the `aurex-release-apk` artifact.
5. Extract the downloaded artifact ZIP to get `app-release.apk`.

You will need to sign in to GitHub. Do not share your password with anyone.
