//
//  VehicleImageView.swift
//  SimpleAssessment
//
//  Created by Jo on 12/6/26.
//


import SwiftUI
import Kingfisher
struct VehicleImageView: View {

    let imageURL: String?
    var size: CGFloat = 80
    var cornerRadius: CGFloat = 12

    var body: some View {
        CachedAsyncImage(url: URL(string: imageURL ?? "")) {
            placeholderImage
        }
        .frame(width: size, height: size)
        .cardStyle(
            backgroundColor: Color(uiColor: .secondarySystemBackground),
            strokeColor: .clear,
            shadowColor: .clear,
            shadowRadius: 0
        )
    }
    

    private var placeholderImage: some View {
        Image(systemName: AppConstant.SystemImages.moped)
            .resizable()
            .scaledToFit()
            .foregroundStyle(.gray)
            .padding(15)
            .frame(width: size, height: size)
    }
}


#Preview {
    VehiclesListView()
}
