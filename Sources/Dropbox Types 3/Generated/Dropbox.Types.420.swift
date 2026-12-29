import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyZipPartDownloaded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyZipPartDownloaded
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyZipPartDownloaded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyZipPartDownloaded = "governance_policy_zip_part_downloaded"
    }
}
