import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorDisallowedName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorDisallowedName.Tag

        public init() {
            self.tag = .disallowedName
        }

        private init(tag: Dropbox.FilesWriteErrorDisallowedName.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorDisallowedName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorDisallowedName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disallowedName = "disallowed_name"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorTeamFolder.Tag

        public init() {
            self.tag = .teamFolder
        }

        private init(tag: Dropbox.FilesWriteErrorTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesWriteErrorTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolder = "team_folder"
    }
}
