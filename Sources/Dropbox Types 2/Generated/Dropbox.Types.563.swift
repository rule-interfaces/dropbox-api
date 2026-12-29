import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileRemoveLogoDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails.Tag

        public init() {
            self.tag = .teamProfileRemoveLogoDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileRemoveLogoDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileRemoveLogoDetails = "team_profile_remove_logo_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasskeyAddDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasskeyAddDetails.Tag

        public init() {
            self.tag = .passkeyAddDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasskeyAddDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasskeyAddDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasskeyAddDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyAddDetails = "passkey_add_details"
    }
}
