import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayLinkAccessAnyoneLoggedIn: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn.Tag

        public init() {
            self.tag = .anyoneLoggedIn
        }

        private init(tag: Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayLinkAccessAnyoneLoggedIn {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyoneLoggedIn = "anyone_logged_in"
    }
}
