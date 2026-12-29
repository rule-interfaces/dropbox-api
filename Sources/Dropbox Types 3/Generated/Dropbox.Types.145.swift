import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendAndTrackFileUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated.Tag

        public init() {
            self.tag = .sendAndTrackFileUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackFileUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileUpdated = "send_and_track_file_updated"
    }
}
