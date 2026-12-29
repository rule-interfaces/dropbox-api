import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamUninvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamUninvite.Tag

        public init() {
            self.tag = .sfTeamUninvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamUninvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamUninvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamUninvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamUninvite = "sf_team_uninvite"
    }
}
