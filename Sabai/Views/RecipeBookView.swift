import SwiftUI

struct RecipeBookView: View {
    /// Bound rather than local so the reader's page survives the view rebuild
    /// that happens when a new patient arrives. Owning it here would silently
    /// snap the book back to the first remedy mid-consultation.
    @Binding var pageIndex: Int
    let width: CGFloat

    private var recipe: Recipe {
        allRecipes[min(max(pageIndex, 0), allRecipes.count - 1)]
    }

    @ScaledMetric(relativeTo: .caption) private var textScale: CGFloat = 1

    private var scale: CGFloat { width / 330 }
    private var bodyFont: CGFloat { max(10, 12 * scale) * textScale }
    private var labelFont: CGFloat { max(9, 11 * scale) * textScale }

    private let paper = Palette.parchment
    private let ink = Palette.ink
    private let cover = Palette.woodDark

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 0) {
                symptomsPage
                spine
                sequencePage
            }
            .frame(height: 210 * scale * textScale)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            pageDots
        }
        .padding(10 * scale)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(cover)
                .shadow(color: .black.opacity(0.35), radius: 10, y: 4)
        )
        .frame(width: width)
    }

    private var symptomsPage: some View {
        VStack(alignment: .leading, spacing: 6 * scale) {
            Text("Symptoms")
                .font(.system(size: labelFont).bold())
                .foregroundStyle(ink.opacity(0.55))

            Text(recipe.label)
                .font(.system(size: 19 * scale * textScale).bold())
                .foregroundStyle(ink)
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            VStack(alignment: .leading, spacing: 5 * scale) {
                ForEach(recipe.clues, id: \.self) { clueID in
                    HStack(alignment: .top, spacing: 4) {
                        Text("•").foregroundStyle(ink.opacity(0.5))
                        Text(cluesByID[clueID]?.bookText ?? clueID)
                            .font(.system(size: bodyFont))
                            .foregroundStyle(ink.opacity(0.85))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(10 * scale)
        .background(paper)
        .contentShape(Rectangle())
        .onTapGesture { turn(by: -1) }
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("\(recipe.label). Symptoms: \(recipe.clues.compactMap { cluesByID[$0]?.bookText }.joined(separator: ", "))")
        .accessibilityHint("Tap to go to the previous remedy")
    }

    private var sequencePage: some View {
        VStack(alignment: .leading, spacing: 6 * scale) {
            Text("Ingredients")
                .font(.system(size: labelFont).bold())
                .foregroundStyle(ink.opacity(0.55))

            VStack(alignment: .leading, spacing: 5 * scale) {
                ForEach(Array(recipe.sequence.enumerated()), id: \.offset) { index, id in
                    HStack(spacing: 6 * scale) {
                        Text("\(index + 1)")
                            .font(.system(size: labelFont).bold())
                            .foregroundStyle(paper)
                            .frame(width: 16 * scale, height: 16 * scale)
                            .background(Circle().fill(ink.opacity(0.75)))

                        Text(IngredientArt.emoji(for: id))
                            .font(.system(size: 16 * scale))

                        Text(ingredientsByID[id]?.name ?? id)
                            .font(.system(size: bodyFont))
                            .foregroundStyle(ink)
                            .lineLimit(2)
                            .minimumScaleFactor(0.5)
                    }
                }
            }

            Text("Add in this order")
                .font(.system(size: labelFont).italic())
                .foregroundStyle(ink.opacity(0.5))

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(10 * scale)
        .background(paper)
        .contentShape(Rectangle())
        .onTapGesture { turn(by: 1) }
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(.isButton)
        .accessibilityLabel("Add in order: \(recipe.sequence.enumerated().map { "\($0.offset + 1), \(ingredientsByID[$0.element]?.name ?? $0.element)" }.joined(separator: ", "))")
        .accessibilityHint("Tap to go to the next remedy")
    }

    private var spine: some View {
        Rectangle()
            .fill(ink.opacity(0.22))
            .frame(width: 2)
    }

    private var pageDots: some View {
        HStack(spacing: 6) {
            ForEach(allRecipes.indices, id: \.self) { index in
                Circle()
                    .fill(index == pageIndex ? paper : paper.opacity(0.3))
                    .frame(width: 6, height: 6)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Remedy \(pageIndex + 1) of \(allRecipes.count)")
    }

    private func turn(by offset: Int) {
        withAnimation(.easeInOut(duration: 0.22)) {
            pageIndex = (pageIndex + offset + allRecipes.count) % allRecipes.count
        }
    }
}
