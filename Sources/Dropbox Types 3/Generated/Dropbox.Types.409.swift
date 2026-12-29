import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyAddFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyAddFolders.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyAddFolders
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyAddFolders.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyAddFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyAddFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyAddFolders = "governance_policy_add_folders"
    }
}
