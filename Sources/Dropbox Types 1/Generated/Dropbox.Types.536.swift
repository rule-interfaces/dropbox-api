import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps.Tag

        public init() {
            self.tag = .defaultForUnlistedApps
        }

        private init(tag: Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultForUnlistedApps = "default_for_unlisted_apps"
    }
}
