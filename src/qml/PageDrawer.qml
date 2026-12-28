/*
 *  SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail.com>
 *
 *  SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts

import org.kde.coreaddons as Core
import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KC.ScrollablePage {
    id: root

    property string filterText: ""

    KL.ColumnView.maximumWidth: Platform.Units.gridUnit * 12
    KL.ColumnView.minimumWidth: Platform.Units.gridUnit * 12
    KL.ColumnView.pinned: true

    titleDelegate: RowLayout {
        KC.SearchField {
            Layout.fillWidth: true
            onTextEdited: root.filterText = text
        }
        QQC2.ToolButton {
            text: KI18n.i18nc("@action: show the application about page", "About")
            icon.name: "help-about-symbolic"
            display: QQC2.ToolButton.IconOnly
            onClicked: {
                const stack = (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).pageStack;
                if (!stack) {
                    return;
                }
                if (stack.depth > 1) {
                    stack.pop();
                }
                stack.push(Qt.createComponent('org.kde.kirigami.controls', 'AboutPage'), {
                    aboutData: Core.AboutData
                });
            }
        }
    }
    ListView {
        id: pageList
        model: KG.PageSortFilterModel {
            filterText: root.filterText
            sourceModel: KG.PageModel {}
        }
        delegate: QQC2.ItemDelegate {
            id: pageDelegate
            required property string title
            required property string description
            required property string pageComponent
            required property url imageUrl
            required property url sourceUrl
            required property url apiUrl
            text: title
            width: ListView.view.width
            contentItem: RowLayout {
                KC.Avatar {
                    source: pageDelegate.imageUrl
                    implicitWidth: Platform.Units.iconSizes.medium
                    implicitHeight: Platform.Units.iconSizes.medium
                }
                QQC2.Label {
                    Layout.fillWidth: true
                    text: pageDelegate.text
                }
            }
            onClicked: {
                const stack = (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).pageStack;
                if (!stack) {
                    return;
                }
                if (stack.depth > 1) {
                    stack.pop();
                }
                stack.push(Qt.createComponent('org.kde.kirigami2.gallery', pageDelegate.pageComponent), {
                    title: pageDelegate.title,
                    description: pageDelegate.description,
                    sourceUrl: pageDelegate.sourceUrl,
                    apiUrl: pageDelegate.apiUrl
                });
            }
        }
        section.property: "category"
        section.delegate: KC.ListSectionHeader {
            required property string section
            width: ListView.view.width
            text: section
        }
    }
}
