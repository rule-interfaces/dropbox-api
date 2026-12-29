import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy
        public var previousValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy

        public init(newValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy, previousValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .mediaHubAddingPeoplePolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy,
            previousValue: Dropbox.TeamLogMediaHubAddingPeoplePolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubAddingPeoplePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubAddingPeoplePolicyChangedDetails = "media_hub_adding_people_policy_changed_details"
    }
}
