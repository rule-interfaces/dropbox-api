import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesPasswordStrengthPolicy
        public var previousValue: Dropbox.TeamPoliciesPasswordStrengthPolicy

        public init(newValue: Dropbox.TeamPoliciesPasswordStrengthPolicy, previousValue: Dropbox.TeamPoliciesPasswordStrengthPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .passwordStrengthRequirementsChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails.Tag,
            newValue: Dropbox.TeamPoliciesPasswordStrengthPolicy,
            previousValue: Dropbox.TeamPoliciesPasswordStrengthPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasswordStrengthRequirementsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordStrengthRequirementsChangePolicyDetails = "password_strength_requirements_change_policy_details"
    }
}
