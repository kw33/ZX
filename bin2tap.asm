; делаем из бинарного файла экрана - .tap-файл

    device ZXSPECTRUM48
 
    org    #4000
start
    ; ТУТ исходный bin-файл экрана
    incbin 'TeeRay - Elite (1985).scr'
end

    display    "START-END: ",/d,start," (",/h,start,") - ",/d,end," (",/h,end,")"
    display    "LENGTH:    ",/d,end-start," (",/h,end-start,")"
 
    define     tape    screen.tap ; выходной файл
    emptytap   tape
    savetap    tape , CODE, "screen" , start , end-start