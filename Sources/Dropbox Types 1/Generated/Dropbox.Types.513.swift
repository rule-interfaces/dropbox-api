import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogBackupStatusDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogBackupStatusDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogBackupStatusDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogBackupStatusDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogBackupStatusDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogBackupStatusEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogBackupStatusEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogBackupStatusEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogBackupStatusEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogBackupStatusEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
