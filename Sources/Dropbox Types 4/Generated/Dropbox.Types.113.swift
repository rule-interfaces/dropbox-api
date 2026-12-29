import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackFileUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackFileUpdated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackFileUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackFileUpdated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackFileUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileUpdated = "send_and_track_file_updated"
    }
}
