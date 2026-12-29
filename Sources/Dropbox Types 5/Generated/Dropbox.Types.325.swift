import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderTeamSharedDropboxErrorDisallowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed.Tag

        public init() {
            self.tag = .disallowed
        }

        private init(tag: Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderTeamSharedDropboxErrorDisallowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disallowed
    }
}
