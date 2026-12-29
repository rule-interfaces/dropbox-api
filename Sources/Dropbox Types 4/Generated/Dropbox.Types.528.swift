import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogResellerSupportPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogResellerSupportPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogResellerSupportPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogResellerSupportPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogResellerSupportPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogRewindPolicyAdminsOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogRewindPolicyAdminsOnly.Tag

        public init() {
            self.tag = .adminsOnly
        }

        private init(tag: Dropbox.TeamLogRewindPolicyAdminsOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogRewindPolicyAdminsOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogRewindPolicyAdminsOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminsOnly = "admins_only"
    }
}
