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
(set! page 1)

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
    (set! page 1)
    (set! gui (make-glgui))
    ;;draw the menu bar
    (draw-menu-bar)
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

(define go-to-settings (lambda () (display 99)
    (set! page 2)
    (set! gui (make-glgui))
    (glgui-box gui 0 0 width height theme-bg) (display 5)

    ;;draw the menu bar
    (draw-menu-bar) (display 4)
    
    ;;draw the title bar
    (glgui-box gui 0 (vh 90) width height theme-fg)
    (glgui-label gui 0 (vh 90) width (vh 10) " Account Settings" labels_20.fnt theme-bg)

    ;;put the input boxes for address and password
    (set! xmpp-server 
        (glgui-inputlabel gui (center (- width (* 2 padding))) (vh 75) (- width (* 2 padding)) (vh 10) "  Server" contact_20.fnt Black Gray)
    )

    (set! xmpp-address 
        (glgui-inputlabel gui (center (- width (* 2 padding))) (vh 60) (- width (* 2 padding)) (vh 10) "  Jabber Id" contact_20.fnt Black Gray)
    )
    (set! xmpp-password 
        (glgui-inputlabel gui (center (- width (* 2 padding))) (vh 45) (- width (* 2 padding)) (vh 10) "  Password" contact_20.fnt Black Gray)
    )
    (glgui-box gui (* 4 padding) (vh 20) (- width (* 8 padding)) (vh 10) theme-fg)
    ;;(glgui-button-string gui (* 4 padding) (vh 20) (- width (* 8 padding)) (vh 10) "Save" contact_20.fnt (lambda (un . used) 
    ;;    (go-to-messages)
    ;;))
))

(define draw-menu-bar (lambda()
    (glgui-box gui 0 0 width (vh 10) theme-fg)
    (if (= page 1)
        (begin
            (glgui-box gui 5 5 (- (/ width 2) 10) (- (vh 10) 10) theme-bg)
        )
    ) (display 11)
    (if (= page 2)
        (begin
            (glgui-box gui (+ (/ width 2) 5) 5 (- (/ width 2) 10) (- (vh 10) 10) theme-bg)
        )
    ) (display 2)
    (glgui-button-string gui 5 5 (- (/ width 2) 10) (- (vh 10) 10) "Chats" contact_20.fnt (lambda (un . used) 
        (go-to-messages)
    ))
    (glgui-button-string gui (+ (/ width 2) 5) 5 (- (/ width 2) 10) (- (vh 10) 10) "Settings" contact_20.fnt (lambda (un . used) 
        (go-to-settings)
    ))
))

(main
    (lambda (w h)
        (make-window width height)
        (glgui-orientation-set! GUI_PORTRAIT)
        ;;(set! gui (make-glgui))
        ;;(glgui-box gui 0 0 width height theme-bg)
        (go-to-settings)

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