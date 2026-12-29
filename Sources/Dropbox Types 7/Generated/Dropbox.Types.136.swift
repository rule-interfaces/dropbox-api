import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails.Tag
        public var folder: String
        public var governancePolicyId: String
        public var name: String
        public var policyType: Dropbox.TeamLogPolicyType?
        public var reason: String?

        public init(folder: String, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType? = nil, reason: String? = nil) {
            self.folder = folder
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.reason = reason
            self.tag = .governancePolicyAddFolderFailedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails.Tag,
            folder: String,
            governancePolicyId: String,
            name: String,
            policyType: Dropbox.TeamLogPolicyType?,
            reason: String?
        ) {
            self.tag = tag
            self.folder = folder
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.reason = reason
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyAddFolderFailedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyAddFolderFailedDetails = "governance_policy_add_folder_failed_details"
    }
}
