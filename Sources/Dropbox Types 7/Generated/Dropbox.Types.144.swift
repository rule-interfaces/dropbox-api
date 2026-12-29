import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails.Tag
        public var exportName: String
        public var governancePolicyId: String
        public var name: String
        public var part: String?
        public var policyType: Dropbox.TeamLogPolicyType?

        public init(exportName: String, governancePolicyId: String, name: String, part: String? = nil, policyType: Dropbox.TeamLogPolicyType? = nil) {
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.part = part
            self.policyType = policyType
            self.tag = .governancePolicyZipPartDownloadedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails.Tag,
            exportName: String,
            governancePolicyId: String,
            name: String,
            part: String?,
            policyType: Dropbox.TeamLogPolicyType?
        ) {
            self.tag = tag
            self.exportName = exportName
            self.governancePolicyId = governancePolicyId
            self.name = name
            self.part = part
            self.policyType = policyType
        }
    }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGovernancePolicyZipPartDownloadedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyZipPartDownloadedDetails = "governance_policy_zip_part_downloaded_details"
    }
}
