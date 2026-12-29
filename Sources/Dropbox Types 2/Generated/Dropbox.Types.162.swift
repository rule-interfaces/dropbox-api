import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLogout: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLogout.Tag

        public init() {
            self.tag = .logout
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLogout.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLogout.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLogout {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logout
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAddonAssigned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAddonAssigned.Tag

        public init() {
            self.tag = .addonAssigned
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAddonAssigned.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAddonAssigned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAddonAssigned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addonAssigned = "addon_assigned"
    }
}
