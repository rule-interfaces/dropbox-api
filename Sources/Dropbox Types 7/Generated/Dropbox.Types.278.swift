import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasskeyLoginPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPasskeyLoginPolicy
        public var previousValue: Dropbox.TeamLogPasskeyLoginPolicy?

        public init(newValue: Dropbox.TeamLogPasskeyLoginPolicy, previousValue: Dropbox.TeamLogPasskeyLoginPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .passkeyLoginPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogPasskeyLoginPolicy, previousValue: Dropbox.TeamLogPasskeyLoginPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasskeyLoginPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyLoginPolicyChangedDetails = "passkey_login_policy_changed_details"
    }
}
