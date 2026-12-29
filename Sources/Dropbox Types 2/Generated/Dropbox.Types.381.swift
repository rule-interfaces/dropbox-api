import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocChangeSubscriptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails.Tag
        public var eventUuid: String
        public var newSubscriptionLevel: String
        public var previousSubscriptionLevel: String?

        public init(eventUuid: String, newSubscriptionLevel: String, previousSubscriptionLevel: String? = nil) {
            self.eventUuid = eventUuid
            self.newSubscriptionLevel = newSubscriptionLevel
            self.previousSubscriptionLevel = previousSubscriptionLevel
            self.tag = .paperDocChangeSubscriptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails.Tag, eventUuid: String, newSubscriptionLevel: String, previousSubscriptionLevel: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.newSubscriptionLevel = newSubscriptionLevel
            self.previousSubscriptionLevel = previousSubscriptionLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeSubscriptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeSubscriptionDetails = "paper_doc_change_subscription_details"
    }
}
