import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendAndTrackLinkViewed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed.Tag

        public init() {
            self.tag = .sendAndTrackLinkViewed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkViewed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkViewed = "send_and_track_link_viewed"
    }
}
