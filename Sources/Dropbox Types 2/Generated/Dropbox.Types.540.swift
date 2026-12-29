import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRetrieveFrozenFileDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails.Tag
        public var destAssetIndex: UInt64
        public var parentAssetIndex: UInt64
        public var srcAssetIndex: UInt64

        public init(destAssetIndex: UInt64, parentAssetIndex: UInt64, srcAssetIndex: UInt64) {
            self.destAssetIndex = destAssetIndex
            self.parentAssetIndex = parentAssetIndex
            self.srcAssetIndex = srcAssetIndex
            self.tag = .retrieveFrozenFileDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails.Tag, destAssetIndex: UInt64, parentAssetIndex: UInt64, srcAssetIndex: UInt64) {
            self.tag = tag
            self.destAssetIndex = destAssetIndex
            self.parentAssetIndex = parentAssetIndex
            self.srcAssetIndex = srcAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRetrieveFrozenFileDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retrieveFrozenFileDetails = "retrieve_frozen_file_details"
    }
}
