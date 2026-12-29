import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogInviteMethodMovedFromAnotherTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogInviteMethodMovedFromAnotherTeam.Tag

        public init() {
            self.tag = .movedFromAnotherTeam
        }

        private init(tag: Dropbox.TeamLogInviteMethodMovedFromAnotherTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogInviteMethodMovedFromAnotherTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogInviteMethodMovedFromAnotherTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case movedFromAnotherTeam = "moved_from_another_team"
    }
}
