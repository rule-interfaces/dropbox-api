public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogGetTeamEventsArg: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var category: Dropbox.TeamLogEventCategoryRequest?
        public var eventType: Dropbox.TeamLogEventTypeArg?
        public var limit: UInt32?
        public var time: Dropbox.TeamCommonTimeRange?

        public init(
            accountId: String? = nil,
            category: Dropbox.TeamLogEventCategoryRequest? = nil,
            eventType: Dropbox.TeamLogEventTypeArg? = nil,
            limit: UInt32? = nil,
            time: Dropbox.TeamCommonTimeRange? = nil
        ) {
            self.accountId = accountId
            self.category = category
            self.eventType = eventType
            self.limit = limit
            self.time = time
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeaturesGetValuesBatchResult: Hashable, Sendable, JSON.Coded {
        public var values: [Dropbox.UsersUserFeatureValue]

        public init(values: [Dropbox.UsersUserFeatureValue]) {
            self.values = values
        }
    }
}
