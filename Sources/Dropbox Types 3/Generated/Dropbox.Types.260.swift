import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoRemoveCert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoRemoveCert.Tag

        public init() {
            self.tag = .ssoRemoveCert
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoRemoveCert.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveCert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveCert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveCert = "sso_remove_cert"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoRemoveLoginUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl.Tag

        public init() {
            self.tag = .ssoRemoveLoginUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveLoginUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLoginUrl = "sso_remove_login_url"
    }
}
