import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberStatusActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamMemberStatusActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamTeamMemberStatusActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamMemberStatusActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamMemberStatusActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}
