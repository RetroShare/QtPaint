!include("../Common/retroshare_plugin.pri"): error("Could not include file ../Common/retroshare_plugin.pri")
!include("../../libretroshare/src/use_libretroshare.pri"):error("Including")

############################ QtPaint own version #################################
# Version numbers are in qtpaint_version.h.in; the git commit is read here.
QTPAINT_GIT_REV = 0000000
exists($$PWD/.git/HEAD) {
	QTPAINT_GIT_SHA = $$cat($$PWD/.git/HEAD)
	contains(QTPAINT_GIT_SHA, "ref:"): QTPAINT_GIT_SHA = $$cat($$PWD/.git/$$last(QTPAINT_GIT_SHA))
	!isEmpty(QTPAINT_GIT_SHA): QTPAINT_GIT_REV = $$str_member($$QTPAINT_GIT_SHA, 0, 6)
	# re-run qmake on the next "make" after a commit, pull or checkout
	QMAKE_INTERNAL_INCLUDED_FILES += $$PWD/.git/HEAD $$PWD/.git/logs/HEAD
}
QMAKE_SUBSTITUTES += qtpaint_version.h.in
INCLUDEPATH += $$OUT_PWD

CONFIG += qt uic qrc resources
TARGET = QtPaint

greaterThan(QT_MAJOR_VERSION, 4) {
	# Qt 5
	QT += widgets
}

QT += core gui

INCLUDEPATH += ../../retroshare-gui/src/temp/ui------------------------------------------

L#IBS += -lopengl32

# The following define makes your compiler emit warnings if you use
# any feature of Qt which as been marked as deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if you use deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0


SOURCES += \
    paintchatplugin.cpp \
    paintchatpopupchatdialog.cpp \
    mainwindow.cpp \
    paintarea.cpp \
    colorlabel.cpp \
    newimagedialog.cpp \
    resizedialog.cpp \
    brushtool.cpp \
    erasertool.cpp \
    linetool.cpp \
    rectangletool.cpp \
    widthbutton.cpp \
    floodfilltool.cpp \
    ellipsetool.cpp \
    layer.cpp \
    paintwidget.cpp \
    zoomslider.cpp \
    layerslist.cpp

HEADERS += \
    paintchatplugin.h \
    paintchatpopupchatdialog.h \
    mainwindow.h \
    paintarea.h \
    colorlabel.h \
    newimagedialog.h \
    resizedialog.h \
    painttool.h \
    brushtool.h \
    erasertool.h \
    linetool.h \
    rectangletool.h \
    widthbutton.h \
    floodfilltool.h \
    ellipsetool.h \
    layer.h \
    paintwidget.h \
    zoomslider.h \
    layerslist.h \
    paintevent.h \
#    interface/paintchatservice.h \

FORMS += \
    mainwindow.ui \
    newimagedialog.ui \
    resizedialog.ui \
    zoomslider.ui \
    layerslist.ui


RESOURCES += \
    resources.qrc


