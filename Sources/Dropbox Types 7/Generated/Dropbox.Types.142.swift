import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails.Tag
        public var governancePolicyId: String
        public var name: String
        public var folders: [String]?
        public var policyType: Dropbox.TeamLogPolicyType?
        public var reason: String?

        public init(governancePolicyId: String, name: String, folders: [String]? = nil, policyType: Dropbox.TeamLogPolicyType? = nil, reason: String? = nil) {
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
            self.reason = reason
            self.tag = .governancePolicyRemoveFoldersDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails.Tag,
            governancePolicyId: String,
            name: String,
            folders: [String]?,
            policyType: Dropbox.TeamLogPolicyType?,
            reason: String?
        ) {
            self.tag = tag
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
            self.reason = reason
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyRemoveFoldersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyRemoveFoldersDetails = "governance_policy_remove_folders_details"
    }
}
