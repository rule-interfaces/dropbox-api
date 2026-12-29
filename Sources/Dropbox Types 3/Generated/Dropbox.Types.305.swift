import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharingChangeFolderJoinPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy.Tag

        public init() {
            self.tag = .sharingChangeFolderJoinPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeFolderJoinPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeFolderJoinPolicy = "sharing_change_folder_join_policy"
    }
}
