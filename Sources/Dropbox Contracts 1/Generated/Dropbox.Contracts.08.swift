public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileProperties: FileProperties.Interface, Sendable {
        public protocol Interface {
            var properties: DropboxContracts1.FileProperties.Properties { get }
            var templates: DropboxContracts1.FileProperties.Templates { get }
        }
    }
}

extension DropboxContracts1.FileProperties: HTTP.Interface {}
