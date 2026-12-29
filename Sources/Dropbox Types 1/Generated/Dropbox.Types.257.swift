import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorMemberFolderInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota.Tag

        public init() {
            self.tag = .memberFolderInsufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderInsufficientQuota = "member_folder_insufficient_quota"
    }
}
