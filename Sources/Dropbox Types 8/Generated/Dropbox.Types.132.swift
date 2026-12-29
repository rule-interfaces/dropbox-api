import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserAddResultPlaceholderUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserAddResultPlaceholderUser.Tag
        public var placeholderUser: Dropbox.TeamUserSelectorArg

        public init(placeholderUser: Dropbox.TeamUserSelectorArg) {
            self.placeholderUser = placeholderUser
            self.tag = .placeholderUser
        }

        private init(tag: Dropbox.TeamUserAddResultPlaceholderUser.Tag, placeholderUser: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.placeholderUser = placeholderUser
        }
    }
}

extension Dropbox.TeamUserAddResultPlaceholderUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserAddResultPlaceholderUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case placeholderUser = "placeholder_user"
    }
}
