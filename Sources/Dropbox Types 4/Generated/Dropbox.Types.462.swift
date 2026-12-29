import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayLinkAccessNoLoginRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayLinkAccessNoLoginRequired.Tag

        public init() {
            self.tag = .noLoginRequired
        }

        private init(tag: Dropbox.TeamLogReplayLinkAccessNoLoginRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayLinkAccessNoLoginRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayLinkAccessNoLoginRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noLoginRequired = "no_login_required"
    }
}
