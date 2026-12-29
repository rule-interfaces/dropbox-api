import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPasswordStrengthPolicyModeratePassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword.Tag

        public init() {
            self.tag = .moderatePassword
        }

        private init(tag: Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyModeratePassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderatePassword = "moderate_password"
    }
}
