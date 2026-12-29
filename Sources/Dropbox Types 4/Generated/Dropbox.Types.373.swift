import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodWebSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodWebSession.Tag

        public init() {
            self.tag = .webSession
        }

        private init(tag: Dropbox.TeamLogLoginMethodWebSession.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodWebSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodWebSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSession = "web_session"
    }
}
