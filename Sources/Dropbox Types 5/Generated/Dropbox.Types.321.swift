import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderAccessErrorNoAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderAccessErrorNoAccess.Tag

        public init() {
            self.tag = .noAccess
        }

        private init(tag: Dropbox.TeamTeamFolderAccessErrorNoAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderAccessErrorNoAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderAccessErrorNoAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noAccess = "no_access"
    }
}
