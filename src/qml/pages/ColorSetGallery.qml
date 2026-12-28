/*
 *   Copyright 2017 Marco Martin <mart@kde.org>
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
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL
import org.kde.kirigami.delegates as KD

import org.kde.kirigami2.gallery as KG


KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        GridLayout {
            columns: 2
            QQC2.Label {
                text: KI18n.i18nc("@title", "Page color set:")
                Layout.alignment: Qt.AlignRight
            }
            QQC2.ComboBox {
                Platform.Theme.inherit: true
                currentIndex: 1
                model: [
                    KI18n.i18nc("@option", "View"),
                    KI18n.i18nc("@option", "Window"),
                    KI18n.i18nc("@option", "Button"),
                    KI18n.i18nc("@option", "Selection"),
                    KI18n.i18nc("@option", "Tooltip"),
                    KI18n.i18nc("@option", "Complementary"),
                    KI18n.i18nc("@option", "Header")
                ]
                onCurrentTextChanged: root.Platform.Theme.colorSet = currentText
            }
        }

        QQC2.Frame {
            Platform.Theme.inherit: true
            Layout.minimumHeight: childrenRect.height
            Layout.fillWidth: true
            background: Rectangle {
                color: Platform.Theme.backgroundColor
            }
            contentItem: ColumnLayout {
                spacing: 0
                QQC2.Label {
                    text: KI18n.i18nc("@title", "Set inherited from parent Item")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    icon.name: "view-right-close"
                    text: KI18n.i18nc("@label", "Delegate1")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@label", "Delegate2")
                }
            }
        }

        QQC2.Frame {
            Platform.Theme.inherit: false
            Platform.Theme.colorSet: Platform.Theme.Window
            Layout.minimumHeight: childrenRect.height
            Layout.fillWidth: true
            background: Rectangle {
                color: Platform.Theme.backgroundColor
            }
            contentItem: ColumnLayout {
                spacing: 0
                QQC2.Label {
                    text: KI18n.i18nc("@title", "Window Set")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    icon.name: "view-right-close"
                    text: KI18n.i18nc("@label", "Delegate1")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@label", "Delegate2")
                }
            }
        }

        QQC2.Frame {
            Platform.Theme.inherit: false
            Platform.Theme.colorSet: Platform.Theme.View
            Layout.minimumHeight: childrenRect.height
            Layout.fillWidth: true
            background: Rectangle {
                color: Platform.Theme.backgroundColor
            }
            contentItem: ColumnLayout {
                spacing: 0
                QQC2.Label {
                    text: KI18n.i18nc("@title", "View Set")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    icon.name: "view-right-close"
                    text: KI18n.i18nc("@label", "Delegate1")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@label", "Delegate2")
                }
            }
        }

        QQC2.Frame {
            Platform.Theme.inherit: false
            Platform.Theme.colorSet: Platform.Theme.Complementary
            Layout.minimumHeight: childrenRect.height
            Layout.fillWidth: true
            background: Rectangle {
                color: Platform.Theme.backgroundColor
            }
            contentItem: ColumnLayout {
                spacing: 0
                QQC2.Label {
                    text: KI18n.i18nc("@title", "Complementary Set")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    icon.name: "view-right-close"
                    text: KI18n.i18nc("@label", "Delegate1")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@label", "Delegate2")
                }
            }
        }

        QQC2.Frame {
            Platform.Theme.inherit: false
            Platform.Theme.colorSet: Platform.Theme.Window
            Platform.Theme.backgroundColor: "#b9d795"
            Platform.Theme.textColor: "#465c2b"
            Platform.Theme.highlightColor: "#89e51c"
            Layout.minimumHeight: childrenRect.height
            Layout.fillWidth: true
            background: Rectangle {
                color: Platform.Theme.backgroundColor
            }
            contentItem: ColumnLayout {
                spacing: 0
                QQC2.Label {
                    text: KI18n.i18nc("@title", "Window set with Custom Colors")
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.max(implicitHeight, button.implicitHeight + 2 * Platform.Units.largeSpacing)
                    icon.name: "view-right-close"
                    text: KI18n.i18nc("@label", "Delegate1")

                    QQC2.Button {
                        id: button
                        anchors {
                            right: parent.right
                            verticalCenter: parent.verticalCenter
                            rightMargin: Platform.Units.largeSpacing
                        }
                        Platform.Theme.inherit: true
                        text: KI18n.i18nc("@action", "Dynamic Color Button")
                        icon.name: "go-next"
                    }
                }
                KD.SubtitleDelegate {
                    Layout.fillWidth: true
                    Layout.preferredHeight: Math.max(implicitHeight, textField.implicitHeight + 2 * Platform.Units.largeSpacing)
                    text: "Delegate2"

                    QQC2.TextField {
                        id: textField
                        anchors {
                            right: parent.right
                            verticalCenter: parent.verticalCenter
                            rightMargin: Platform.Units.largeSpacing
                        }
                        Platform.Theme.inherit: true
                        text: KI18n.i18nc("@label", "Dynamic Color Text field")
                    }
                }
            }
        }

        QQC2.Button {
            Platform.Theme.colorSet: Platform.Theme.Button
            Platform.Theme.inherit: false
            text: KI18n.i18nc("@action", "Fixed Color Button")
            icon.name: "go-next"
        }
        QQC2.Button {
            Platform.Theme.inherit: true
            text: KI18n.i18nc("@action", "Dynamic Color Button")
            icon.name: "go-next"
        }
        Primitives.Icon {
            id: customColorIcon
            source: "view-right-close"
            color: "green"
            Layout.minimumWidth: 32
            Layout.minimumHeight: 32
        }
        Flow {
            Layout.fillWidth: true
            QQC2.Label {
                text: KI18n.i18nc("@title", "RGB color for icon:")
            }
            QQC2.SpinBox{
                id: red
                editable: true
                from: 0
                to: 255
                onValueChanged: {
                    customColorIcon.color = Qt.rgba(red.value/255, green.value/255, blue.value/255, 1);
                }
            }
            QQC2.SpinBox{
                id: green
                editable: true
                from: 0
                to: 255
                value: 255
                onValueChanged: {
                    customColorIcon.color = Qt.rgba(red.value/255, green.value/255, blue.value/255, 1);
                }
            }
            QQC2.SpinBox{
                id: blue
                editable: true
                from: 0
                to: 255
                onValueChanged: {
                    customColorIcon.color = Qt.rgba(red.value/255, green.value/255, blue.value/255, 1);
                }
            }
        }
    }
}
