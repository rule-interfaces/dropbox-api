import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgObjectLabelAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgObjectLabelAdded.Tag

        public init() {
            self.tag = .objectLabelAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeArgObjectLabelAdded.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelAdded = "object_label_added"
    }
}
