import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogCaptureTranscriptPolicy
        public var previousValue: Dropbox.TeamLogCaptureTranscriptPolicy

        public init(newValue: Dropbox.TeamLogCaptureTranscriptPolicy, previousValue: Dropbox.TeamLogCaptureTranscriptPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .captureTranscriptPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogCaptureTranscriptPolicy,
            previousValue: Dropbox.TeamLogCaptureTranscriptPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCaptureTranscriptPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case captureTranscriptPolicyChangedDetails = "capture_transcript_policy_changed_details"
    }
}
