import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseRenamedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseRenamedDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .showcaseRenamedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseRenamedDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseRenamedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseRenamedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseRenamedDetails = "showcase_renamed_details"
    }
}
