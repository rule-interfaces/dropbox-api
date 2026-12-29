import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy.Tag

        public init() {
            self.tag = .sharedFolderChangeMembersManagementPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersManagementPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersManagementPolicy = "shared_folder_change_members_management_policy"
    }
}
