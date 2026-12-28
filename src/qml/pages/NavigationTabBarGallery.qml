// Copyright 2023 Joshua Goins <josh@redstrate.com>
//
// SPDX-License-Identifier: LGPL-2.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2

import org.kde.ki18n
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryPage {
    id: root

    KL.ColumnView.fillWidth: true

    QQC2.SwipeView {
        id: swipeView
        anchors.fill: parent
        clip: true
        onCurrentIndexChanged: navBar.currentIndex = currentIndex
        KC.Page {
            id: worldPage
            title: KI18n.i18nc("@title", "World")
            QQC2.Label {
                anchors.centerIn: parent
                text: KI18n.i18nc("@info", "Current Page: World")
            }
        }
        KC.Page {
            id: timersPage
            title: KI18n.i18nc("@title", "Timers")
            QQC2.Label {
                anchors.centerIn: parent
                text: KI18n.i18nc("@info", "Current Page: Timers")
            }
        }
        KC.Page {
            id: stopwatchPage
            title: KI18n.i18nc("@title", "Stopwatch")
            QQC2.Label {
                anchors.centerIn: parent
                text: KI18n.i18nc("@info", "Current Page: Stopwatch")
            }
        }
        KC.Page {
            id: alarmsPage
            title: KI18n.i18nc("@title", "Alarms")
            QQC2.Label {
                anchors.centerIn: parent
                text: KI18n.i18nc("@info", "Current Page: Alarms")
            }
        }
    }

    footer: KC.NavigationTabBar {
        id: navBar
        actions: [
            KC.Action {
                icon.name: "globe"
                text: KI18n.i18nc("@action", "World")
                checked: true
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "player-time"
                text: KI18n.i18nc("@action", "Timers")
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "chronometer"
                text: KI18n.i18nc("@action", "Stopwatch")
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "notifications"
                text: KI18n.i18nc("@action", "Alarms")
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            }
        ]
    }
}
