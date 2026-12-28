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
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    header: QQC2.ToolBar {
        contentItem: KC.ActionToolBar {
            id: actionToolBar
            actions: [
                KC.Action {
                    id: textBesideAction
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Text Beside Icon")
                    checkable: true
                    checked: true
                    onCheckedChanged: {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextBesideIcon;
                            textUnderAction.checked = false;
                            textOnlyAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: textUnderAction
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Text Under Icon")
                    checkable: true
                    checked: false
                    onCheckedChanged: {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextUnderIcon;
                            textBesideAction.checked = false;
                            textOnlyAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: textOnlyAction
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Text Only")
                    checkable: true
                    checked: false
                    onCheckedChanged:  {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.TextOnly;
                            textUnderAction.checked = false;
                            textBesideAction.checked = false;
                            iconOnlyAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    id: iconOnlyAction
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Icon Only")
                    checkable: true
                    checked: false
                    onCheckedChanged:  {
                        if (checked) {
                            actionToolBar.display = QQC2.Button.IconOnly;
                            textUnderAction.checked = false;
                            textOnlyAction.checked = false;
                            textBesideAction.checked = false;
                        }
                    }
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Action 5")
                    displayHint:  KL.DisplayHint.AlwaysHide
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Action 6")
                    displayHint:  KL.DisplayHint.AlwaysHide
                },
                KC.Action {
                    icon.name: "document-edit"
                    text: KI18n.i18nc("@action", "Action 7")
                    displayHint:  KL.DisplayHint.AlwaysHide
                }
            ]
        }
    }

    ColumnLayout {
        anchors.centerIn: parent
        QQC2.Dial {
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.SpinBox {
            editable: true
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.ComboBox {
            model: [KI18n.i18nc("@option", "First"), KI18n.i18nc("@option", "Second"), KI18n.i18nc("@option", "Third")]
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.ComboBox {
            editable: true
            model: [KI18n.i18nc("@option", "First"), KI18n.i18nc("@option", "Second"), KI18n.i18nc("@option", "Third")]
            Layout.alignment: Qt.AlignHCenter
        }
        QQC2.GroupBox {
            title: KI18n.i18nc("@title", "Title")
            Layout.alignment: Qt.AlignHCenter

            ColumnLayout {
                id: options

                QQC2.RadioButton {
                    text: KI18n.i18nc("@option", "First")
                    checked: true
                }
                QQC2.RadioButton {
                    text: KI18n.i18nc("@option", "Second")
                    checked: false
                }
                QQC2.RadioButton {
                    text: KI18n.i18nc("@option", "Third")
                    checked: false
                }
            }
        }
        QQC2.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Platform.Settings.isMobile ? KI18n.i18nc("@info", "We are in mobile device mode") : KI18n.i18nc("@info", "We are not in mobile device mode")
        }
        QQC2.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Platform.Settings.tabletMode ? KI18n.i18nc("@info", "We are in tablet mode") : KI18n.i18nc("@info", "We are not in tablet mode")
        }
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Platform.Units.largeSpacing
            KC.UrlButton {
                id: urlButton
                property bool mirror: false
                text: KI18n.i18nc("@label", "URL Button")
                url: "https://kde.org/"
                Layout.alignment: Qt.AlignVCenter
                LayoutMirroring.enabled: mirror
            }
            QQC2.Button {
                text: KI18n.i18nc("@action", "Toggle URL Button mirroring")
                Layout.alignment: Qt.AlignVCenter
                onClicked: urlButton.mirror = !urlButton.mirror
            }
        }
    }
}
