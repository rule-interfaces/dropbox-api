public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchV2: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesMetadataV2
        public var highlightSpans: [Dropbox.FilesHighlightSpan]?
        public var matchType: Dropbox.FilesSearchMatchTypeV2?

        public init(metadata: Dropbox.FilesMetadataV2, highlightSpans: [Dropbox.FilesHighlightSpan]? = nil, matchType: Dropbox.FilesSearchMatchTypeV2? = nil) {
            self.metadata = metadata
            self.highlightSpans = highlightSpans
            self.matchType = matchType
        }
    }
}
