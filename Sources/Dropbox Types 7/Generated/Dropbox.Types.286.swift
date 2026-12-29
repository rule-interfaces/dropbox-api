import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSendAndTrackPolicy
        public var previousValue: Dropbox.TeamLogSendAndTrackPolicy

        public init(newValue: Dropbox.TeamLogSendAndTrackPolicy, previousValue: Dropbox.TeamLogSendAndTrackPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sendAndTrackPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogSendAndTrackPolicy, previousValue: Dropbox.TeamLogSendAndTrackPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackPolicyChangedDetails = "send_and_track_policy_changed_details"
    }
}
