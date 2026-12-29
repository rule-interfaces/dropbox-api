import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultRateLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultRateLimited.Tag
        public var rateLimited: String?

        public init(rateLimited: String? = nil) {
            self.rateLimited = rateLimited
            self.tag = .rateLimited
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultRateLimited.Tag, rateLimited: String?) {
            self.tag = tag
            self.rateLimited = rateLimited
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultRateLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultRateLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimited = "rate_limited"
    }
}
