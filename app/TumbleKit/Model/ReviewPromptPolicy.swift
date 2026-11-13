import Foundation

/// When to ask for an App Store rating: after the second finished photo,
/// once per app version. There is no install-age wait; StoreKit already caps
/// the prompt at three showings a year, and most people never stay a week.
public enum ReviewPromptPolicy {
    public static let requiredExports = 2

    public static func isEligible(
        successfulExports: Int,
        currentVersion: String,
        requestedVersion: String?
    ) -> Bool {
        successfulExports >= requiredExports && requestedVersion != currentVersion
    }
}
