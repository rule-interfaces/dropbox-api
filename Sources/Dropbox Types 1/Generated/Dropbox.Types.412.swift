import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultTransientError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultTransientError.Tag
        public var transientError: String?

        public init(transientError: String? = nil) {
            self.transientError = transientError
            self.tag = .transientError
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultTransientError.Tag, transientError: String?) {
            self.tag = tag
            self.transientError = transientError
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultTransientError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultTransientError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transientError = "transient_error"
    }
}
