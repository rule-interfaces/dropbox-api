import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogCaptureTeamSpacePolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogCaptureTeamSpacePolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogCaptureTeamSpacePolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogCaptureTeamSpacePolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogCaptureTeamSpacePolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogCaptureTeamSpacePolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogCaptureTeamSpacePolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogCaptureTeamSpacePolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogCaptureTeamSpacePolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogCaptureTeamSpacePolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
