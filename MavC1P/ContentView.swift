import SwiftUI
import PhotosUI
import SwiftData

struct ContentView: View {
    
    @Query private var profiles: [ProfileModel]
    @Environment(\.modelContext) private var modelContext
    
    @State private var nickname: String = ""
    @State var selectedColor: Color = .blue
    @State var selectedImage: UIImage? = nil
    @State private var presenter: ColorPickerPresenter? = nil
    @State private var showImagePicker = false
    @State private var pickerItem: PhotosPickerItem? = nil
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .frame(width: 370, height: 260)
                            .foregroundStyle(selectedColor)
                            .onTapGesture {
                                let p = ColorPickerPresenter(
                                    currentColor: UIColor(selectedColor)
                                ) { newColor in
                                    selectedColor = newColor
                                }
                                presenter = p
                                p.present()
                            }
                        
                        
                        if let image = selectedImage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 160, height: 160)
                                .onTapGesture {
                                    showImagePicker = true
                                }
                        } else {
                            Button {
                                showImagePicker = true
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.white.opacity(0.25))
                                        .frame(width: 80, height: 80)
                                    Image(systemName: "plus")
                                        .font(.system(size: 30, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                    }
                    .padding(.bottom, 110)
                    .sheet(isPresented: $showImagePicker) {
                        ImagePickerSheet(
                            selectedImage: $selectedImage,
                            pickerItem: $pickerItem,
                            isPresented: $showImagePicker
                        )
                    }
                    
                    ZStack {
                        Capsule()
                            .frame(width: 300, height: 100)
                            .glassEffect(.clear.interactive(), in: .rect(cornerRadius: 50))
                            .scaledToFit()
                        
                        TextField("Nickname", text: $nickname)
                            .frame(width: 180, height: 100)
                            .font(.system(size: 35, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.white)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.bottom, 140)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button { } label: {
                        Image(systemName: "book.badge.plus")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { } label: {
                        Image(systemName: "safari")
                    }
                }
            }
            .onAppear {
                if let profile = profiles.first {
                    nickname = profile.nickname
                    selectedColor = Color.fromHex(profile.colorHex)
                    if let data = profile.imageData {
                        selectedImage = UIImage(data: data)
                    } else if let name = profile.imageName {
                        selectedImage = UIImage(named: name)
                    }
                }
            }
        }
        .onChange(of: nickname) { saveProfile() }
        .onChange(of: selectedColor) { saveProfile() }
        .onChange(of: selectedImage) { saveProfile() }
    }
    private func saveProfile() {
        if let profile = profiles.first {

            profile.nickname = nickname
            profile.colorHex = selectedColor.toHex()
            profile.imageData = selectedImage?.jpegData(compressionQuality: 0.8)
        } else {
            
            let newProfile = ProfileModel(
                nickname: nickname,
                colorHex: selectedColor.toHex(),
                imageData: selectedImage?.jpegData(compressionQuality: 0.8)
            )
            modelContext.insert(newProfile)
        }
    }
}

#Preview {
    ContentView()
}
// 매부릭 바보
