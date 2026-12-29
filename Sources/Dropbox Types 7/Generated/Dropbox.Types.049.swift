import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCustomQuotaResultInvalidUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCustomQuotaResultInvalidUser.Tag
        public var invalidUser: Dropbox.TeamUserSelectorArg

        public init(invalidUser: Dropbox.TeamUserSelectorArg) {
            self.invalidUser = invalidUser
            self.tag = .invalidUser
        }

        private init(tag: Dropbox.TeamCustomQuotaResultInvalidUser.Tag, invalidUser: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.invalidUser = invalidUser
        }
    }
}

extension Dropbox.TeamCustomQuotaResultInvalidUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCustomQuotaResultInvalidUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidUser = "invalid_user"
    }
}
