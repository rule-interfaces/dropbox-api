import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGpsCoordinates: Hashable, Sendable, JSON.Coded {
        public var latitude: Double
        public var longitude: Double

        public init(latitude: Double, longitude: Double) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilesLookupErrorMalformedPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorMalformedPath.Tag
        public var malformedPath: String?

        public init(malformedPath: String? = nil) {
            self.malformedPath = malformedPath
            self.tag = .malformedPath
        }

        private init(tag: Dropbox.FilesLookupErrorMalformedPath.Tag, malformedPath: String?) {
            self.tag = tag
            self.malformedPath = malformedPath
        }
    }
}

extension Dropbox.FilesLookupErrorMalformedPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorMalformedPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case malformedPath = "malformed_path"
    }
}
