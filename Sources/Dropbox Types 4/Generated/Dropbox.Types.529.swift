import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogRewindPolicyEveryone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogRewindPolicyEveryone.Tag

        public init() {
            self.tag = .everyone
        }

        private init(tag: Dropbox.TeamLogRewindPolicyEveryone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogRewindPolicyEveryone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogRewindPolicyEveryone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case everyone
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSendAndTrackPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSendAndTrackPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogSendAndTrackPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSendAndTrackPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSendAndTrackPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
