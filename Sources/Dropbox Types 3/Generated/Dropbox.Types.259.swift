import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSsoChangeSamlIdentityMode: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode.Tag

        public init() {
            self.tag = .ssoChangeSamlIdentityMode
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSsoChangeSamlIdentityMode {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeSamlIdentityMode = "sso_change_saml_identity_mode"
    }
}
