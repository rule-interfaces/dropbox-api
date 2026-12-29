import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgObjectLabelRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgObjectLabelRemoved.Tag

        public init() {
            self.tag = .objectLabelRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeArgObjectLabelRemoved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelRemoved = "object_label_removed"
    }
}
