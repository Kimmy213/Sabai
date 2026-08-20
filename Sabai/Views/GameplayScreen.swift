//
//  GameplayScreen.swift
//  Sabai
//
//  Owns the drag-and-drop system, which is deliberately centralised here.
//
//  The shelf carries no gesture at all. It only reports where each herb sits, via
//  IngredientFramesKey, and this screen hosts the app's single DragGesture on the
//  outermost ZStack. On drag start it looks up which reported frame contains the
//  touch; on release it tests the finger against the pot's drop zone.
//
//  Three earlier approaches failed, and are worth knowing before rearranging any
//  of this:
//
//    - A DragGesture on each chip inside the LazyVGrid was cancelled mid-drag
//      every time state changed, so dragging never registered at all.
//    - Wrapping the shelf in a ScrollView let scrolling steal the drag.
//    - Measuring the pot with a PreferenceKey whose reduce assigned rather than
//      merged let sibling views push .zero over the real frame, parking the pot
//      at the origin so drops never landed.
//
//  Hence the rule followed here: measure position with onGeometryChange on an
//  empty, fixed-size view, never from a view whose own appearance depends on the
//  result, or SwiftUI drops the cycle silently.
//

import SwiftUI

struct GameplayScreen: View {
    let gameState: GameState

    @State private var cauldronFrame: CGRect = .zero
    @State private var ingredientFrames: [String: CGRect] = [:]
    @State private var draggingIngredient: Ingredient?
    @State private var dragLocation: CGPoint = .zero
    @State private var isDragging = false
    @State private var recipePageIndex = 0

    /// The pot's frame, generously expanded so a drop that lands just short of
    /// the rim still counts. Dragging to a small target is fiddly on a touch
    /// screen, and being strict here reads as the game ignoring the player.
    private var dropZone: CGRect {
        cauldronFrame.insetBy(dx: -30, dy: -30)
    }

    private var isHovering: Bool {
        isDragging && dropZone.contains(dragLocation)
    }

    var body: some View {
        GeometryReader { outerProxy in
            // Sized from the width SwiftUI actually offers, which is already
            // inset for the safe area, so the play row never runs under the
            // Dynamic Island in landscape.
            let metrics = LayoutMetrics.fitting(width: outerProxy.size.width)

            ZStack {
                VStack(spacing: 0) {
                    HUDView(gameState: gameState, horizontalPadding: metrics.padding + 6)
                    Spacer(minLength: 0)
                    HStack(alignment: .bottom, spacing: metrics.spacing) {
                        ShelfView(
                            draggingID: isDragging ? draggingIngredient?.id : nil,
                            chipSize: metrics.chip
                        )

                        ZStack {
                            CauldronView(
                                gameState: gameState,
                                isHovering: isHovering,
                                size: metrics.cauldron
                            )

                            // Driven by the same metric as the drawn pot, so the
                            // drop zone cannot drift away from the artwork.
                            Color.clear
                                .frame(width: metrics.cauldron, height: metrics.cauldron)
                                .onGeometryChange(for: CGRect.self) { cauldronProxy in
                                    cauldronProxy.frame(in: .global)
                                } action: { newFrame in
                                    cauldronFrame = newFrame
                                }
                        }

                        Group {
                            if let customer = gameState.currentCustomer {
                                CustomerView(customer: customer, width: metrics.customer)
                            } else {
                                Color.clear
                            }
                        }
                        .frame(width: metrics.customer)

                        RecipeBookView(pageIndex: $recipePageIndex, width: metrics.book)
                    }
                    .padding(.horizontal, metrics.padding)
                    .padding(.bottom, outerProxy.size.height * LayoutMetrics.rowBottomFraction(height: outerProxy.size.height))
                }

                if isDragging, let ingredient = draggingIngredient {
                    DraggedIngredientView(ingredient: ingredient)
                        .position(
                            x: dragLocation.x - outerProxy.frame(in: .global).minX,
                            y: dragLocation.y - outerProxy.frame(in: .global).minY
                        )
                        .allowsHitTesting(false)
                }

                if gameState.isPaused {
                    PauseOverlayView(gameState: gameState)
                }
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0, coordinateSpace: .global)
                    .onChanged { value in
                        guard !gameState.isPaused else { return }
                        if draggingIngredient == nil {
                            guard let hit = allIngredients.first(where: {
                                ingredientFrames[$0.id]?.contains(value.startLocation) == true
                            }) else { return }
                            draggingIngredient = hit
                        }
                        dragLocation = value.location
                        isDragging = true
                    }
                    .onEnded { value in
                        let dropped = draggingIngredient
                        let landedInCauldron = dropZone.contains(value.location)
                        isDragging = false
                        draggingIngredient = nil
                        guard !gameState.isPaused else { return }
                        if let dropped, landedInCauldron {
                            gameState.dropIngredient(dropped.id)
                        }
                    }
            )
        }
        // Capped because the landscape play area cannot hold the two largest
        // accessibility sizes without pushing the recipe book off screen. The
        // start and result screens have room to spare and stay uncapped.
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
        .onPreferenceChange(IngredientFramesKey.self) { ingredientFrames = $0 }
        .animation(.easeInOut(duration: 0.3), value: gameState.currentCustomer?.id)
        .animation(.easeInOut(duration: 0.2), value: gameState.isPaused)
    }
}
