import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoApp: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoApp.Tag
        public var app: Dropbox.TeamLogAppLogInfo

        public init(app: Dropbox.TeamLogAppLogInfo) {
            self.app = app
            self.tag = .app
        }

        private init(tag: Dropbox.TeamLogActorLogInfoApp.Tag, app: Dropbox.TeamLogAppLogInfo) {
            self.tag = tag
            self.app = app
        }
    }
}

extension Dropbox.TeamLogActorLogInfoApp.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoApp {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}
