import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPaperDefaultFolderPolicy
        public var previousValue: Dropbox.TeamLogPaperDefaultFolderPolicy

        public init(newValue: Dropbox.TeamLogPaperDefaultFolderPolicy, previousValue: Dropbox.TeamLogPaperDefaultFolderPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperDefaultFolderPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogPaperDefaultFolderPolicy,
            previousValue: Dropbox.TeamLogPaperDefaultFolderPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDefaultFolderPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDefaultFolderPolicyChangedDetails = "paper_default_folder_policy_changed_details"
    }
}
