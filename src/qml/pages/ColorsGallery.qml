/*
 *   Copyright 2016 Aleix Pol Gonzalez <aleixpol@kde.org>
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
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    readonly property list<string> keys: [
        "textColor",
        "disabledTextColor",
        "highlightedTextColor",
        "activeTextColor",
        "linkColor",
        "visitedLinkColor",
        "negativeTextColor",
        "neutralTextColor",
        "positiveTextColor",
        "backgroundColor",
        "highlightColor",
        "activeBackgroundColor",
        "linkBackgroundColor",
        "visitedLinkBackgroundColor",
        "negativeBackgroundColor",
        "neutralBackgroundColor",
        "positiveBackgroundColor",
        "alternateBackgroundColor",
        "focusColor",
        "hoverColor",
    ];

    function setName(id: int): string {
        switch (id) {
        case Platform.Theme.View:
            return KI18n.i18nc("@title", "Theme.View");
        case Platform.Theme.Window:
            return KI18n.i18nc("@title", "Theme.Window");
        case Platform.Theme.Button:
            return KI18n.i18nc("@title", "Theme.Button");
        case Platform.Theme.Selection:
            return KI18n.i18nc("@title", "Theme.Selection");
        case Platform.Theme.Tooltip:
            return KI18n.i18nc("@title", "Theme.Tooltip");
        case Platform.Theme.Complementary:
            return KI18n.i18nc("@title", "Theme.Complementary");
        case Platform.Theme.Header:
            return KI18n.i18nc("@title", "Theme.Header");
        }
    }

    function preProcessWrap(string: string): string {
        // split camelCase string with ZWSP (Zero-width space) characters, so it can word-wrap on sub-word boundaries.
        // This is very rudimentary replacement; a better algorithm is in kcoreaddons KStringHandler::preProcessWrap.
        return string.replace(/[A-Z]/g, "\u200b$&");
    }

    Column {
        KC.Heading {
            text: KI18n.i18nc("@title", "Colors by Theme.colorSet")
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            bottomPadding: Platform.Units.largeSpacing
        }

        Repeater {
            model: Platform.Theme.ColorSetCount
            delegate: Column {
                id: colorSetDelegate

                required property int index

                width: parent.width

                KC.Heading {
                    width: parent.width
                    horizontalAlignment: Text.AlignHCenter

                    topPadding: Platform.Units.gridUnit
                    bottomPadding: Platform.Units.largeSpacing

                    level: 2
                    text: root.setName(colorSetDelegate.index)
                }

                Flow {
                    id: view

                    Platform.Theme.colorSet: colorSetDelegate.index
                    Platform.Theme.inherit: false

                    anchors.horizontalCenter: parent.horizontalCenter
                    width: Math.floor(parent.width / (Platform.Units.gridUnit * 9)) * (Platform.Units.gridUnit * 9)

                    Repeater {
                        model: root.keys

                        delegate: ColumnLayout {
                            id: colorDelegate

                            required property string modelData

                            width: Platform.Units.gridUnit * 9

                            Rectangle {
                                Layout.alignment: Qt.AlignHCenter
                                implicitWidth: Platform.Units.gridUnit * 7
                                implicitHeight: Platform.Units.gridUnit * 3
                                color: Platform.Theme[colorDelegate.modelData]
                                border {
                                    width: 1
                                    color: "black"
                                }
                            }

                            KC.SelectableLabel {
                                Platform.Theme.colorSet: Platform.Theme.Window
                                Platform.Theme.inherit: false
                                Layout.fillWidth: true
                                Layout.leftMargin: Platform.Units.gridUnit
                                Layout.rightMargin: Platform.Units.gridUnit
                                Layout.bottomMargin: Platform.Units.gridUnit
                                horizontalAlignment: TextEdit.AlignHCenter
                                text: root.preProcessWrap(colorDelegate.modelData)
                                wrapMode: Text.Wrap
                            }
                        }
                    }
                }
            }
        }
    }
}
