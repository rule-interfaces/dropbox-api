import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackLinkViewed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackLinkViewed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackLinkViewed
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackLinkViewed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackLinkViewed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackLinkViewed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkViewed = "send_and_track_link_viewed"
    }
}
