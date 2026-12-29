import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoChangeLogoutUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoChangeLogoutUrl.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoChangeLogoutUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoChangeLogoutUrl.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoChangeLogoutUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoChangeLogoutUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeLogoutUrl = "sso_change_logout_url"
    }
}
