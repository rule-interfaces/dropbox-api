import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPasswordStrengthPolicyStrongPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword.Tag

        public init() {
            self.tag = .strongPassword
        }

        private init(tag: Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyStrongPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strongPassword = "strong_password"
    }
}
