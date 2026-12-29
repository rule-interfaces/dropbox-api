import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileAddLogoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails.Tag

        public init() {
            self.tag = .teamProfileAddLogoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileAddLogoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileAddLogoDetails = "team_profile_add_logo_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileChangeBackgroundDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails.Tag

        public init() {
            self.tag = .teamProfileChangeBackgroundDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeBackgroundDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeBackgroundDetails = "team_profile_change_background_details"
    }
}
