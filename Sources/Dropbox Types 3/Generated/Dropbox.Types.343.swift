import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamProfileRemoveLogo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo.Tag

        public init() {
            self.tag = .teamProfileRemoveLogo
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamProfileRemoveLogo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamProfileRemoveLogo = "team_profile_remove_logo"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasskeyAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasskeyAdd.Tag

        public init() {
            self.tag = .passkeyAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasskeyAdd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasskeyAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasskeyAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyAdd = "passkey_add"
    }
}
