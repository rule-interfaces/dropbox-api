import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGoogleSsoChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGoogleSsoChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .googleSsoChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeGoogleSsoChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGoogleSsoChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGoogleSsoChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleSsoChangePolicy = "google_sso_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupUserManagementChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupUserManagementChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupUserManagementChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUserManagementChangePolicy = "group_user_management_change_policy"
    }
}
