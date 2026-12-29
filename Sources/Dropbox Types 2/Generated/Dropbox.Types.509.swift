import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseFileViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseFileViewDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .showcaseFileViewDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseFileViewDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseFileViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseFileViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileViewDetails = "showcase_file_view_details"
    }
}
