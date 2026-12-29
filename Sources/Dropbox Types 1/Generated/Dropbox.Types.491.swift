import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAppLogInfoUserLinkedApp: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAppLogInfoUserLinkedApp.Tag
        public var appId: String?
        public var displayName: String?

        public init(appId: String? = nil, displayName: String? = nil) {
            self.appId = appId
            self.displayName = displayName
            self.tag = .userLinkedApp
        }

        private init(tag: Dropbox.TeamLogAppLogInfoUserLinkedApp.Tag, appId: String?, displayName: String?) {
            self.tag = tag
            self.appId = appId
            self.displayName = displayName
        }
    }
}

extension Dropbox.TeamLogAppLogInfoUserLinkedApp.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAppLogInfoUserLinkedApp {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userLinkedApp = "user_linked_app"
    }
}
