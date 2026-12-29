import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoRemoveLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoRemoveLoginUrl.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoRemoveLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoRemoveLoginUrl.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoRemoveLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoRemoveLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLoginUrl = "sso_remove_login_url"
    }
}
