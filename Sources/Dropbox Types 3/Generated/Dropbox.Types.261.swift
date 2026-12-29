import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoRemoveLogoutUrl: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl.Tag

        public init() {
            self.tag = .ssoRemoveLogoutUrl
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoRemoveLogoutUrl {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLogoutUrl = "sso_remove_logout_url"
    }
}
