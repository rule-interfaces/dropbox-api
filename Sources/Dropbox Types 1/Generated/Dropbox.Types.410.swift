import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultAlreadyOwnedByUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser.Tag
        public var alreadyOwnedByUser: String?

        public init(alreadyOwnedByUser: String? = nil) {
            self.alreadyOwnedByUser = alreadyOwnedByUser
            self.tag = .alreadyOwnedByUser
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser.Tag, alreadyOwnedByUser: String?) {
            self.tag = tag
            self.alreadyOwnedByUser = alreadyOwnedByUser
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultAlreadyOwnedByUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alreadyOwnedByUser = "already_owned_by_user"
    }
}
