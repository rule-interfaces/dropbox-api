import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyExportCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails.Tag
        public var exportName: String
        public var governancePolicyId: String
        public var name: String
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(exportName: String, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.tag = .governancePolicyExportCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails.Tag, exportName: String, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType?) {
            self.tag = tag
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyExportCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyExportCreatedDetails = "governance_policy_export_created_details"
    }
}
