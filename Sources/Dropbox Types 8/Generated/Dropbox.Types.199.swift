import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy
        public var previousValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy?

        public init(newValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy, previousValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .tfaChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTfaChangePolicyDetails.Tag,
            newValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy,
            previousValue: Dropbox.TeamPoliciesTwoStepVerificationPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangePolicyDetails = "tfa_change_policy_details"
    }
}
