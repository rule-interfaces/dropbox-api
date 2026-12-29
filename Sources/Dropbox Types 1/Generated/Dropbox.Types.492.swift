import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAppLogInfoUserOrTeamLinkedApp: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp.Tag
        public var appId: String?
        public var displayName: String?

        public init(appId: String? = nil, displayName: String? = nil) {
            self.appId = appId
            self.displayName = displayName
            self.tag = .userOrTeamLinkedApp
        }

        private init(tag: Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp.Tag, appId: String?, displayName: String?) {
            self.tag = tag
            self.appId = appId
            self.displayName = displayName
        }
    }
}

extension Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userOrTeamLinkedApp = "user_or_team_linked_app"
    }
}
