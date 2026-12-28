/*
 *   Copyright 2018 Marco Martin <mart@kde.org>
 *   Copyright 2024 ivan tkachenko <me@ratijas.tk>
 *
 *   This program is free software; you can redistribute it and/or modify
 *   it under the terms of the GNU Library General Public License as
 *   published by the Free Software Foundation; either version 2 or
 *   (at your option) any later version.
 *
 *   This program is distributed in the hope that it will be useful,
 *   but WITHOUT ANY WARRANTY; without even the implied warranty of
 *   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *   GNU Library General Public License for more details
 *
 *   You should have received a copy of the GNU Library General Public
 *   License along with this program; if not, write to the
 *   Free Software Foundation, Inc.,
 *   51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        KC.CardsLayout {
            id: layout
            KC.AbstractCard {
                Layout.fillHeight: true
                header: KC.Heading {
                    text: KI18n.i18nc("@title", "AbstractCard")
                    level: 2
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "An AbstractCard is the simplest form of card. It's just a rectangle with a shadow, which can contain any Item in it. It can also have items assigned to the Header or Footer properties. In this case a Kirigami.Heading is its header and a Kirigami.SelectableLabel with WordWrap is the contentItem.")
                }
            }

            KC.AbstractCard {
                showClickFeedback: true
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "This is an AbstractCard with a Kirigami.SelectableLabel with WordWrap in it and nothing else, it's the simplest form Cards can be found in.\nAn AbstractCard can be clicked itself, with the usual onClicked signal handler and the showClickFeedback property can be used if the click should show any kind of visual feedback. It is recommended to set it to true if you plan to make the card reactive on any kind of click.")
                }
                onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Card clicked"))
            }

            KC.Card {
                actions: [
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action1")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action2")
                        icon.name: "address-book-new-symbolic"
                    }
                ]
                banner {
                    source: Qt.resolvedUrl("qrc:/qt/qml/org/kde/kirigami2/gallery/img/banner.jpg")
                    title: KI18n.i18nc("@title", "Card")
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "This is an instance of the Card type: it can optionally have an image, a title and an icon assigned to its banner group property, one or all of the properties together. A Card can also have Actions that will appear in the footer.")
                }
            }


            KC.Card {
                actions: [
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action1")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action2")
                        icon.name: "address-book-new-symbolic"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action3")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action4")
                        icon.name: "address-book-new-symbolic"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action5")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action6")
                        icon.name: "address-book-new-symbolic"
                    }
                ]
                banner {
                    source: Qt.resolvedUrl("qrc:/qt/qml/org/kde/kirigami2/gallery/img/banner.jpg")
                    title: "Title Alignment"
                    titleAlignment: Qt.AlignLeft | Qt.AlignBottom
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "The title can be aligned to all corners or centered with a combination of Qt.Alignment flags.\nWhen there are too many actions, they go in an overflow menu.")
                }
            }

            KC.Card {
                actions: [
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action1")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action2")
                        icon.name: "address-book-new-symbolic"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action always hidden")
                        icon.name: "add-placemark"
                        displayHint: KL.DisplayHint.AlwaysHide
                    }
                ]
                banner {
                    titleIcon: "applications-graphics"
                    title: KI18n.i18nc("@title", "Title only")
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "The Banner can contain only the title and/or an icon, even if there is no banner image.")
                }
            }

            KC.Card {
                banner.source: Qt.resolvedUrl("qrc:/qt/qml/org/kde/kirigami2/gallery/img/banner.jpg")

                header: Rectangle {
                    color: Qt.rgba(0,0,0,0.3)
                    implicitWidth: headerLayout.implicitWidth
                    implicitHeight: headerLayout.implicitHeight - avatarIcon.height/2
                    ColumnLayout {
                        id: headerLayout
                        anchors {
                            left: parent.left
                            right: parent.right
                        }
                        QQC2.Label {
                            Layout.fillWidth: true
                            padding: Platform.Units.largeSpacing

                            color: "white"
                            wrapMode: Text.WordWrap
                            text: KI18n.i18nc("@label", "It's possible to have custom contents overlapping the image, for cases where a more personalized design is needed.")
                        }
                        Rectangle {
                            id: avatarIcon
                            color: "steelblue"
                            radius: width
                            Layout.alignment: Qt.AlignHCenter
                            Layout.preferredWidth: Platform.Units.iconSizes.huge
                            Layout.preferredHeight: Platform.Units.iconSizes.huge
                        }
                    }
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    topPadding: avatarIcon.height/2
                    text: KI18n.i18nc("@label", "It's possible to customize the look and feel for Cards too, if the no padding behavior for headers is needed. This is usually discouraged in order to have greater consistency, but in some cases the design requires a more fancy layout, as shown in this example of a Card. If a custom header is used, the title and icon in the banner property shouldn't be used. If a custom footer is used (which is discouraged), actions shouldn't be used.")
                }
                footer: RowLayout {
                    KC.SelectableLabel {
                        Layout.fillWidth: true
                        text: KI18n.i18nc("@label", "Custom footer")
                    }
                    QQC2.Button {
                        text: KI18n.i18nc("@action", "Ok")
                    }
                }
            }

            KC.Card {
                headerOrientation: Qt.Horizontal
                actions: [
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action1")
                        icon.name: "add-placemark"
                    },
                    KC.Action {
                        text: KI18n.i18nc("@action", "Action2")
                        icon.name: "address-book-new-symbolic"
                    }
                ]
                banner {
                    source: Qt.resolvedUrl("qrc:/qt/qml/org/kde/kirigami2/gallery/img/banner.jpg")
                    title: KI18n.i18nc("@title", "Title")
                }
                contentItem: KC.SelectableLabel {
                    wrapMode: Text.WordWrap
                    text: KI18n.i18nc("@label", "A card can optionally have horizontal orientation.\nIn this case will be wider than tall, so is fit to be used also in a ColumnLayout.\nIf you need to put it in a CardsLayout, it will have by default a columnSpan of 2 (which can be overridden).")
                }
            }
        }
    }
}
