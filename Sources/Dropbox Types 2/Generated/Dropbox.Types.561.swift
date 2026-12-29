import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails.Tag
        public var newValue: String
        public var previousValue: String

        public init(newValue: String, previousValue: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .teamProfileChangeDefaultLanguageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails.Tag, newValue: String, previousValue: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamProfileChangeDefaultLanguageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileChangeDefaultLanguageDetails = "team_profile_change_default_language_details"
    }
}
