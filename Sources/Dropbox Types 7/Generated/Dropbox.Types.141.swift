import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyExportRemovedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails.Tag
        public var exportName: String
        public var governancePolicyId: String
        public var name: String
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(exportName: String, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
            self.tag = .governancePolicyExportRemovedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails.Tag, exportName: String, governancePolicyId: String, name: String, policyType: Dropbox.TeamLogPolicyType?) {
            self.tag = tag
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyExportRemovedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyExportRemovedDetails = "governance_policy_export_removed_details"
    }
}
