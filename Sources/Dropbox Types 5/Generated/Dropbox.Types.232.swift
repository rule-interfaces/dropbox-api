public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMediaMetadataPhoto: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMediaMetadataPhoto.Tag
        public var dimensions: Dropbox.FilesDimensions?
        public var location: Dropbox.FilesGpsCoordinates?
        public var timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(dimensions: Dropbox.FilesDimensions? = nil, location: Dropbox.FilesGpsCoordinates? = nil, timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.dimensions = dimensions
            self.location = location
            self.timeTaken = timeTaken
            self.tag = .photo
        }

        private init(tag: Dropbox.FilesMediaMetadataPhoto.Tag, dimensions: Dropbox.FilesDimensions?, location: Dropbox.FilesGpsCoordinates?, timeTaken: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.dimensions = dimensions
            self.location = location
            self.timeTaken = timeTaken
        }
    }
}

extension Dropbox.FilesMediaMetadataPhoto.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMediaMetadataPhoto {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case photo
    }
}
