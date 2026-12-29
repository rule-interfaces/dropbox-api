import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminConsoleAppPermissionDefaultForListedApps: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps.Tag

        public init() {
            self.tag = .defaultForListedApps
        }

        private init(tag: Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultForListedApps = "default_for_listed_apps"
    }
}
