import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharingChangeFolderJoinPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharingChangeFolderJoinPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharingChangeFolderJoinPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeFolderJoinPolicy = "sharing_change_folder_join_policy"
    }
}
