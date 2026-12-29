import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamResendSecondaryEmailResultRateLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamResendSecondaryEmailResultRateLimited.Tag
        public var rateLimited: String?

        public init(rateLimited: String? = nil) {
            self.rateLimited = rateLimited
            self.tag = .rateLimited
        }

        private init(tag: Dropbox.TeamResendSecondaryEmailResultRateLimited.Tag, rateLimited: String?) {
            self.tag = tag
            self.rateLimited = rateLimited
        }
    }
}

extension Dropbox.TeamResendSecondaryEmailResultRateLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamResendSecondaryEmailResultRateLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimited = "rate_limited"
    }
}
