import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderChangeMembersPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderChangeMembersPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeMembersPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeMembersPolicy = "shared_folder_change_members_policy"
    }
}
