import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperFolderChangeSubscriptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails.Tag
        public var eventUuid: String
        public var newSubscriptionLevel: String
        public var previousSubscriptionLevel: String?

        public init(eventUuid: String, newSubscriptionLevel: String, previousSubscriptionLevel: String? = nil) {
            self.eventUuid = eventUuid
            self.newSubscriptionLevel = newSubscriptionLevel
            self.previousSubscriptionLevel = previousSubscriptionLevel
            self.tag = .paperFolderChangeSubscriptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails.Tag, eventUuid: String, newSubscriptionLevel: String, previousSubscriptionLevel: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.newSubscriptionLevel = newSubscriptionLevel
            self.previousSubscriptionLevel = previousSubscriptionLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperFolderChangeSubscriptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderChangeSubscriptionDetails = "paper_folder_change_subscription_details"
    }
}
