import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderInvalidStatusErrorArchived: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderInvalidStatusErrorArchived.Tag

        public init() {
            self.tag = .archived
        }

        private init(tag: Dropbox.TeamTeamFolderInvalidStatusErrorArchived.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorArchived.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorArchived {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archived
    }
}
