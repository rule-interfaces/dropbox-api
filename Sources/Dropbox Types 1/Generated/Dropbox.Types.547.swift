import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogComputerBackupPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogComputerBackupPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogComputerBackupPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogComputerBackupPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogComputerBackupPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContentDeletionProtectionPolicyOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContentDeletionProtectionPolicyOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamLogContentDeletionProtectionPolicyOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}
