import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoChangeLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoChangeLoginUrl.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoChangeLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoChangeLoginUrl.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoChangeLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoChangeLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeLoginUrl = "sso_change_login_url"
    }
}
