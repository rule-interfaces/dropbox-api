import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoAddLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoAddLoginUrl.Tag

        public init() {
            self.tag = .ssoAddLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoAddLoginUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoAddLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoAddLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddLoginUrl = "sso_add_login_url"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoAddLogoutUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl.Tag

        public init() {
            self.tag = .ssoAddLogoutUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoAddLogoutUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddLogoutUrl = "sso_add_logout_url"
    }
}
