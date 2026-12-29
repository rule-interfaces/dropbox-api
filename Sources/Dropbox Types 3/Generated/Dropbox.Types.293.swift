import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasskeyLoginPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged.Tag

        public init() {
            self.tag = .passkeyLoginPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasskeyLoginPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyLoginPolicyChanged = "passkey_login_policy_changed"
    }
}
