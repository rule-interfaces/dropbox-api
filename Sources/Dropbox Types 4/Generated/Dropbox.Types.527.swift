import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplaySharingPolicyTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplaySharingPolicyTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.TeamLogReplaySharingPolicyTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplaySharingPolicyTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplaySharingPolicyTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogResellerSupportPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogResellerSupportPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogResellerSupportPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogResellerSupportPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogResellerSupportPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
