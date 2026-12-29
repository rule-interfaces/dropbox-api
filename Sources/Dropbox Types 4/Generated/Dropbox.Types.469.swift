import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkAccessLevelWriter: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkAccessLevelWriter.Tag

        public init() {
            self.tag = .writer
        }

        private init(tag: Dropbox.TeamLogSharedLinkAccessLevelWriter.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkAccessLevelWriter.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkAccessLevelWriter {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case writer
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderSpaceCapsTypeHard: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeHard.Tag

        public init() {
            self.tag = .hard
        }

        private init(tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeHard.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeHard.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeHard {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hard
    }
}
