public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesThumbnailArg: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var excludeMediaInfo: Bool?
        public var format: Dropbox.FilesThumbnailFormat?
        public var mode: Dropbox.FilesThumbnailMode?
        public var size: Dropbox.FilesThumbnailSize?

        public init(path: String, excludeMediaInfo: Bool? = nil, format: Dropbox.FilesThumbnailFormat? = nil, mode: Dropbox.FilesThumbnailMode? = nil, size: Dropbox.FilesThumbnailSize? = nil) {
            self.path = path
            self.excludeMediaInfo = excludeMediaInfo
            self.format = format
            self.mode = mode
            self.size = size
        }
    }
}
