import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperChangeDeploymentPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesPaperDeploymentPolicy
        public var previousValue: Dropbox.TeamPoliciesPaperDeploymentPolicy?

        public init(newValue: Dropbox.TeamPoliciesPaperDeploymentPolicy, previousValue: Dropbox.TeamPoliciesPaperDeploymentPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperChangeDeploymentPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails.Tag,
            newValue: Dropbox.TeamPoliciesPaperDeploymentPolicy,
            previousValue: Dropbox.TeamPoliciesPaperDeploymentPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperChangeDeploymentPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeDeploymentPolicyDetails = "paper_change_deployment_policy_details"
    }
}
