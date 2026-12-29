import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitCapsTypeHard: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard.Tag

        public init() {
            self.tag = .hard
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeHard {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hard
    }
}
