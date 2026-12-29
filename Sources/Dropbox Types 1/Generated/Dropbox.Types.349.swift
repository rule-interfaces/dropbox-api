import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCollectionShareDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCollectionShareDetails.Tag
        public var albumName: String

        public init(albumName: String) {
            self.albumName = albumName
            self.tag = .collectionShareDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsCollectionShareDetails.Tag, albumName: String) {
            self.tag = tag
            self.albumName = albumName
        }
    }
}

extension Dropbox.TeamLogEventDetailsCollectionShareDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCollectionShareDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collectionShareDetails = "collection_share_details"
    }
}
