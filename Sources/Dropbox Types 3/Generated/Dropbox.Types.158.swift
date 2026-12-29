import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamGrantAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamGrantAccess.Tag

        public init() {
            self.tag = .sfTeamGrantAccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamGrantAccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamGrantAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamGrantAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamGrantAccess = "sf_team_grant_access"
    }
}
