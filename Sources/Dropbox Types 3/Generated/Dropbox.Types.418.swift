import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyRemoveFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyRemoveFolders
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyRemoveFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyRemoveFolders = "governance_policy_remove_folders"
    }
}
