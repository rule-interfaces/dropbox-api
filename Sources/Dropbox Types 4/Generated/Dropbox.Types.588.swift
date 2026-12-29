import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMergeRequestReminderExtraDetailsPrimaryTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMergeRequestReminderExtraDetailsPrimaryTeam.Tag
        public var secondaryTeam: String
        public var sentTo: String

        public init(secondaryTeam: String, sentTo: String) {
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
            self.tag = .primaryTeam
        }

        private init(tag: Dropbox.TeamLogTeamMergeRequestReminderExtraDetailsPrimaryTeam.Tag, secondaryTeam: String, sentTo: String) {
            self.tag = tag
            self.secondaryTeam = secondaryTeam
            self.sentTo = sentTo
        }
    }
}

extension Dropbox.TeamLogTeamMergeRequestReminderExtraDetailsPrimaryTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMergeRequestReminderExtraDetailsPrimaryTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case primaryTeam = "primary_team"
    }
}
