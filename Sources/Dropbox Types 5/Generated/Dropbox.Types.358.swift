import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable.Tag

        public init() {
            self.tag = .requireTfaEnable
        }

        private init(tag: Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaEnable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requireTfaEnable = "require_tfa_enable"
    }
}
