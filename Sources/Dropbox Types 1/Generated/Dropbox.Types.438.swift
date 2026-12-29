import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorMemberFolderInsufficientSpace: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorMemberFolderInsufficientSpace.Tag

        public init() {
            self.tag = .memberFolderInsufficientSpace
        }

        private init(tag: Dropbox.FilesWriteErrorMemberFolderInsufficientSpace.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorMemberFolderInsufficientSpace.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorMemberFolderInsufficientSpace {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderInsufficientSpace = "member_folder_insufficient_space"
    }
}
