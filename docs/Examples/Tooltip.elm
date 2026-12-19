module Examples.Tooltip exposing (..)

import Html exposing (Html, div, text)
import Html.Attributes exposing (class, dir, disabled)
import Phosphor exposing (IconWeight(..))
import UI.Button as Button
import UI.Kbd as Kbd
import UI.Tooltip as Tooltip


demo : Html msg
demo =
    Tooltip.new
        |> Tooltip.trigger
            (Button.new
                |> Button.text "Hover"
                |> Button.outline
                |> Button.toHtml []
            )
        |> Tooltip.content [ text "Add to library" ]
        |> Tooltip.toHtml []


{-| Use `top`, `bottom`, `left` and `right` to change the position of the tooltip.
-}
side : Html msg
side =
    let
        tooltip label place =
            Tooltip.new
                |> Tooltip.trigger
                    (Button.new
                        |> Button.text label
                        |> Button.outline
                        |> Button.toHtml []
                    )
                |> Tooltip.content [ text "Add to library" ]
                |> place
                |> Tooltip.toHtml []
    in
    div [ class "flex flex-wrap gap-2" ]
        [ tooltip "Left" Tooltip.left
        , tooltip "Top" Tooltip.top
        , tooltip "Bottom" Tooltip.bottom
        , tooltip "Right" Tooltip.right
        ]


withKeyboardShortcut : Html msg
withKeyboardShortcut =
    Tooltip.new
        |> Tooltip.trigger
            (Button.new
                |> Button.icon (Phosphor.floppyDisk Regular |> Phosphor.toHtml [])
                |> Button.label "Save"
                |> Button.outline
                |> Button.small
                |> Button.toHtml []
            )
        |> Tooltip.content
            [ text "Save Changes"
            , Kbd.new
                |> Kbd.key "S"
                |> Kbd.toHtml []
            ]
        |> Tooltip.toHtml []


{-| Show a tooltip on a disabled button. The trigger is already wrapped in a span that receives the hover, so it needs no extra wrapper.
-}
disabledButton : Html msg
disabledButton =
    Tooltip.new
        |> Tooltip.trigger
            (Button.new
                |> Button.text "Disabled"
                |> Button.outline
                |> Button.toHtml [ disabled True ]
            )
        |> Tooltip.content [ text "This feature is currently unavailable" ]
        |> Tooltip.toHtml []


{-| `left` and `right` are physical sides and stay put in right-to-left text, while `inlineStart` and `inlineEnd` follow the text direction.
-}
rtl : Html msg
rtl =
    let
        tooltip label place =
            Tooltip.new
                |> Tooltip.trigger
                    (Button.new
                        |> Button.text label
                        |> Button.outline
                        |> Button.toHtml []
                    )
                |> Tooltip.content [ text "إضافة إلى المكتبة" ]
                |> place
                |> Tooltip.toHtml []
    in
    div [ class "grid gap-4", dir "rtl" ]
        [ div [ class "flex flex-wrap justify-center gap-2" ]
            [ tooltip "يسار" Tooltip.left
            , tooltip "أعلى" Tooltip.top
            , tooltip "أسفل" Tooltip.bottom
            , tooltip "يمين" Tooltip.right
            ]
        , div [ class "flex flex-wrap justify-center gap-2" ]
            [ tooltip "بداية السطر" Tooltip.inlineStart
            , tooltip "نهاية السطر" Tooltip.inlineEnd
            ]
        ]
