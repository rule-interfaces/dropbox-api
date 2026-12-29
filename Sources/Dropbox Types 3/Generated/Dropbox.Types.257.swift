import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoChangeCert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoChangeCert.Tag

        public init() {
            self.tag = .ssoChangeCert
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoChangeCert.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeCert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeCert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeCert = "sso_change_cert"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoChangeLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl.Tag

        public init() {
            self.tag = .ssoChangeLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeLoginUrl = "sso_change_login_url"
    }
}
