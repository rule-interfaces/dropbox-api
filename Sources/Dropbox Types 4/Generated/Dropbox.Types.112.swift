import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackFileRenamed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackFileRenamed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackFileRenamed
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackFileRenamed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileRenamed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileRenamed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileRenamed = "send_and_track_file_renamed"
    }
}
