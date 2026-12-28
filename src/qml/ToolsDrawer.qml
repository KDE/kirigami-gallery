/*
 *  SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail.com>
 *
 *  SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL
import org.kde.kirigami.forms as Forms

import org.kde.kirigami2.gallery as KG

KC.OverlayDrawer {
    id: root

    required property QQC2.ApplicationWindow window

    leftPadding: root.edge === Qt.LeftEdge ? parent.SafeArea.margins.left : 0
    topPadding: parent.SafeArea.margins.top
    rightPadding: root.edge === Qt.RightEdge ? parent.SafeArea.margins.right : 0
    bottomPadding: parent.SafeArea.margins.bottom

    modal: !(QQC2.ApplicationWindow.window as KC.ApplicationWindow).wideScreen
    onModalChanged: if (!modal) {
        root.open()
    }
    edge: Application.layoutDirection === Qt.RightToLeft ? Qt.LeftEdge : Qt.RightEdge

    contentItem: KL.HeaderFooterLayout {
        header: KC.AbstractApplicationHeader {
            contentItem: KC.Heading {
                text: KI18n.i18nc("@title", "Tools")
                elide: Text.ElideRight
            }
        }
        contentItem: Forms.Form {
            Forms.FormGroup {
                title: KI18n.i18nc("@title", "Color Scheme")
                implicitWidth: Platform.Units.gridUnit * 10
                Forms.FormEntry {
                    contentItem: QQC2.ComboBox {
                        Layout.fillWidth: true
                        textRole: "display"
                        valueRole: "display"
                        model: toolHelper.colorSchemeModel
                        Component.onCompleted: currentIndex = toolHelper.indexForCurrentColorScheme()
                        onCurrentValueChanged: toolHelper.applyColorScheme(currentIndex);
                    }
                }
            }
            Forms.FormGroup {
                title: KI18n.i18nc("@title", "Layout Direction")
                implicitWidth: Platform.Units.gridUnit * 10
                Forms.FormEntry {
                    contentItem: QQC2.RadioButton {
                        text: KI18n.i18nc("@option: left to right layout direction", "Left to Right")
                        checked: Application.layoutDirection === Qt.LeftToRight
                        onClicked: toolHelper.setLayoutDirection(Qt.LeftToRight)
                    }
                }
                Forms.FormEntry {
                    contentItem: QQC2.RadioButton {
                        text: KI18n.i18nc("@option: right to left layout direction", "Right to left")
                        checked: Application.layoutDirection === Qt.RightToLeft
                        onClicked: toolHelper.setLayoutDirection(Qt.RightToLeft)
                    }
                }
            }
            Forms.FormGroup {
                title: KI18n.i18nc("@title", "Focus")
                implicitWidth: Platform.Units.gridUnit * 10
                Forms.FormEntry {
                    title: KI18n.i18nc("@label", "Currently focussed item:")
                    contentItem: QQC2.Label {
                        Layout.fillWidth: true
                        text: toolHelper.idForObject(root.window.activeFocusControl)
                        elide: Qt.ElideRight
                    }
                }
            }
        }
    }

    KG.ToolHelper {
        id: toolHelper
    }
}
