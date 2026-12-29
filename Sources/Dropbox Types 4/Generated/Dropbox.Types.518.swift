import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDesktopPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDesktopPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogPaperDesktopPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDesktopPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDesktopPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDesktopPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDesktopPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogPaperDesktopPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDesktopPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDesktopPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
