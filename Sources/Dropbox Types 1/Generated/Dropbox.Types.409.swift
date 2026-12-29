import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultAlreadyPending: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultAlreadyPending.Tag
        public var alreadyPending: String?

        public init(alreadyPending: String? = nil) {
            self.alreadyPending = alreadyPending
            self.tag = .alreadyPending
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultAlreadyPending.Tag, alreadyPending: String?) {
            self.tag = tag
            self.alreadyPending = alreadyPending
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultAlreadyPending.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultAlreadyPending {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alreadyPending = "already_pending"
    }
}
