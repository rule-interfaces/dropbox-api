import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyContentDisposedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails.Tag
        public var dispositionType: Dropbox.TeamLogDispositionActionType
        public var governancePolicyId: String
        public var name: String
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(dispositionType: Dropbox.TeamLogDispositionActionType, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.dispositionType = dispositionType
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.tag = .governancePolicyContentDisposedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails.Tag,
            dispositionType: Dropbox.TeamLogDispositionActionType,
            governancePolicyId: String,
            name: String,
            policyType: Dropbox.TeamLogPolicyType?
        ) {
            self.tag = tag
            self.dispositionType = dispositionType
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyContentDisposedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyContentDisposedDetails = "governance_policy_content_disposed_details"
    }
}
