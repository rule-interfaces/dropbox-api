import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGovernancePolicyZipPartDownloaded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded.Tag

        public init() {
            self.tag = .governancePolicyZipPartDownloaded
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyZipPartDownloaded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyZipPartDownloaded = "governance_policy_zip_part_downloaded"
    }
}
