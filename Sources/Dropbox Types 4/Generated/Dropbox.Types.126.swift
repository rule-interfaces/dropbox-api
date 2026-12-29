import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfTeamGrantAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfTeamGrantAccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfTeamGrantAccess
        }

        private init(tag: Dropbox.TeamLogEventTypeSfTeamGrantAccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfTeamGrantAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfTeamGrantAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamGrantAccess = "sf_team_grant_access"
    }
}
