/*
 *   Copyright 2015 Marco Martin <mart@kde.org>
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
import org.kde.kirigami.forms as Forms

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    property int buttonDisplay: QQC2.AbstractButton.TextBesideIcon

    KL.ColumnView.fillWidth: true

    Forms.Form {
        Forms.FormGroup {
            title: KI18n.i18nc("@title", "Buttons")
            Forms.FormEntry {
                contentItem: QQC2.Label {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@info", "QT Quick Controls (QQC2) Button is styled with a background, border, etc and is used as standard to provide a click target.")
                    wrapMode: Text.Wrap
                }
            }
            Forms.FormEntry {
                clickEnabled: false
                contentItem: RowLayout {
                    QQC2.Button {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        text: KI18n.i18nc("@action:button", "Button with Icon")
                        icon.name: "checkbox"
                        display: root.buttonDisplay
                        onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                    }
                    QQC2.Button {
                        Layout.fillHeight: true
                        text: KI18n.i18nc("@action:button", "Button no Icon")
                        display: root.buttonDisplay
                        onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                    }
                    QQC2.Button {
                        id: menuButton
                        Layout.fillHeight: true
                        Accessible.role: Accessible.ButtonMenu
                        text: KI18n.i18nc("@action:button", "Menu Button")
                        icon.name: "open-menu-symbolic"
                        display: root.buttonDisplay
                        onClicked: (buttonMenu.createObject(menuButton, {
                            y: menuButton.implicitHeight
                        }) as QQC2.Menu).open();
                    }
                }
            }
        }
        Forms.FormGroup {
            title: KI18n.i18nc("@title", "Tool Buttons")
            Forms.FormEntry {
                contentItem: QQC2.Label {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@info", "QT Quick Controls (QQC2) ToolButton is styled flat, i.e no distinct background or border, except when hovered. This should be used only in toolbars.")
                    wrapMode: Text.Wrap
                }
            }
            Forms.FormEntry {
                contentItem: QQC2.ToolBar {
                    Layout.fillWidth: true
                    contentItem: RowLayout {
                        QQC2.ToolButton {
                            Layout.fillHeight: true
                            text: KI18n.i18nc("@action:button", "ToolButton with Icon")
                            icon.name: "checkbox"
                            display: root.buttonDisplay
                            onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                        QQC2.ToolButton {
                            Layout.fillHeight: true
                            text: KI18n.i18nc("@action:button", "ToolButton no Icon")
                            display: root.buttonDisplay
                            onClicked: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                        QQC2.ToolButton {
                            id: menuToolButton
                            Layout.fillHeight: true
                            Accessible.role: Accessible.ButtonMenu
                            text: KI18n.i18nc("@action:button", "Menu ToolButton")
                            icon.name: "open-menu-symbolic"
                            display: root.buttonDisplay
                            onClicked: (buttonMenu.createObject(menuToolButton, {
                                y: menuToolButton.implicitHeight
                            }) as QQC2.Menu).open();
                        }
                    }
                }
            }
        }
        Forms.FormGroup {
            title: KI18n.i18nc("@title", "Segmented Controls")
            Forms.FormEntry {
                contentItem: QQC2.Label {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@info", "Kirigami provides a SegmentedControl which shows a series of buttons representing actions.")
                    wrapMode: Text.Wrap
                }
            }
            Forms.FormEntry {
                title: KI18n.i18nc("@label", "Segmented control: icon, not checkable")
                clickEnabled: false
                contentItem: KC.SegmentedControl {
                    Layout.fillWidth: true
                    actions: [
                        KC.Action {
                            text: "Icon One"
                            icon.name: "checkbox-symbolic"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Icon Two"
                            icon.name: "edit-delete-remove-symbolic"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Icon Three"
                            icon.name: "favorite-symbolic"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                    ]
                }
            }
            Forms.FormEntry {
                title: KI18n.i18nc("@label", "Segmented control: no icon, not checkable")
                clickEnabled: false
                contentItem: KC.SegmentedControl {
                    actions: [
                        KC.Action {
                            text: "No Icon One"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "No Icon Two"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "No Icon Three"
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                    ]
                }
            }
            Forms.FormEntry {
                title: KI18n.i18nc("@label", "Segmented control: individually checkable")
                clickEnabled: false
                contentItem: KC.SegmentedControl {
                    actions: [
                        KC.Action {
                            text: "Checkable One"
                            icon.name: "checkbox-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Checkable Two"
                            icon.name: "edit-delete-remove-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Checkable Three"
                            icon.name: "favorite-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                    ]
                }
            }
            Forms.FormEntry {
                title: KI18n.i18nc("@label", "Segmented control: exclusively checkable")
                clickEnabled: false
                contentItem: KC.SegmentedControl {
                    exclusive: true
                    actions: [
                        KC.Action {
                            text: "Exclusive Check One"
                            icon.name: "checkbox-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Exclusive Check Two"
                            icon.name: "edit-delete-remove-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        },
                        KC.Action {
                            text: "Exclusive Check Three"
                            icon.name: "favorite-symbolic"
                            checkable: true
                            displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                            onTriggered: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@label", "%1 clicked.", text));
                        }
                    ]
                }
            }
            Forms.FormEntry {
                title: KI18n.i18nc("@label", "Segmented control: custom delegate")
                clickEnabled: false
                contentItem: KC.SegmentedControl {
                    id: segment
                    property int zoom: 100
                    exclusive: true

                    KC.Action {
                        text: "Zoom Out"
                        icon.name: "zoom-out-symbolic"
                        displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                        onTriggered: segment.zoom = Math.max(0, segment.zoom - 10)
                    }
                    KC.Action {
                        displayComponent: QQC2.TextField {
                            Layout.fillWidth: false
                            Layout.preferredWidth: Platform.Units.gridUnit * 3
                            text: segment.zoom + "%"
                            inputMask: "000%"
                            validator: RegularExpressionValidator {
                                regularExpression: /[0-9]+%/
                            }
                            onAccepted: {
                                const cleaned = String(text).replace(/%/g, '').trim();
                                print(cleaned)
                                const num = Number(cleaned);
                                if (Number.isFinite(num)) {
                                    segment.zoom = Math.min(200, Math.max(0, num));
                                }
                            }
                        }
                    }
                    KC.Action {
                        text: "Zoom In"
                        icon.name: "zoom-in-symbolic"
                        displayHint: root.buttonDisplay === QQC2.AbstractButton.IconOnly ? KL.DisplayHint.IconOnly : KL.DisplayHint.NoPreference
                        onTriggered: segment.zoom = Math.min(200, segment.zoom + 10)
                    }
                }
            }
        }
        Forms.FormGroup {
            title: KI18n.i18nc("@title", "Button Display")
            Forms.FormEntry {
                contentItem: QQC2.Label {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@info", "Buttons and ToolButtons can be set to display their content in different alignments.\n\nNote: not all buttons will support all display styles.")
                    wrapMode: Text.Wrap
                }
            }
            Forms.FormEntry {
                contentItem: QQC2.RadioButton {
                    text: KI18n.i18nc("@option:radio", "TextBesideIcon")
                    checked: root.buttonDisplay === QQC2.AbstractButton.TextBesideIcon
                    onToggled: root.buttonDisplay = QQC2.AbstractButton.TextBesideIcon
                }
            }
            Forms.FormEntry {
                contentItem: QQC2.RadioButton {
                    text: KI18n.i18nc("@option:radio", "IconOnly")
                    checked: root.buttonDisplay === QQC2.AbstractButton.IconOnly
                    onToggled: root.buttonDisplay = QQC2.AbstractButton.IconOnly
                }
            }
            Forms.FormEntry {
                contentItem: QQC2.RadioButton {
                    text: KI18n.i18nc("@option:radio", "TextOnly")
                    checked: root.buttonDisplay === QQC2.AbstractButton.TextOnly
                    onToggled: root.buttonDisplay = QQC2.AbstractButton.TextOnly
                }
            }
            Forms.FormEntry {
                contentItem: QQC2.RadioButton {
                    text: KI18n.i18nc("@option:radio", "TextUnderIcon")
                    checked: root.buttonDisplay === QQC2.AbstractButton.TextUnderIcon
                    onToggled: root.buttonDisplay = QQC2.AbstractButton.TextUnderIcon
                }
            }
        }
        Forms.FormGroup {
            title: KI18n.i18nc("@title", "URL Button")
            Forms.FormEntry {
                contentItem: QQC2.Label {
                    Layout.fillWidth: true
                    text: KI18n.i18nc("@info", "Kirigami also provides a UrlButton which can be used to create clickable links.")
                    wrapMode: Text.Wrap
                }
            }
            Forms.FormEntry {
                contentItem: KC.UrlButton {
                    text: KI18n.i18nc("@label", "URL Button")
                    url: "https://kde.org/"
                }
            }
        }
    }

    Component {
        id: buttonMenu
        QQC2.Menu {
            QQC2.Action {
                text: KI18n.i18nc("@action:inmenu", "Action 1")
            }
            QQC2.Action {
                text: KI18n.i18nc("@action:inmenu", "Action 2")
            }
            QQC2.Action {
                text: KI18n.i18nc("@action:inmenu", "Action 3")
            }
        }
    }
}
