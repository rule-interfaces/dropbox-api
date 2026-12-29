import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyEditDurationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails.Tag
        public var governancePolicyId: String
        public var name: String
        public var newValue: Dropbox.TeamLogDurationLogInfo
        public var previousValue: Dropbox.TeamLogDurationLogInfo
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(governancePolicyId: String, name: String, newValue: Dropbox.TeamLogDurationLogInfo, previousValue: Dropbox.TeamLogDurationLogInfo, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
            self.policyType = policyType
            self.tag = .governancePolicyEditDurationDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails.Tag,
            governancePolicyId: String,
            name: String,
            newValue: Dropbox.TeamLogDurationLogInfo,
            previousValue: Dropbox.TeamLogDurationLogInfo,
            policyType: Dropbox.TeamLogPolicyType?
        ) {
            self.tag = tag
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyEditDurationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyEditDurationDetails = "governance_policy_edit_duration_details"
    }
}
