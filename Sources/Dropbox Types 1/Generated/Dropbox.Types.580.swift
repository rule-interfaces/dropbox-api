import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate.Tag

        public init() {
            self.tag = .doesNotFitTemplate
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doesNotFitTemplate = "does_not_fit_template"
    }
}
