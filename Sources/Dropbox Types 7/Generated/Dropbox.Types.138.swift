import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails.Tag
        public var governancePolicyId: String
        public var name: String
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.tag = .governancePolicyDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails.Tag, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType?) {
            self.tag = tag
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyDeleteDetails = "governance_policy_delete_details"
    }
}
