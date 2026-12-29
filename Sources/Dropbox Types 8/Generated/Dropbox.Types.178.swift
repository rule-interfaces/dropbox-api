import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyCreateDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails.Tag
        public var duration: Dropbox.TeamLogDurationLogInfo
        public var governancePolicyId: String
        public var name: String
        public var folders: [String]?
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(duration: Dropbox.TeamLogDurationLogInfo, governancePolicyId: String, name: String, folders: [String]? = nil, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.duration = duration
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
            self.tag = .governancePolicyCreateDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails.Tag,
            duration: Dropbox.TeamLogDurationLogInfo,
            governancePolicyId: String,
            name: String,
            folders: [String]?,
            policyType: Dropbox.TeamLogPolicyType?
        ) {
            self.tag = tag
            self.duration = duration
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyCreateDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyCreateDetails = "governance_policy_create_details"
    }
}
