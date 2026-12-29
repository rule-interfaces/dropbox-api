import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberFolderContentsAccessed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberFolderContentsAccessed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberFolderContentsAccessed
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberFolderContentsAccessed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberFolderContentsAccessed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberFolderContentsAccessed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderContentsAccessed = "member_folder_contents_accessed"
    }
}
