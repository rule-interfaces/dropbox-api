import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilePropertiesInvalidPropertyGroupErrorTemplateNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound.Tag
        public var templateNotFound: String?

        public init(templateNotFound: String? = nil) {
            self.templateNotFound = templateNotFound
            self.tag = .templateNotFound
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound.Tag, templateNotFound: String?) {
            self.tag = tag
            self.templateNotFound = templateNotFound
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case templateNotFound = "template_not_found"
    }
}
