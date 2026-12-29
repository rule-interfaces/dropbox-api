import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPreviewsAiPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPreviewsAiPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogPreviewsAiPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPreviewsAiPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPreviewsAiPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayAddingPeoplePolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayAddingPeoplePolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.TeamLogReplayAddingPeoplePolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayAddingPeoplePolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}
