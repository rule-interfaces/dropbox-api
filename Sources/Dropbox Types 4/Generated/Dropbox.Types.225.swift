import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoAddLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoAddLoginUrl.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoAddLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoAddLoginUrl.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoAddLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoAddLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddLoginUrl = "sso_add_login_url"
    }
}
