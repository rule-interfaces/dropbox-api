import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendAndTrackLinkUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated.Tag

        public init() {
            self.tag = .sendAndTrackLinkUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkUpdated = "send_and_track_link_updated"
    }
}
