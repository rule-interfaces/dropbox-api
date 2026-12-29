import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderInvalidStatusErrorActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderInvalidStatusErrorActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamTeamFolderInvalidStatusErrorActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderInvalidStatusErrorActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}
