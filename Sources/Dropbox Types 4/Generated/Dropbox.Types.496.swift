import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogInviteAcceptanceEmailPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogInviteAcceptanceEmailPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogInviteAcceptanceEmailPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogInviteAcceptanceEmailPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogInviteAcceptanceEmailPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubAddingPeoplePolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubAddingPeoplePolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}
