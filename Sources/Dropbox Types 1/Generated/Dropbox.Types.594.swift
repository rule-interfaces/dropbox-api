import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorTeamFolderInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota.Tag

        public init() {
            self.tag = .teamFolderInsufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderInsufficientQuota = "team_folder_insufficient_quota"
    }
}
