public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMediaMetadataVideo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMediaMetadataVideo.Tag
        public var dimensions: Dropbox.FilesDimensions?
        public var location: Dropbox.FilesGpsCoordinates?
        public var timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: UInt64?

        public init(dimensions: Dropbox.FilesDimensions? = nil, location: Dropbox.FilesGpsCoordinates? = nil, timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, duration: UInt64? = nil) {
            self.dimensions = dimensions
            self.location = location
            self.timeTaken = timeTaken
            self.duration = duration
            self.tag = .video
        }

        private init(
            tag: Dropbox.FilesMediaMetadataVideo.Tag,
            dimensions: Dropbox.FilesDimensions?,
            location: Dropbox.FilesGpsCoordinates?,
            timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            duration: UInt64?
        ) {
            self.tag = tag
            self.dimensions = dimensions
            self.location = location
            self.timeTaken = timeTaken
            self.duration = duration
        }
    }
}

extension Dropbox.FilesMediaMetadataVideo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMediaMetadataVideo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}
