import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyEditDetailsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails.Tag
        public var attribute: String
        public var governancePolicyId: String
        public var name: String
        public var newValue: String
        public var previousValue: String
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(attribute: String, governancePolicyId: String, name: String, newValue: String, previousValue: String, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.attribute = attribute
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
            self.policyType = policyType
            self.tag = .governancePolicyEditDetailsDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails.Tag,
            attribute: String,
            governancePolicyId: String,
            name: String,
            newValue: String,
            previousValue: String,
            policyType: Dropbox.TeamLogPolicyType?
        ) {
            self.tag = tag
            self.attribute = attribute
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyEditDetailsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyEditDetailsDetails = "governance_policy_edit_details_details"
    }
}
