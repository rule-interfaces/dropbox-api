import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeCaptureTranscriptPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .captureTranscriptPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeCaptureTranscriptPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case captureTranscriptPolicyChanged = "capture_transcript_policy_changed"
    }
}
