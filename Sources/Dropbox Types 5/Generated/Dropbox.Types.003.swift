public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyGroupUpdate: Hashable, Sendable, JSON.Coded {
        public var templateId: String
        public var addOrUpdateFields: [Dropbox.FilePropertiesPropertyField]?
        public var removeFields: [String]?

        public init(templateId: String, addOrUpdateFields: [Dropbox.FilePropertiesPropertyField]? = nil, removeFields: [String]? = nil) {
            self.templateId = templateId
            self.addOrUpdateFields = addOrUpdateFields
            self.removeFields = removeFields
        }
    }
}
