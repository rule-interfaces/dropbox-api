import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogReplayAddingPeoplePolicy
        public var previousValue: Dropbox.TeamLogReplayAddingPeoplePolicy

        public init(newValue: Dropbox.TeamLogReplayAddingPeoplePolicy, previousValue: Dropbox.TeamLogReplayAddingPeoplePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .replayAddingPeoplePolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogReplayAddingPeoplePolicy,
            previousValue: Dropbox.TeamLogReplayAddingPeoplePolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayAddingPeoplePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayAddingPeoplePolicyChangedDetails = "replay_adding_people_policy_changed_details"
    }
}
