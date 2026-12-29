import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubAddingPeoplePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubAddingPeoplePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubAddingPeoplePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubAddingPeoplePolicyChanged = "media_hub_adding_people_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubDownloadPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubDownloadPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubDownloadPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubDownloadPolicyChanged = "media_hub_download_policy_changed"
    }
}
