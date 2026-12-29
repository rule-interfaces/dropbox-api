import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategorySso: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategorySso.Tag

        public init() {
            self.tag = .sso
        }

        private init(tag: Dropbox.TeamLogEventCategorySso.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategorySso.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategorySso {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sso
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryTeamFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryTeamFolders.Tag

        public init() {
            self.tag = .teamFolders
        }

        private init(tag: Dropbox.TeamLogEventCategoryTeamFolders.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryTeamFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryTeamFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolders = "team_folders"
    }
}
