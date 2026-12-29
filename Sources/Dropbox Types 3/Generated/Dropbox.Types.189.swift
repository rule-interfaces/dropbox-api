import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy.Tag

        public init() {
            self.tag = .sharedFolderChangeMembersInheritancePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersInheritancePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersInheritancePolicy = "shared_folder_change_members_inheritance_policy"
    }
}
