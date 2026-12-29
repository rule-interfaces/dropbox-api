import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeToDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeToDetails.Tag
        public var teamName: String

        public init(teamName: String) {
            self.teamName = teamName
            self.tag = .teamMergeToDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeToDetails.Tag, teamName: String) {
            self.tag = tag
            self.teamName = teamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeToDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeToDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeToDetails = "team_merge_to_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileAddBackgroundDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails.Tag

        public init() {
            self.tag = .teamProfileAddBackgroundDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileAddBackgroundDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileAddBackgroundDetails = "team_profile_add_background_details"
    }
}
