//
//  ImageLoadState.swift
//  SimpleAssessment
//
//  Created by Jo on 12/7/26.
//


import SwiftUI
import Kingfisher
private enum ImageLoadState {
    case loading
    case success
    case failure
}


public struct CachedAsyncImage<Placeholder: View>: View {

    private let url: URL?
    private let cacheKey: String?
    private let placeholder: Placeholder

    @State private var loadState: ImageLoadState = .loading
    let onSuccess: (() -> Void)?

       // existing init
       public init(
           url: URL?,
           cacheKey: String? = nil,
           onSuccess: (() -> Void)? = nil,
           @ViewBuilder placeholder: () -> Placeholder
       ) {
           self.url = url
           self.cacheKey = cacheKey
           self.onSuccess = onSuccess
           self.placeholder = placeholder()
       }

    public var body: some View {
        ZStack {

            // ✅ Always render KFImage
            KFImage
                .resource(resource)
                .onSuccess { _ in
                    withAnimation(.easeOut(duration: 0.25)) {
                        loadState = .success
                        onSuccess?()
                    }
                }
                .onFailure { _ in
                    loadState = .failure
                }
                .resizable()
                .scaledToFill()
                .opacity(loadState == .success ? 1 : 0) // hide until success
                .frame(maxWidth: .infinity,maxHeight: .infinity)
            // 🔄 Loading state
            if loadState == .loading {
                ShimmerView()
                    .clipShape(
                        RoundedRectangle(cornerRadius: 12)
                    )
            }

            // ❌ Failure state
            if loadState == .failure {
                placeholder
            }
        }
        .clipped()
    }

    private var resource: Resource? {
        guard let url else { return nil }
        return KF.ImageResource(
            downloadURL: url,
            cacheKey: cacheKey ?? url.absoluteString
        )
    }
}
