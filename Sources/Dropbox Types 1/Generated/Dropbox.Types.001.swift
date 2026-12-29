public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAccountPhotoGetArg: Hashable, Sendable, JSON.Coded {
        public var circleCrop: Bool
        public var dbxAccountId: String
        public var expectAccountPhoto: Bool
        public var size: String

        public init(circleCrop: Bool, dbxAccountId: String, expectAccountPhoto: Bool, size: String) {
            self.circleCrop = circleCrop
            self.dbxAccountId = dbxAccountId
            self.expectAccountPhoto = expectAccountPhoto
            self.size = size
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAccountPhotoGetResult: Hashable, Sendable, JSON.Coded {
        public var contentType: String

        public init(contentType: String) {
            self.contentType = contentType
        }
    }
}
