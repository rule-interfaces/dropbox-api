import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAddonRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAddonRemoved.Tag

        public init() {
            self.tag = .addonRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAddonRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAddonRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAddonRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addonRemoved = "addon_removed"
    }
}
