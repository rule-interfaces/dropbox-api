import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberFolderContentsAccessed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed.Tag

        public init() {
            self.tag = .memberFolderContentsAccessed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberFolderContentsAccessed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderContentsAccessed = "member_folder_contents_accessed"
    }
}
