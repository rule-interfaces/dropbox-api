import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoChangeLogoutUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl.Tag

        public init() {
            self.tag = .ssoChangeLogoutUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeLogoutUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeLogoutUrl = "sso_change_logout_url"
    }
}
