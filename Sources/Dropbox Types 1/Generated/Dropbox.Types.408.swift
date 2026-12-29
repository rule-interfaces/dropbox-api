import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultUnavailable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultUnavailable.Tag
        public var unavailable: String?

        public init(unavailable: String? = nil) {
            self.unavailable = unavailable
            self.tag = .unavailable
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultUnavailable.Tag, unavailable: String?) {
            self.tag = tag
            self.unavailable = unavailable
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultUnavailable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultUnavailable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}
