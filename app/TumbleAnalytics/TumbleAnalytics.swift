import Foundation
import PostHog
import TumbleKit

public enum AnalyticsRuntime: Sendable {
    case mainApp
    case captureExtension
}

public enum AnalyticsScreen: String, Sendable, CaseIterable {
    case home
    case studio
    case finish
    case onboardingWelcome = "onboarding_welcome"
    case onboardingCapture = "onboarding_capture"
    case onboardingDevelop = "onboarding_develop"
    case onboardingPayoff = "onboarding_payoff"
    case onboardingPremium = "onboarding_premium"
    case drawer
    case camera
    case develop
    case printDetail = "print_detail"
    case postcardStudio = "postcard_studio"
    case collection
    case archive
    case rollPaywall = "roll_paywall"
    case filmPackPaywall = "film_pack_paywall"
}

public enum AnalyticsEvent: Sendable {
    case homeViewed
    case homeEntrySelected(entryPoint: String, filmStockID: String?, intendedFormat: String?)
    case sourceSelected(source: String)
    case sourcePreparationFinished(source: String, outcome: String, reason: String?)
    case studioOpened(source: String, initialFilmStockID: String)
    case filmPreviewed(filmStockID: String, packID: String, premium: Bool)
    case originalComparisonUsed
    case finishOpened(filmStockID: String, premium: Bool)
    case finishFormatSelected(format: String)
    case postcardConfigured(frameStyle: String, hasNote: Bool)
    case premiumExportGated(filmStockID: String, action: String)
    case exportStarted(format: String, action: String, premium: Bool)
    case exportCompleted(format: String, action: String, frameStyle: String)
    case exportFailed(reason: String, format: String, action: String)
    case onboardingStarted
    case onboardingStepCompleted(step: String)
    case onboardingCompleted(path: String, tier: String)
    case photoCaptured(source: String, remainingAfter: Int?)
    case photoDeveloped(source: String, method: String, filmStockID: String)
    case photoRemoved(state: String)
    case filmStockSelected(filmStockID: String, packID: String)
    case postcardFrameSelected(frameStyle: String, scope: String)
    case photoSaved(format: String, frameStyle: String, photoCount: Int)
    case photoSaveFailed(reason: String, format: String, photoCount: Int)
    case paywallViewed(type: String, source: String, packID: String?, remainingShots: Int?)
    case purchaseStarted(productID: String, productType: String, source: String)
    case purchaseFinished(productID: String, productType: String, source: String, outcome: String)
    case restoreFinished(source: String, outcome: String, entitlement: String)
    case permissionResponded(permission: String, outcome: String, context: String)

    public var name: String {
        switch self {
        case .homeViewed: "home_viewed"
        case .homeEntrySelected: "home_entry_selected"
        case .sourceSelected: "source_selected"
        case .sourcePreparationFinished: "source_preparation_finished"
        case .studioOpened: "studio_opened"
        case .filmPreviewed: "film_previewed"
        case .originalComparisonUsed: "original_comparison_used"
        case .finishOpened: "finish_opened"
        case .finishFormatSelected: "finish_format_selected"
        case .postcardConfigured: "postcard_configured"
        case .premiumExportGated: "premium_export_gated"
        case .exportStarted: "export_started"
        case .exportCompleted: "export_completed"
        case .exportFailed: "export_failed"
        case .onboardingStarted: "onboarding_started"
        case .onboardingStepCompleted: "onboarding_step_completed"
        case .onboardingCompleted: "onboarding_completed"
        case .photoCaptured: "photo_captured"
        case .photoDeveloped: "photo_developed"
        case .photoRemoved: "photo_removed"
        case .filmStockSelected: "film_stock_selected"
        case .postcardFrameSelected: "postcard_frame_selected"
        case .photoSaved: "photo_saved"
        case .photoSaveFailed: "photo_save_failed"
        case .paywallViewed: "paywall_viewed"
        case .purchaseStarted: "purchase_started"
        case .purchaseFinished: "purchase_finished"
        case .restoreFinished: "restore_finished"
        case .permissionResponded: "permission_responded"
        }
    }

    public var properties: [String: Any] {
        switch self {
        case .homeViewed:
            [:]
        case .homeEntrySelected(let entryPoint, let filmStockID, let intendedFormat):
            compact([
                "entry_point": entryPoint,
                "film_stock_id": filmStockID,
                "intended_format": intendedFormat,
            ])
        case .sourceSelected(let source):
            ["source": source]
        case .sourcePreparationFinished(let source, let outcome, let reason):
            compact(["source": source, "outcome": outcome, "reason": reason])
        case .studioOpened(let source, let initialFilmStockID):
            ["source": source, "initial_film_stock_id": initialFilmStockID]
        case .filmPreviewed(let filmStockID, let packID, let premium):
            ["film_stock_id": filmStockID, "pack_id": packID, "premium": premium]
        case .originalComparisonUsed:
            [:]
        case .finishOpened(let filmStockID, let premium):
            ["film_stock_id": filmStockID, "premium": premium]
        case .finishFormatSelected(let format):
            ["format": format]
        case .postcardConfigured(let frameStyle, let hasNote):
            ["frame_style": frameStyle, "has_note": hasNote]
        case .premiumExportGated(let filmStockID, let action):
            ["film_stock_id": filmStockID, "action": action]
        case .exportStarted(let format, let action, let premium):
            ["format": format, "action": action, "premium": premium]
        case .exportCompleted(let format, let action, let frameStyle):
            ["format": format, "action": action, "frame_style": frameStyle]
        case .exportFailed(let reason, let format, let action):
            ["reason": reason, "format": format, "action": action]
        case .onboardingStarted:
            [:]
        case .onboardingStepCompleted(let step):
            ["step": step]
        case .onboardingCompleted(let path, let tier):
            ["path": path, "tier": tier]
        case .photoCaptured(let source, let remainingAfter):
            compact(["source": source, "remaining_after": remainingAfter])
        case .photoDeveloped(let source, let method, let filmStockID):
            ["source": source, "method": method, "film_stock_id": filmStockID]
        case .photoRemoved(let state):
            ["state": state]
        case .filmStockSelected(let filmStockID, let packID):
            ["film_stock_id": filmStockID, "pack_id": packID]
        case .postcardFrameSelected(let frameStyle, let scope):
            ["frame_style": frameStyle, "scope": scope]
        case .photoSaved(let format, let frameStyle, let photoCount):
            ["format": format, "frame_style": frameStyle, "photo_count": photoCount]
        case .photoSaveFailed(let reason, let format, let photoCount):
            ["reason": reason, "format": format, "photo_count": photoCount]
        case .paywallViewed(let type, let source, let packID, let remainingShots):
            compact(["type": type, "source": source, "pack_id": packID, "remaining_shots": remainingShots])
        case .purchaseStarted(let productID, let productType, let source):
            ["product_id": productID, "product_type": productType, "source": source]
        case .purchaseFinished(let productID, let productType, let source, let outcome):
            ["product_id": productID, "product_type": productType, "source": source, "outcome": outcome]
        case .restoreFinished(let source, let outcome, let entitlement):
            ["source": source, "outcome": outcome, "entitlement": entitlement]
        case .permissionResponded(let permission, let outcome, let context):
            ["permission": permission, "outcome": outcome, "context": context]
        }
    }

    private func compact(_ values: [String: Any?]) -> [String: Any] {
        values.reduce(into: [:]) { result, pair in
            if let value = pair.value { result[pair.key] = value }
        }
    }
}

@MainActor
public final class TumbleAnalytics {
    public static let shared = TumbleAnalytics()

    public static let schemaVersion = 3
    /// The user's explicit analytics choice. Absent until they answer the
    /// prompt or flip the Settings switch.
    public static let consentKey = "tumble.analytics.enabled"
    /// Explicit opt-in for masked session replay, which is never on by default.
    public static let replayConsentKey = "tumble.analytics.replay.enabled"
    /// Last known App Store storefront country (ISO alpha-3, e.g. "USA").
    public static let storefrontKey = "tumble.analytics.storefront"

    /// Countries where analytics waits for consent: the EU, the rest of the
    /// EEA, the UK, and Switzerland. Alpha-2 (device region) and alpha-3
    /// (App Store storefront) codes. Everywhere else anonymous product events
    /// and crash reports are on by default and can be turned off in Settings.
    public static let consentRequiredRegions: Set<String> = [
        "AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT",
        "LV", "LT", "LU", "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE",
        "IS", "LI", "NO", "GB", "CH",
        "AUT", "BEL", "BGR", "HRV", "CYP", "CZE", "DNK", "EST", "FIN", "FRA", "DEU", "GRC", "HUN", "IRL", "ITA",
        "LVA", "LTU", "LUX", "MLT", "NLD", "POL", "PRT", "ROU", "SVK", "SVN", "ESP", "SWE",
        "ISL", "LIE", "NOR", "GBR", "CHE",
    ]
    public static let forbiddenPropertyFragments = [
        "caption", "filename", "file_name", "photo_id", "image_data", "raw_image", "developed_image",
        "free_text", "note_content", "crop_coordinate", "pixel"
    ]

    private var configured = false
    private var entitlement = Entitlement.free.rawValue
    private var currentScreen: AnalyticsScreen?
    private var buildChannel = "unknown"
    private var requestedRuntime: AnalyticsRuntime = .mainApp
    private weak var requestedBundle: Bundle?

    private init() {}

    /// The user's explicit choice, or nil if they have never made one.
    public var explicitChoice: Bool? {
        let defaults = AppGroup.defaults
        guard defaults.object(forKey: Self.consentKey) != nil else { return nil }
        return defaults.bool(forKey: Self.consentKey)
    }

    /// Whether this user's country requires consent before any analytics.
    /// Until the App Store country has been checked once, nothing starts by
    /// default (fail closed). If StoreKit cannot tell, the device region decides.
    public var requiresConsent: Bool {
        guard let storefront = AppGroup.defaults.string(forKey: Self.storefrontKey) else { return true }
        return Self.requiresConsent(
            storefront: storefront == Self.unknownStorefront ? nil : storefront,
            deviceRegion: Locale.current.region?.identifier
        )
    }

    static let unknownStorefront = "?"

    /// Unknown region counts as consent-required, so the default fails closed.
    public static func requiresConsent(storefront: String?, deviceRegion: String?) -> Bool {
        guard let region = storefront ?? deviceRegion, !region.isEmpty else { return true }
        return consentRequiredRegions.contains(region.uppercased())
    }

    /// Anonymous product events and crash reports: the explicit choice when
    /// there is one, otherwise on by default outside consent-required regions.
    public var isEnabled: Bool {
        explicitChoice ?? !requiresConsent
    }

    /// The onboarding prompt is only needed where consent is required and
    /// the user has not chosen yet.
    public var needsConsentPrompt: Bool {
        explicitChoice == nil && requiresConsent
    }

    /// Masked session replay needs an explicit opt-in. The pre-3.1.2 prompt
    /// named replay, so an explicit "Allow" from it still covers replay.
    public var isReplayEnabled: Bool {
        guard isEnabled else { return false }
        let defaults = AppGroup.defaults
        if defaults.object(forKey: Self.replayConsentKey) != nil {
            return defaults.bool(forKey: Self.replayConsentKey)
        }
        return explicitChoice == true
    }

    /// "explicit" when the user chose, "default" when on by default.
    public var consentBasis: String {
        explicitChoice == nil ? "default" : "explicit"
    }

    /// Record the App Store storefront country once StoreKit reports it, and
    /// start analytics if that makes it on by default.
    public func setStorefrontCountry(_ code: String?) {
        let value = (code?.isEmpty == false) ? code!.uppercased() : Self.unknownStorefront
        // Keep a known country over a later failed lookup (e.g. offline).
        if value == Self.unknownStorefront,
           let stored = AppGroup.defaults.string(forKey: Self.storefrontKey),
           stored != Self.unknownStorefront { return }
        AppGroup.defaults.set(value, forKey: Self.storefrontKey)
        if !configured, isEnabled {
            configure(requestedRuntime, bundle: requestedBundle ?? .main)
        } else if configured, !isEnabled {
            PostHogSDK.shared.optOut()
        }
    }

    public func configure(_ runtime: AnalyticsRuntime, bundle: Bundle = .main) {
        requestedRuntime = runtime
        requestedBundle = bundle
        guard !configured else { return }
        guard isEnabled else { return }

        let environment = ProcessInfo.processInfo.environment
        guard let token = configuredValue("POSTHOG_PROJECT_TOKEN", environment: environment, bundle: bundle),
              let host = configuredValue("POSTHOG_HOST", environment: environment, bundle: bundle)
        else {
#if DEBUG
            print("TumbleAnalytics: POSTHOG_PROJECT_TOKEN/POSTHOG_HOST are not configured; analytics is disabled.")
#endif
            return
        }

        buildChannel = Self.resolveBuildChannel(bundle: bundle, environment: environment)
        let config = PostHogConfig(projectToken: token, host: host)
        config.appGroupIdentifier = AppGroup.identifier
        config.optOut = !isEnabled
        config.personProfiles = .identifiedOnly
        config.captureScreenViews = false
        config.captureApplicationLifecycleEvents = runtime == .mainApp
        config.sendFeatureFlagEvent = false
        config.preloadFeatureFlags = false
        config.surveys = false
        config.capturePushNotificationSubscriptions = false
        config.capturePushNotificationOpened = false
        config.captureElementInteractions = false
        config.rageClickConfig.enabled = false
        config.errorTrackingConfig.autoCapture = runtime == .mainApp

        if runtime == .mainApp && isReplayEnabled {
            config.sessionReplay = true
            config.sessionReplayConfig.maskAllTextInputs = true
            config.sessionReplayConfig.maskAllImages = true
            config.sessionReplayConfig.maskAllSandboxedViews = true
            config.sessionReplayConfig.captureLogs = false
            config.sessionReplayConfig.captureNetworkTelemetry = false
            config.sessionReplayConfig.screenshotMode = true
            config.sessionReplayConfig.screenshotModeBackgroundCapture = false
            config.sessionReplayConfig.throttleDelay = 1
            config.sessionReplayConfig.sampleRate = NSNumber(value: 0.10)
        } else {
            config.sessionReplay = false
            if runtime != .mainApp { config.enableSwizzling = false }
        }

        let configuredBuildChannel = buildChannel
        let configuredConsentBasis = consentBasis
        config.setBeforeSend { event in
            event.properties["schema_version"] = Self.schemaVersion
            event.properties["build_channel"] = configuredBuildChannel
            event.properties["consent_basis"] = configuredConsentBasis
            if !event.event.hasPrefix("$") {
                for key in event.properties.keys where Self.isForbiddenProperty(key) {
                    event.properties.removeValue(forKey: key)
                }
            }
            return event
        }

        PostHogSDK.shared.setup(config)
        configured = true
    }

    public func updateEntitlement(_ entitlement: Entitlement) {
        self.entitlement = entitlement.rawValue
    }

    public func capture(_ event: AnalyticsEvent) {
        guard configured, isEnabled else { return }
        var properties = event.properties
        properties["schema_version"] = Self.schemaVersion
        properties["build_channel"] = buildChannel
        properties["entitlement"] = entitlement
        properties["consent_basis"] = consentBasis
        if let currentScreen { properties["source_screen"] = currentScreen.rawValue }
        PostHogSDK.shared.capture(event.name, properties: properties)
    }

    public func screen(_ screen: AnalyticsScreen) {
        currentScreen = screen
        guard configured, isEnabled else { return }
        PostHogSDK.shared.screen(screen.rawValue, properties: [
            "schema_version": Self.schemaVersion,
            "build_channel": buildChannel,
            "entitlement": entitlement,
        ])
    }

    /// Turn masked session replay on or off. Turning it on takes effect from
    /// the next launch; turning it off stops recording immediately.
    public func setReplayEnabled(_ enabled: Bool) {
        AppGroup.defaults.set(enabled, forKey: Self.replayConsentKey)
        if !enabled, configured {
            PostHogSDK.shared.stopSessionRecording()
        }
    }

    public func setEnabled(_ enabled: Bool) {
        // Pin today's replay state before the choice changes, so switching
        // usage analytics on from Settings never switches replay on with it.
        if AppGroup.defaults.object(forKey: Self.replayConsentKey) == nil {
            AppGroup.defaults.set(isReplayEnabled, forKey: Self.replayConsentKey)
        }
        AppGroup.defaults.set(enabled, forKey: Self.consentKey)
        if enabled {
            if configured {
                PostHogSDK.shared.optIn()
            } else {
                configure(requestedRuntime, bundle: requestedBundle ?? .main)
            }
        } else if configured {
            PostHogSDK.shared.optOut()
            PostHogSDK.shared.reset()
        }
    }

    public func pauseReplay() {
        guard configured, isReplayEnabled else { return }
        PostHogSDK.shared.stopSessionRecording()
    }

    public func resumeReplay() {
        guard configured, isReplayEnabled else { return }
        PostHogSDK.shared.startSessionRecording()
    }

    public static func isForbiddenProperty(_ key: String) -> Bool {
        let normalized = key.lowercased()
        return forbiddenPropertyFragments.contains { normalized.contains($0) }
    }

    public static func resolveBuildChannel(bundle: Bundle, environment: [String: String]) -> String {
        if let override = environment["TUMBLE_BUILD_CHANNEL"], !override.isEmpty { return override }
#if DEBUG
        return "debug"
#else
        if bundle.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt" { return "testflight" }
        return "app_store"
#endif
    }

    private func configuredValue(_ key: String, environment: [String: String], bundle: Bundle) -> String? {
        let value = environment[key] ?? bundle.object(forInfoDictionaryKey: key) as? String
        guard let value, !value.isEmpty, !value.hasPrefix("$(") else { return nil }
        return value
    }
}
