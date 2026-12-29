import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileChangeNameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails.Tag
        public var newValue: Dropbox.TeamLogTeamName
        public var previousValue: Dropbox.TeamLogTeamName?

        public init(newValue: Dropbox.TeamLogTeamName, previousValue: Dropbox.TeamLogTeamName? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamProfileChangeNameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails.Tag, newValue: Dropbox.TeamLogTeamName, previousValue: Dropbox.TeamLogTeamName?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeNameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeNameDetails = "team_profile_change_name_details"
    }
}
