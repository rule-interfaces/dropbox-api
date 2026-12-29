import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackFileAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackFileAdded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackFileAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackFileAdded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileAdded = "send_and_track_file_added"
    }
}
