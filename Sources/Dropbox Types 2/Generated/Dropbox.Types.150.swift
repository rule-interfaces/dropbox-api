import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupDescriptionUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated.Tag

        public init() {
            self.tag = .groupDescriptionUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupDescriptionUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDescriptionUpdated = "group_description_updated"
    }
}
