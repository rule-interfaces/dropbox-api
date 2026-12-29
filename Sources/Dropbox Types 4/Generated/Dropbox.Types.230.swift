import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoChangeSamlIdentityMode: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoChangeSamlIdentityMode
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoChangeSamlIdentityMode {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeSamlIdentityMode = "sso_change_saml_identity_mode"
    }
}
