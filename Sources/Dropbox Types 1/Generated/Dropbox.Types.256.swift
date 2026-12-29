import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorTeamFolderInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota.Tag

        public init() {
            self.tag = .teamFolderInsufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderInsufficientQuota = "team_folder_insufficient_quota"
    }
}
