import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseRemoveMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .showcaseRemoveMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseRemoveMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseRemoveMemberDetails = "showcase_remove_member_details"
    }
}
