import Foundation

extension Double {
    /// The value rounded to `places` decimal places, with a period separator and no grouping
    /// whatever the user's locale; for example, `59.94.fixed(places: 1)` is `"59.9"`.
    ///
    /// This replaces `String(format: "%.1f", value)`, whose C variadic arguments Swift's strict
    /// memory safety checking reports as unsafe.
    func fixed(places: Int) -> String {
        formatted(
            .number.precision(.fractionLength(places)).grouping(.never).locale(Locale(identifier: "en_US_POSIX")))
    }
}
