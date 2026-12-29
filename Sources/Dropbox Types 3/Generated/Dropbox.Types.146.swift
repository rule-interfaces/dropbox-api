import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendAndTrackLinkCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated.Tag

        public init() {
            self.tag = .sendAndTrackLinkCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackLinkCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkCreated = "send_and_track_link_created"
    }
}
