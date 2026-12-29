import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAddonAssigned: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAddonAssigned.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .addonAssigned
        }

        private init(tag: Dropbox.TeamLogEventTypeAddonAssigned.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAddonAssigned.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAddonAssigned {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addonAssigned = "addon_assigned"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAddonRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAddonRemoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .addonRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeAddonRemoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAddonRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAddonRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addonRemoved = "addon_removed"
    }
}
