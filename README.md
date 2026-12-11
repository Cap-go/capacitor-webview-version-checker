# @capgo/capacitor-webview-version-checker

Detect outdated WebView engines in your Capacitor app and prompt users to update, before old Android System WebView versions break your UI.

<a href="https://capgo.app/?ref=plugin_webview_version_checker"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-webview-version-checker" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_webview_version_checker">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_webview_version_checker) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-webview-version-checker` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-webview-version-checker to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_webview_version_checker) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_webview_version_checker)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-webview-version-checker/main/assets/github-social-preview.png" alt="@capgo/capacitor-webview-version-checker for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Check**: `check()` returns whether the WebView is up to date, outdated or unknown.
- **Monitoring**: `startMonitoring()` with `statusChanged`, `webViewLatest` and `webViewOutdated` events.
- **Update prompt**: `showUpdatePrompt()` shows a native prompt, `openUpdatePage()` opens the right update page.
- **Policies**: minimum version rules, with `latestVersion` for an explicit target.
- **Last status**: `getLastStatus()` returns the latest result.
- **Platforms**: iOS, Android and Web. Built for Android System WebView. On iOS the WebView follows the OS version and the prompt links to Apple's update help.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\*       | v9.\*.\*                | ✅          |
| v8.\*.\*       | v8.\*.\*                | On demand   |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (for example, plugin v9 for Capacitor 9).

## Migrating from v8 to v9

v9 of `@capgo/capacitor-webview-version-checker` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-webview-version-checker@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-webview-version-checker` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
bun add @capgo/capacitor-webview-version-checker
bunx cap sync
```

## Usage

Main use case: Browserslist-style compatibility checks by default.

The plugin uses this strategy out of the box, even if you do not add any plugin options:
- `minimumDeviceSharePercent` defaults to `3`
- version-share data comes from a built-in dataset generated at build time from caniuse
- no runtime version-share URL call is required for the default flow

Default setup (no plugin settings):

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  plugins: {
    WebviewVersionChecker: {},
  },
};

export default config;
```

Simple config-only setup with native prompt:

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  plugins: {
    WebviewVersionChecker: {
      autoPromptOnOutdated: true,
      autoPromptDismissible: false,
    },
  },
};

export default config;
```

Advanced mode with custom threshold and custom dataset:

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  plugins: {
    WebviewVersionChecker: {
      autoCheckOnLoad: true,
      autoPromptOnOutdated: true,
      minimumDeviceSharePercent: 3,
      versionShareByMajor: {
        '137': 58.2,
        '136': 21.3,
        '135': 4.6,
        '134': 2.1,
      },
    },
  },
};

export default config;
```

What this means:
- `minimumDeviceSharePercent: 3` means "consider a version compatible only if that major version still represents at least 3% of devices in my dataset".
- `versionShareByMajor` is your own dataset map where:
  - key = major version (for example `137`)
  - value = share percent (`0..100`)
- If you do not provide `versionShareByMajor`, the plugin uses its built-in generated dataset.

You can provide share data in two ways:
- Inline with `versionShareByMajor` (as shown above)
- Remote with `versionShareApiUrl` returning one of these shapes:
  - `{ "versionShareByMajor": { "137": 54.2, "136": 23.8 } }`
  - `{ "shareByMajor": { "137": 54.2, "136": 23.8 } }`
  - `{ "versions": [{ "major": 137, "share": 54.2 }, { "version": "136.0.0.0", "percent": 23.8 }] }`

If you set `versionShareApiUrl`, the plugin fetches that URL at runtime and uses it as override.

Evaluation order:
1. Browserslist-style threshold mode (`minimumDeviceSharePercent` + share dataset) is used first. By default this is `3%` with the built-in generated dataset.
2. Else the plugin compares against `latestVersion` / `latestVersionApiUrl`.
3. Else it falls back to `minimumMajorVersion`.

Advanced usage with JavaScript (manual check, listeners, custom prompt):

```ts
import { WebviewVersionChecker } from '@capgo/capacitor-webview-version-checker';

const listener = await WebviewVersionChecker.addListener('webViewOutdated', (status) => {
  console.log('Outdated WebView detected', status);
});

const status = await WebviewVersionChecker.check({
  latestVersionApiUrl:
    'https://versionhistory.googleapis.com/v1/chrome/platforms/android/channels/stable/versions?page_size=1',
  minimumMajorVersion: 124,
  showPromptOnOutdated: true,
  autoPromptDismissible: false,
  promptTitle: 'Update WebView',
  promptMessage: 'Your WebView is outdated. Please update to continue safely.',
  promptUpdateButtonText: 'Update now',
  promptCancelButtonText: 'Later',
});

console.log('WebView status', status);

// later
listener.remove();
```

## Why WebView Version Checker?

Capacitor already provides a built-in WebView minimum check through config:

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  android: {
    minWebViewVersion: 124,
  },
  server: {
    errorPath: 'unsupported-webview.html',
  },
};

export default config;
```

### Why we're doing this instead

- `android.minWebViewVersion` is static config; it does not give runtime plugin events like `webViewOutdated`.
- With `server.errorPath`, users are redirected to a static error page (hard block UX) instead of seeing a native modal in your normal app flow.
- Without `server.errorPath`, Capacitor only logs the issue, but does not provide a native update prompt + store deep link UX.
- This plugin gives soft enforcement: users can still open/use the app, get a native update modal, and you decide whether to require update later.
- Main use case: this plugin brings Browserslist-style compatibility logic to Android WebView (for example, "support versions still used by at least 3% of devices"), while keeping your app usable.

## Android Provider Handling

The plugin resolves the active WebView provider package and version, then routes update links to the correct package:
- Android 5-6 and 10+: Android System WebView (`com.google.android.webview`)
- Android 7-9: Google Chrome (`com.android.chrome`)

When provider detection is unavailable, fallback routing follows the same API-range rule above.

<!-- capgo-related-plugins:start -->
## Related Capgo Plugins

### Related & complementary Capgo plugins

- [`@capgo/capacitor-webview-crash`](https://github.com/Cap-go/capacitor-webview-crash) ([docs](https://capgo.app/docs/plugins/webview-crash/)) — Detects WebView render-process crashes, persists crash metadata (`getPendingCrashInfo`), and supports controlled native WebView restarts (`restartWebView`). Pair with `capacitor-webview-guardian` (background kills) and `capacitor-webview-version-checker` (outdated Android WebView engines).
- [`@capgo/capacitor-webview-guardian`](https://github.com/Cap-go/capacitor-webview-guardian) ([docs](https://capgo.app/docs/plugins/webview-guardian/)) — Detects silent OS background WebView termination on foreground resume via heartbeat probes and automatically relaunches the WebView. Handles silent OS background kills; pair with `capacitor-webview-crash` for active render crashes.

<!-- capgo-related-plugins:end -->

## API

<docgen-index>

* [`check(...)`](#check)
* [`startMonitoring(...)`](#startmonitoring)
* [`stopMonitoring()`](#stopmonitoring)
* [`getLastStatus()`](#getlaststatus)
* [`showUpdatePrompt(...)`](#showupdateprompt)
* [`openUpdatePage(...)`](#openupdatepage)
* [`addListener('statusChanged', ...)`](#addlistenerstatuschanged-)
* [`addListener('webViewLatest', ...)`](#addlistenerwebviewlatest-)
* [`addListener('webViewOutdated', ...)`](#addlistenerwebviewoutdated-)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Public API for checking WebView freshness and guiding users to updates.

### check(...)

```typescript
check(options?: CheckWebViewOptions | undefined) => Promise<WebViewVersionStatus>
```

Runs a version check and returns the latest known status.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#checkwebviewoptions">CheckWebViewOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#webviewversionstatus">WebViewVersionStatus</a>&gt;</code>

--------------------


### startMonitoring(...)

```typescript
startMonitoring(options?: StartMonitoringOptions | undefined) => Promise<MonitoringStateResult>
```

Enables background monitoring (typically on app resume).

| Param         | Type                                                                      |
| ------------- | ------------------------------------------------------------------------- |
| **`options`** | <code><a href="#startmonitoringoptions">StartMonitoringOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#monitoringstateresult">MonitoringStateResult</a>&gt;</code>

--------------------


### stopMonitoring()

```typescript
stopMonitoring() => Promise<MonitoringStateResult>
```

Disables monitoring.

**Returns:** <code>Promise&lt;<a href="#monitoringstateresult">MonitoringStateResult</a>&gt;</code>

--------------------


### getLastStatus()

```typescript
getLastStatus() => Promise<LastStatusResult>
```

Returns the last resolved status, or `null` if no check was run yet.

**Returns:** <code>Promise&lt;<a href="#laststatusresult">LastStatusResult</a>&gt;</code>

--------------------


### showUpdatePrompt(...)

```typescript
showUpdatePrompt(options?: ShowUpdatePromptOptions | undefined) => Promise<ShowUpdatePromptResult>
```

Shows a native prompt asking the user to update the WebView.

| Param         | Type                                                                        |
| ------------- | --------------------------------------------------------------------------- |
| **`options`** | <code><a href="#showupdatepromptoptions">ShowUpdatePromptOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#showupdatepromptresult">ShowUpdatePromptResult</a>&gt;</code>

--------------------


### openUpdatePage(...)

```typescript
openUpdatePage(options?: OpenUpdatePageOptions | undefined) => Promise<OpenUpdatePageResult>
```

Opens the configured update page directly.

| Param         | Type                                                                    |
| ------------- | ----------------------------------------------------------------------- |
| **`options`** | <code><a href="#openupdatepageoptions">OpenUpdatePageOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#openupdatepageresult">OpenUpdatePageResult</a>&gt;</code>

--------------------


### addListener('statusChanged', ...)

```typescript
addListener(eventName: 'statusChanged', listenerFunc: (status: WebViewVersionStatus) => void) => Promise<PluginListenerHandle>
```

Fired for every successful status evaluation.

| Param              | Type                                                                                       |
| ------------------ | ------------------------------------------------------------------------------------------ |
| **`eventName`**    | <code>'statusChanged'</code>                                                               |
| **`listenerFunc`** | <code>(status: <a href="#webviewversionstatus">WebViewVersionStatus</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('webViewLatest', ...)

```typescript
addListener(eventName: 'webViewLatest', listenerFunc: (status: WebViewVersionStatus) => void) => Promise<PluginListenerHandle>
```

Fired when the state resolves to `latest`.

| Param              | Type                                                                                       |
| ------------------ | ------------------------------------------------------------------------------------------ |
| **`eventName`**    | <code>'webViewLatest'</code>                                                               |
| **`listenerFunc`** | <code>(status: <a href="#webviewversionstatus">WebViewVersionStatus</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('webViewOutdated', ...)

```typescript
addListener(eventName: 'webViewOutdated', listenerFunc: (status: WebViewVersionStatus) => void) => Promise<PluginListenerHandle>
```

Fired when the state resolves to `outdated`.

| Param              | Type                                                                                       |
| ------------------ | ------------------------------------------------------------------------------------------ |
| **`eventName`**    | <code>'webViewOutdated'</code>                                                             |
| **`listenerFunc`** | <code>(status: <a href="#webviewversionstatus">WebViewVersionStatus</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

On web, resolves with `{ version: 'web' }`.

On a native binary built before this method existed (9.1.0), the call rejects with
code `UNIMPLEMENTED`: treat that as a plugin version older than 9.1.0.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 9.1.0

--------------------


### Interfaces


#### WebViewVersionStatus

Snapshot of the currently detected WebView status.

| Prop                             | Type                                                                | Description                                                                                                                                                                                              |
| -------------------------------- | ------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`platform`**                   | <code><a href="#webviewplatform">WebViewPlatform</a></code>         | Native platform that generated the status.                                                                                                                                                               |
| **`state`**                      | <code><a href="#webviewversionstate">WebViewVersionState</a></code> | Resolved version state.                                                                                                                                                                                  |
| **`isLatest`**                   | <code>boolean</code>                                                | Convenience boolean equivalent to `state === 'latest'`.                                                                                                                                                  |
| **`checkedAt`**                  | <code>string</code>                                                 | ISO-8601 timestamp of the check.                                                                                                                                                                         |
| **`reason`**                     | <code>string</code>                                                 | Human-readable explanation for the reported state.                                                                                                                                                       |
| **`currentVersion`**             | <code>string</code>                                                 | Current WebView (or iOS system WebKit) version string.                                                                                                                                                   |
| **`currentMajorVersion`**        | <code>number</code>                                                 | Current detected major version (if parseable).                                                                                                                                                           |
| **`latestVersion`**              | <code>string</code>                                                 | Resolved latest version used for comparison.                                                                                                                                                             |
| **`latestMajorVersion`**         | <code>number</code>                                                 | Resolved latest major version (if parseable).                                                                                                                                                            |
| **`currentVersionSharePercent`** | <code>number</code>                                                 | Device-share percentage for the installed WebView major version. Present only when a version-share dataset is available and includes the current major version.                                          |
| **`minimumDeviceSharePercent`**  | <code>number</code>                                                 | Configured threshold used by compatibility-threshold mode. Present only when `minimumDeviceSharePercent` was requested for that check.                                                                   |
| **`versionShareSource`**         | <code>string</code>                                                 | Source used for version-share data. Values: - `versionShareByMajor` (inline dataset) - `versionShareApiUrl` (remote dataset) - `generatedVersionShareByMajor` (built-in dataset generated at build time) |
| **`deviceShareError`**           | <code>string</code>                                                 | Diagnostic message for compatibility-threshold mode. Present when `minimumDeviceSharePercent` was requested but the threshold check could not be fully evaluated.                                        |
| **`providerPackage`**            | <code>string</code>                                                 | Android package name of the active WebView provider.                                                                                                                                                     |
| **`updateUrl`**                  | <code>string</code>                                                 | URL that should be opened to update when outdated.                                                                                                                                                       |
| **`source`**                     | <code>string</code>                                                 | Internal source identifier for the check implementation.                                                                                                                                                 |


#### CheckWebViewOptions

Options for running a WebView version check.

| Prop                       | Type                 | Description                                                                       | Default               |
| -------------------------- | -------------------- | --------------------------------------------------------------------------------- | --------------------- |
| **`showPromptOnOutdated`** | <code>boolean</code> | Force showing a native prompt if an outdated WebView is detected.                 | <code>false</code>    |
| **`source`**               | <code>string</code>  | Optional tag included in the status payload so you can identify the check origin. | <code>"manual"</code> |


#### MonitoringStateResult

Result payload for monitor controls.

| Prop                       | Type                 | Description                                                  |
| -------------------------- | -------------------- | ------------------------------------------------------------ |
| **`monitoring`**           | <code>boolean</code> | Whether monitoring is currently active.                      |
| **`checkOnResume`**        | <code>boolean</code> | Whether checks run on app resume while monitoring is active. |
| **`autoPromptOnOutdated`** | <code>boolean</code> | Whether outdated checks auto-trigger the native prompt.      |


#### StartMonitoringOptions

Options for starting monitor mode.

| Prop                | Type                 | Description                                                       | Default           |
| ------------------- | -------------------- | ----------------------------------------------------------------- | ----------------- |
| **`checkOnStart`**  | <code>boolean</code> | Run a check immediately when monitoring starts.                   | <code>true</code> |
| **`checkOnResume`** | <code>boolean</code> | Whether foreground checks should run while monitoring is enabled. | <code>true</code> |


#### LastStatusResult

Last known check snapshot.

| Prop         | Type                                                                          | Description                           |
| ------------ | ----------------------------------------------------------------------------- | ------------------------------------- |
| **`status`** | <code><a href="#webviewversionstatus">WebViewVersionStatus</a> \| null</code> | Null until the first check completes. |


#### ShowUpdatePromptResult

Result payload for `showUpdatePrompt()`.

| Prop                   | Type                 | Description                                                |
| ---------------------- | -------------------- | ---------------------------------------------------------- |
| **`shown`**            | <code>boolean</code> | Whether a native prompt was actually shown.                |
| **`openedUpdatePage`** | <code>boolean</code> | Whether the update page was opened from the prompt action. |


#### ShowUpdatePromptOptions

Options for showing the native update prompt.

| Prop                   | Type                | Description                                            |
| ---------------------- | ------------------- | ------------------------------------------------------ |
| **`title`**            | <code>string</code> | Prompt title.                                          |
| **`message`**          | <code>string</code> | Prompt message.                                        |
| **`updateButtonText`** | <code>string</code> | Update CTA label.                                      |
| **`cancelButtonText`** | <code>string</code> | Cancel CTA label.                                      |
| **`updateUrl`**        | <code>string</code> | Optional URL to open if the update action is selected. |


#### OpenUpdatePageResult

Result payload for `openUpdatePage()`.

| Prop         | Type                 | Description                               |
| ------------ | -------------------- | ----------------------------------------- |
| **`opened`** | <code>boolean</code> | Whether opening the update URL succeeded. |
| **`url`**    | <code>string</code>  | URL that was attempted.                   |


#### OpenUpdatePageOptions

Options for opening the update page directly.

| Prop            | Type                | Description            |
| --------------- | ------------------- | ---------------------- |
| **`updateUrl`** | <code>string</code> | Optional URL override. |


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


### Type Aliases


#### WebViewPlatform

<code>'android' | 'ios' | 'web'</code>


#### WebViewVersionState

<code>'latest' | 'outdated' | 'unknown'</code>

</docgen-api>
