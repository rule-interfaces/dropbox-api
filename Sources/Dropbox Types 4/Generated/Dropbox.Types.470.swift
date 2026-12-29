import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderSpaceCapsTypeOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamFolderSpaceCapsTypeSoft: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft.Tag

        public init() {
            self.tag = .soft
        }

        private init(tag: Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamFolderSpaceCapsTypeSoft {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case soft
    }
}
