if (ENABLE_QML_PROFILING)
    add_definitions(-DQT_QML_DEBUG)
endif()

qt_standard_project_setup()

qt_add_executable(kirigami2gallery
    main.cpp
)

ecm_add_qml_module(kirigami2gallery GENERATE_PLUGIN_SOURCE
    URI org.kde.kirigami2.gallery
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/src/org/kde/kirigami2/gallery
    QML_FILES
        qml/Main.qml
        qml/GalleryPage.qml
        qml/GalleryScrollablePage.qml
        qml/PageDrawer.qml
        qml/ToolsDrawer.qml
        qml/InfoDialog.qml
        qml/SheetAction.qml
        qml/WelcomePage.qml
        qml/pages/ActionToolBarGallery.qml
        qml/pages/BadgeGallery.qml
        qml/pages/ButtonGallery.qml
        qml/pages/CardsLayoutGallery.qml
        qml/pages/CardsListViewGallery.qml
        qml/pages/ChipGallery.qml
        qml/pages/ColorSetGallery.qml
        qml/pages/ColorsGallery.qml
        qml/pages/DialogGallery.qml
        qml/pages/DrawerGallery.qml
        qml/pages/FormLayoutGallery.qml
        qml/pages/InlineMessagesGallery.qml
        qml/pages/LayersGallery.qml
        qml/pages/ListViewGallery.qml
        qml/pages/MetricsGallery.qml
        qml/pages/MiscGallery.qml
        qml/pages/MultipleColumnsGallery.qml
        qml/pages/NavigationTabBarGallery.qml
        qml/pages/NonScrollableGallery.qml
        qml/pages/OverlaySheetGallery.qml
        qml/pages/ProgressBarGallery.qml
        qml/pages/SelectionControlsGallery.qml
        qml/pages/SliderGallery.qml
        qml/pages/TabBarGallery.qml
        qml/pages/TextFieldGallery.qml
    SOURCES
        pagemodel.cpp
        pagesortfiltermodel.cpp
        toolhelper.cpp
    RESOURCES
        page-data.json
        img/action-tool-bar.svg
        img/buttons.svg
        img/cardlayout.svg
        img/cardlist.svg
        img/chips.svg
        img/colors.svg
        img/colorsets.svg
        img/columnview.svg
        img/drawers.svg
        img/formlayout.svg
        img/headers.svg
        img/inlinemessage.svg
        img/layers.svg
        img/listview.svg
        img/metrics.svg
        img/miscwidgets.svg
        img/navigation-tabbar.svg
        img/non-scroll-page.svg
        img/overlay-sheets.svg
        img/progress-bar.svg
        img/selection-controls.svg
        img/slider.svg
        img/tabbar.svg
        img/textfield.svg
        img/banner.jpg
)

target_link_libraries(kirigami2gallery PRIVATE Qt::Core Qt::Qml Qt::Quick Qt::Svg Qt::QuickControls2 KF6::Kirigami KF6::ItemModels KF6::CoreAddons KF6::I18n KF6::I18nQml KF6::ColorScheme)

if (ANDROID)
    kirigami_package_breeze_icons(ICONS applications-graphics view-list-icons folder-sync view-list-details configure document-edit dialog-information dialog-positive dialog-warning dialog-error dialog-cancel document-decrypt system-run mail-reply-sender bookmarks folder media-record-symbolic add-placemark address-book-new-symbolic view-right-new view-right-close documentinfo go-home)

    ecm_add_android_apk(kirigami2gallery ANDROID_DIR ${CMAKE_CURRENT_SOURCE_DIR}/android)
else()
    target_link_libraries(kirigami2gallery PRIVATE Qt::Widgets)
endif()

install(TARGETS kirigami2gallery ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
