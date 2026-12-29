import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderChangeMembersInheritancePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersInheritancePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersInheritancePolicy = "shared_folder_change_members_inheritance_policy"
    }
}
