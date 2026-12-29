import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultTooManyUpdates: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultTooManyUpdates.Tag
        public var tooManyUpdates: String?

        public init(tooManyUpdates: String? = nil) {
            self.tooManyUpdates = tooManyUpdates
            self.tag = .tooManyUpdates
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultTooManyUpdates.Tag, tooManyUpdates: String?) {
            self.tag = tag
            self.tooManyUpdates = tooManyUpdates
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultTooManyUpdates.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultTooManyUpdates {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyUpdates = "too_many_updates"
    }
}
