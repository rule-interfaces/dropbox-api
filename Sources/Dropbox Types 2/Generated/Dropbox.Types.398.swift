import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperExternalViewAllowDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .paperExternalViewAllowDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperExternalViewAllowDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperExternalViewAllowDetails = "paper_external_view_allow_details"
    }
}
