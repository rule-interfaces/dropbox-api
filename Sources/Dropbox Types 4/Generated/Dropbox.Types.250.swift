import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePasskeyLoginPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .passkeyLoginPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePasskeyLoginPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyLoginPolicyChanged = "passkey_login_policy_changed"
    }
}
