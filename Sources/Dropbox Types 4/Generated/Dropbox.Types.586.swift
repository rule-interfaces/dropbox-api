import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMergeRequestExpiredExtraDetailsPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsPrimaryTeam.Tag
        public var secondaryTeam: String
        public var sentBy: String

        public init(secondaryTeam: String, sentBy: String) {
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
            self.tag = .primaryTeam
        }

        private init(tag: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsPrimaryTeam.Tag, secondaryTeam: String, sentBy: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMergeRequestExpiredExtraDetailsPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case primaryTeam = "primary_team"
    }
}
