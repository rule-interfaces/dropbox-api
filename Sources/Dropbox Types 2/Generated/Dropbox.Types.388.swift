import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocOwnershipChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails.Tag
        public var eventUuid: String
        public var newOwnerUserId: String
        public var oldOwnerUserId: String?

        public init(eventUuid: String, newOwnerUserId: String, oldOwnerUserId: String? = nil) {
            self.eventUuid = eventUuid
            self.newOwnerUserId = newOwnerUserId
            self.oldOwnerUserId = oldOwnerUserId
            self.tag = .paperDocOwnershipChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails.Tag, eventUuid: String, newOwnerUserId: String, oldOwnerUserId: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.newOwnerUserId = newOwnerUserId
            self.oldOwnerUserId = oldOwnerUserId
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocOwnershipChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocOwnershipChangedDetails = "paper_doc_ownership_changed_details"
    }
}
