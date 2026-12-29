import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderChangeMembersManagementPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderChangeMembersManagementPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersManagementPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersManagementPolicy = "shared_folder_change_members_management_policy"
    }
}
