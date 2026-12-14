import Foundation

extension ArtworkCandidate {
    /// Research links and unverified rights claims are not display assets.
    /// Never even request a placeholder URL from the reader's device.
    var approvedImageURL: URL? {
        guard status == "cleared",
              let url = URL(string: sourceUrl),
              url.scheme?.lowercased() == "https",
              let host = url.host, !host.isEmpty,
              url.user == nil, url.password == nil,
              ["jpg", "jpeg", "png", "webp", "heic"].contains(url.pathExtension.lowercased())
        else { return nil }
        return url
    }
}
