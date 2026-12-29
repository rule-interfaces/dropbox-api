import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyAddFolderFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyAddFolderFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyAddFolderFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyAddFolderFailed = "governance_policy_add_folder_failed"
    }
}
