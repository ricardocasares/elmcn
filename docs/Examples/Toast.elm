module Examples.Toast exposing (..)

import Html exposing (Html, div)
import Html.Attributes exposing (class)
import Html.Events exposing (onClick)
import State exposing (State)
import UI.Button as Button
import UI.Toast as Toast


demo : State -> Html State.Msg
demo _ =
    Button.new
        |> Button.text "Show Toast"
        |> Button.outline
        |> Button.toHtml
            [ onClick
                (Toast.new
                    |> Toast.title "Event created"
                    |> Toast.description "Sunday, December 3 at 9:00 AM"
                    |> Toast.action "Undo" State.none
                    |> Toast.add
                    |> State.toast
                )
            ]


{-| Set the type to render a status icon: `success`, `info`, `warning`, `error` or `loading`.
-}
types : State -> Html State.Msg
types _ =
    div [ class "flex flex-wrap gap-2" ]
        [ Button.new
            |> Button.text "Default"
            |> Button.outline
            |> Button.toHtml
                [ onClick
                    (Toast.new
                        |> Toast.description "Event has been created."
                        |> Toast.add
                        |> State.toast
                    )
                ]
        , Button.new
            |> Button.text "Success"
            |> Button.outline
            |> Button.toHtml
                [ onClick
                    (Toast.new
                        |> Toast.description "Event has been created."
                        |> Toast.success
                        |> Toast.add
                        |> State.toast
                    )
                ]
        , Button.new
            |> Button.text "Info"
            |> Button.outline
            |> Button.toHtml
                [ onClick
                    (Toast.new
                        |> Toast.description "Arrive 10 minutes before the event."
                        |> Toast.info
                        |> Toast.add
                        |> State.toast
                    )
                ]
        , Button.new
            |> Button.text "Warning"
            |> Button.outline
            |> Button.toHtml
                [ onClick
                    (Toast.new
                        |> Toast.description "The event cannot start before 8:00 AM."
                        |> Toast.warning
                        |> Toast.add
                        |> State.toast
                    )
                ]
        , Button.new
            |> Button.text "Error"
            |> Button.outline
            |> Button.toHtml
                [ onClick
                    (Toast.new
                        |> Toast.description "The event could not be created."
                        |> Toast.error
                        |> Toast.highPriority
                        |> Toast.add
                        |> State.toast
                    )
                ]
        ]


{-| Show a loading toast under an `id` when the work starts, and add the outcome under the same id when it ends, here two seconds later. It updates the toast in place.
-}
promise : State -> Html State.Msg
promise _ =
    Button.new
        |> Button.text "Create Event"
        |> Button.outline
        |> Button.toHtml
            [ onClick
                (State.batch
                    [ Toast.new
                        |> Toast.id "create-event"
                        |> Toast.description "Creating event…"
                        |> Toast.loading
                        |> Toast.add
                        |> State.toast
                    , State.delay 2000
                        (Toast.new
                            |> Toast.id "create-event"
                            |> Toast.description "Event created."
                            |> Toast.success
                            |> Toast.add
                            |> State.toast
                        )
                    ]
                )
            ]
