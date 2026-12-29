import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyAddFoldersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails.Tag
        public var governancePolicyId: String
        public var name: String
        public var folders: [String]?
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(governancePolicyId: String, name: String, folders: [String]? = nil, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
            self.tag = .governancePolicyAddFoldersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails.Tag, governancePolicyId: String, name: String, folders: [String]?, policyType: Dropbox.TeamLogPolicyType?) {
            self.tag = tag
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.folders = folders
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyAddFoldersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyAddFoldersDetails = "governance_policy_add_folders_details"
    }
}
