import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogCaptureTeamSpacePolicy
        public var previousValue: Dropbox.TeamLogCaptureTeamSpacePolicy

        public init(newValue: Dropbox.TeamLogCaptureTeamSpacePolicy, previousValue: Dropbox.TeamLogCaptureTeamSpacePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .captureTeamSpacePolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails.Tag, newValue: Dropbox.TeamLogCaptureTeamSpacePolicy, previousValue: Dropbox.TeamLogCaptureTeamSpacePolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCaptureTeamSpacePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case captureTeamSpacePolicyChangedDetails = "capture_team_space_policy_changed_details"
    }
}
