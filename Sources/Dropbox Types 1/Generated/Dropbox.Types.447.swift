import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUnshareFolderErrorTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingUnshareFolderErrorTeamFolder.Tag

        public init() {
            self.tag = .teamFolder
        }

        private init(tag: Dropbox.SharingUnshareFolderErrorTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingUnshareFolderErrorTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingUnshareFolderErrorTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolder = "team_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUnshareFolderErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingUnshareFolderErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingUnshareFolderErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingUnshareFolderErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingUnshareFolderErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}
