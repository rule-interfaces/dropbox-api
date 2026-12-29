import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedFolderChangeMembersPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy.Tag

        public init() {
            self.tag = .sharedFolderChangeMembersPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedFolderChangeMembersPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersPolicy = "shared_folder_change_members_policy"
    }
}
