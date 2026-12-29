import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogGroupJoinPolicyOpen: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogGroupJoinPolicyOpen.Tag

        public init() {
            self.tag = .open
        }

        private init(tag: Dropbox.TeamLogGroupJoinPolicyOpen.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogGroupJoinPolicyOpen.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogGroupJoinPolicyOpen {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case open
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogGroupJoinPolicyRequestToJoin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogGroupJoinPolicyRequestToJoin.Tag

        public init() {
            self.tag = .requestToJoin
        }

        private init(tag: Dropbox.TeamLogGroupJoinPolicyRequestToJoin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogGroupJoinPolicyRequestToJoin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogGroupJoinPolicyRequestToJoin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestToJoin = "request_to_join"
    }
}
