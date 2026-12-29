import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackLinkDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackLinkDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackLinkDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkDeleted = "send_and_track_link_deleted"
    }
}
