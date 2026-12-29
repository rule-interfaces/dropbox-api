import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamInvite.Tag

        public init() {
            self.tag = .sfTeamInvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamInvite = "sf_team_invite"
    }
}
