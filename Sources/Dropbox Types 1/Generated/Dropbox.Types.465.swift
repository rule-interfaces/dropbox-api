import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorContainsTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorContainsTeamFolder.Tag

        public init() {
            self.tag = .containsTeamFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorContainsTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorContainsTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorContainsTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containsTeamFolder = "contains_team_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsAppFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsAppFolder.Tag

        public init() {
            self.tag = .isAppFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorIsAppFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsAppFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsAppFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isAppFolder = "is_app_folder"
    }
}
