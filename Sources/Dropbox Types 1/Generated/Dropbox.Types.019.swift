public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamListTeamDevicesArg: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var includeDesktopClients: Bool?
        public var includeMobileClients: Bool?
        public var includeWebSessions: Bool?

        public init(cursor: String? = nil, includeDesktopClients: Bool? = nil, includeMobileClients: Bool? = nil, includeWebSessions: Bool? = nil) {
            self.cursor = cursor
            self.includeDesktopClients = includeDesktopClients
            self.includeMobileClients = includeMobileClients
            self.includeWebSessions = includeWebSessions
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsListArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}
