import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultReachedLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultReachedLimit.Tag
        public var reachedLimit: String?

        public init(reachedLimit: String? = nil) {
            self.reachedLimit = reachedLimit
            self.tag = .reachedLimit
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultReachedLimit.Tag, reachedLimit: String?) {
            self.tag = tag
            self.reachedLimit = reachedLimit
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultReachedLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultReachedLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reachedLimit = "reached_limit"
    }
}
