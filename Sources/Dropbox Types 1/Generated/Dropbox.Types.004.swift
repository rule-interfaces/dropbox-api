public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleApiHttpBody: Hashable, Sendable, JSON.Coded {
        public var contentType: String?
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        public var extensions: [JSON]?

        public init(contentType: String? = nil, data: IETF.RFC.`4648`.Base64.Bytes? = nil, extensions: [JSON]? = nil) {
            self.contentType = contentType
            self.data = data
            self.extensions = extensions
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesAddTemplateResult: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesListTemplateResult: Hashable, Sendable, JSON.Coded {
        public var templateIds: [String]

        public init(templateIds: [String]) {
            self.templateIds = templateIds
        }
    }
}
