import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable.Tag

        public init() {
            self.tag = .requireTfaDisable
        }

        private init(tag: Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesTwoStepVerificationPolicyRequireTfaDisable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requireTfaDisable = "require_tfa_disable"
    }
}
