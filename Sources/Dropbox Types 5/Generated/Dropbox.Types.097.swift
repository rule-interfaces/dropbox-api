import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitCapsTypeSoft: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft.Tag

        public init() {
            self.tag = .soft
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeSoft {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case soft
    }
}
