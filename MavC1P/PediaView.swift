import SwiftUI

enum CellType {
    case photo(String)
    case symbol(String, Color)
}


struct PediaView: View {
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    let items: [CellType] = [
        .photo("해적선2"),
        .photo("해적선2"),
        .photo("해적선2"),
        .photo("해적선2"),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        .symbol("questionmark", .black),
        
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(items.indices, id: \.self) { index in
                    cellView(for: items[index])
                }
            }
            .padding()
        }
    }
}

@ViewBuilder

func cellView(for item: CellType) -> some View {
    switch item {
    case .photo(let name):
        Image(name)
            .resizable()
            .scaledToFill()
            .aspectRatio(1, contentMode: .fit)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        
    case .symbol(let name, let color):
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(color.opacity(0.15))
                .aspectRatio(1, contentMode: .fit)
            Image(systemName: name)
                .font(.system(size: 36))
                .foregroundStyle(color)
        }
    }
}


#Preview {
    PediaView()
}

