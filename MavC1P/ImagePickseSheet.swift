//
//  ImagePickseSheet.swift
//  MavC1P
//
//  Created by 백인하 on 4/15/26.
//

import SwiftUI
import PhotosUI

// ⚠️ presetImages 배열: 에셋 이름과 정확히 일치해야 함
private let presetImages = ["심볼1", "심볼2", "심볼3", "심볼4", "심볼5"]

struct ImagePickerSheet: View {
    @Binding var selectedImage: UIImage?
    @Binding var pickerItem: PhotosPickerItem?
    @Binding var isPresented: Bool
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("이미지 선택")
                .font(.headline)
                .padding(.top, 20)
            
            LazyVGrid(columns: columns, spacing: 12) {
                // 프리셋 이미지
                ForEach(presetImages, id: \.self) { imageName in
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 90, height: 90)
                        .clipShape(RoundedRectangle(cornerRadius: 25))
                        .onTapGesture {
                            selectedImage = UIImage(named: imageName)
                            isPresented = false  // ✅ 선택하면 시트 닫힘
                        }
                }
                
                // 포토피커 버튼
                PhotosPicker(selection: $pickerItem, matching: .images) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 90, height: 90)
                        Image(systemName: "photo.badge.plus")
                            .font(.system(size: 28))
                            .foregroundStyle(.gray)
                    }
                }
                .onChange(of: pickerItem) { _, newItem in
                    Task {
                        if let data = try? await newItem?.loadTransferable(type: Data.self) {
                            selectedImage = UIImage(data: data)
                            isPresented = false  // ✅ 선택하면 시트 닫힘
                        }
                    }
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .background(Color(UIColor.systemBackground))
    }
        
}


/// 지우장
extension UIImage: @retroactive Transferable {
    public static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(importedContentType: .image) { data in
            guard let image = UIImage(data: data) else {
                throw TransferError.importFailed
            }
            return image
        }
    }
    
    enum TransferError: Error {
        case importFailed
    }
}
