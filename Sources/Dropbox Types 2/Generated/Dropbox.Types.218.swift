import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCaptureTranscriptPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged.Tag

        public init() {
            self.tag = .captureTranscriptPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCaptureTranscriptPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case captureTranscriptPolicyChanged = "capture_transcript_policy_changed"
    }
}
