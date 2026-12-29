public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailV2Arg: Hashable, Sendable, JSON.Coded {
        public var resource: Dropbox.FilesPathOrLink
        public var excludeMediaInfo: Bool?
        public var format: Dropbox.FilesThumbnailFormat?
        public var mode: Dropbox.FilesThumbnailMode?
        public var preserveTransparency: Bool?
        public var size: Dropbox.FilesThumbnailSize?

        public init(
            resource: Dropbox.FilesPathOrLink,
            excludeMediaInfo: Bool? = nil,
            format: Dropbox.FilesThumbnailFormat? = nil,
            mode: Dropbox.FilesThumbnailMode? = nil,
            preserveTransparency: Bool? = nil,
            size: Dropbox.FilesThumbnailSize? = nil
        ) {
            self.resource = resource
            self.excludeMediaInfo = excludeMediaInfo
            self.format = format
            self.mode = mode
            self.preserveTransparency = preserveTransparency
            self.size = size
        }
    }
}
