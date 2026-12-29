import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam.Tag
        public var primaryTeam: String
        public var sentBy: String

        public init(primaryTeam: String, sentBy: String) {
            self.primaryTeam = primaryTeam
            self.sentBy = sentBy
            self.tag = .secondaryTeam
        }

        private init(tag: Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam.Tag, primaryTeam: String, sentBy: String) {
            self.tag = tag
            self.primaryTeam = primaryTeam
            self.sentBy = sentBy
        }
    }
}

extension Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetailsSecondaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryTeam = "secondary_team"
    }
}
