import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCollectionShare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCollectionShare.Tag

        public init() {
            self.tag = .collectionShare
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCollectionShare.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCollectionShare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCollectionShare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collectionShare = "collection_share"
    }
}
