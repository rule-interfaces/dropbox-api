import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorTeamFolderInsufficientSpace: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorTeamFolderInsufficientSpace.Tag

        public init() {
            self.tag = .teamFolderInsufficientSpace
        }

        private init(tag: Dropbox.FilesWriteErrorTeamFolderInsufficientSpace.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorTeamFolderInsufficientSpace.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorTeamFolderInsufficientSpace {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderInsufficientSpace = "team_folder_insufficient_space"
    }
}
