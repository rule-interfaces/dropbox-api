import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogCaptureTranscriptPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogCaptureTranscriptPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogCaptureTranscriptPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogCaptureTranscriptPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogCaptureTranscriptPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogCaptureTranscriptPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogCaptureTranscriptPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogCaptureTranscriptPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogCaptureTranscriptPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogCaptureTranscriptPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
