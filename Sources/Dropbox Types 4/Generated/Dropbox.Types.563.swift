import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamSelectiveSyncPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamSelectiveSyncPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogTeamSelectiveSyncPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamSelectiveSyncPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamSelectiveSyncPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTopLevelContentPolicyAdminsOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTopLevelContentPolicyAdminsOnly.Tag

        public init() {
            self.tag = .adminsOnly
        }

        private init(tag: Dropbox.TeamLogTopLevelContentPolicyAdminsOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTopLevelContentPolicyAdminsOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTopLevelContentPolicyAdminsOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminsOnly = "admins_only"
    }
}
