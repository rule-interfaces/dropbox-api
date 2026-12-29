import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileChangeLogoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails.Tag

        public init() {
            self.tag = .teamProfileChangeLogoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeLogoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeLogoDetails = "team_profile_change_logo_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileRemoveBackgroundDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails.Tag

        public init() {
            self.tag = .teamProfileRemoveBackgroundDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileRemoveBackgroundDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileRemoveBackgroundDetails = "team_profile_remove_background_details"
    }
}
