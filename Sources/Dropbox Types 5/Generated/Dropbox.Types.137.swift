import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderStatusArchived: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderStatusArchived.Tag

        public init() {
            self.tag = .archived
        }

        private init(tag: Dropbox.TeamTeamFolderStatusArchived.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderStatusArchived.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderStatusArchived {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archived
    }
}
