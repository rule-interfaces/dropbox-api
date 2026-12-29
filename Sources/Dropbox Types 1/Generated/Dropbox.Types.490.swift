import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAppLogInfoTeamLinkedApp: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAppLogInfoTeamLinkedApp.Tag
        public var appId: String?
        public var displayName: String?

        public init(appId: String? = nil, displayName: String? = nil) {
            self.appId = appId
            self.displayName = displayName
            self.tag = .teamLinkedApp
        }

        private init(tag: Dropbox.TeamLogAppLogInfoTeamLinkedApp.Tag, appId: String?, displayName: String?) {
            self.tag = tag
            self.appId = appId
            self.displayName = displayName
        }
    }
}

extension Dropbox.TeamLogAppLogInfoTeamLinkedApp.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAppLogInfoTeamLinkedApp {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamLinkedApp = "team_linked_app"
    }
}
