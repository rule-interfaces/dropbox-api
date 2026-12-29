public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyGroup: Hashable, Sendable, JSON.Coded {
        public var fields: [Dropbox.FilePropertiesPropertyField]
        public var templateId: String

        public init(fields: [Dropbox.FilePropertiesPropertyField], templateId: String) {
            self.fields = fields
            self.templateId = templateId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertiesSearchQuery: Hashable, Sendable, JSON.Coded {
        public var mode: Dropbox.FilePropertiesPropertiesSearchModeFieldName
        public var query: String
        public var logicalOperator: Dropbox.FilePropertiesLogicalOperatorOrOperator?

        public init(mode: Dropbox.FilePropertiesPropertiesSearchModeFieldName, query: String, logicalOperator: Dropbox.FilePropertiesLogicalOperatorOrOperator? = nil) {
            self.mode = mode
            self.query = query
            self.logicalOperator = logicalOperator
        }
    }
}
