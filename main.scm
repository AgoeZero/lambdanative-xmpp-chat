(define gui #f)
(define fcontainer #f)
(define width 360)
(define height 640)
(define padding 20)
(define theme-bg White)
(define theme-fg DarkGreen)
(set! cursor 0)
(set! messages (vector "Hello" "Hi" "Whats up?"))
(set! senders (vector "Carl Johnson" "Tommy Vercetti" "James"))

(define vh(lambda(h)
    (set! h (/ h 100))
    (set! h (* h height))
    (+ h 0)
))

(set! messages-height (vh 80))

(define center(lambda(w)
    (set! w (- width w))
    (set! w (/ w 2))
    (+ w 0)
))

(define go-to-messages (lambda ()
    (set! gui (make-glgui))
    ;;draw the menu bar
    (glgui-box gui 0 0 width (vh 10) theme-fg)
    ;;draw the scrollable area
    (set! fcontainer
    (glgui-framed-container gui
        0 (vh 10)
        width (vh 90)
        width (vh 90)))
    (glgui-box fcontainer 0 0 width messages-height theme-bg)
    ;;draw the title bar
    (glgui-box gui 0 (vh 90) width height theme-fg)
    (glgui-label gui 0 (vh 90) width (vh 10) " XMPP Chat" labels_20.fnt theme-bg)
    ;;start drawing the messages
    (set! cursor messages-height)
    (do ((i 0 (+ i 1)))
        ((= i (vector-length messages)))
        ;;draw the background white
        (display i)
        (set! cursor (- cursor (vh 10)))
        (glgui-box fcontainer 0 cursor width (vh 10) Black)
        (glgui-box fcontainer 0 (+ cursor 1) width (- (vh 10) 1) White)
        ;;write the message
        (glgui-label fcontainer 0 cursor width (vh 5) (vector-ref messages i)  message_16.fnt Black)
        (glgui-label fcontainer 0 (+ cursor (vh 5)) width (vh 5) (vector-ref senders i)  contact_20.fnt theme-fg)
    )
))

(main
    (lambda (w h)
        (make-window width height)
        (glgui-orientation-set! GUI_PORTRAIT)
        ;;(set! gui (make-glgui))
        ;;(glgui-box gui 0 0 width height theme-bg)
        (go-to-messages)

    ;;(glgui-box fcontainer 0 600 400 600 Red)
    ;;(glgui-box fcontainer 0 0 400 600 Blue)
    )
    (lambda (t x y)
        (if (= t EVENT_KEYPRESS) (begin
        (if (= x EVENT_KEYESCAPE) (terminate))))
        (glgui-event gui t x y)
    )

    (lambda () #t)

    (lambda () (glgui-suspend))

    (lambda () (glgui-resume))
)