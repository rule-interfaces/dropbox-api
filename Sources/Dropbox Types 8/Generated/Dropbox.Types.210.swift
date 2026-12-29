import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorPropertiesError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorPropertiesError.Tag
        public var propertiesError: Dropbox.FilePropertiesInvalidPropertyGroupError

        public init(propertiesError: Dropbox.FilePropertiesInvalidPropertyGroupError) {
            self.propertiesError = propertiesError
            self.tag = .propertiesError
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorPropertiesError.Tag, propertiesError: Dropbox.FilePropertiesInvalidPropertyGroupError) {
            self.tag = tag
            self.propertiesError = propertiesError
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorPropertiesError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorPropertiesError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case propertiesError = "properties_error"
    }
}
