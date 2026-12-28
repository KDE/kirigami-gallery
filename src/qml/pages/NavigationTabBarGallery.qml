// Copyright 2023 Joshua Goins <josh@redstrate.com>
//
// SPDX-License-Identifier: LGPL-2.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2

import org.kde.kirigami.platform as Platform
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
            title: "World"
            QQC2.Label {
                anchors.centerIn: parent
                text: "Current Page: World"
            }
        }
        KC.Page {
            id: timersPage
            title: "Timers"
            QQC2.Label {
                anchors.centerIn: parent
                text: "Current Page: Timers"
            }
        }
        KC.Page {
            id: stopwatchPage
            title: "Stopwatch"
            QQC2.Label {
                anchors.centerIn: parent
                text: "Current Page: Stopwatch"
            }
        }
        KC.Page {
            id: alarmsPage
            title: "Alarms"
            QQC2.Label {
                anchors.centerIn: parent
                text: "Current Page: Alarms"
            }
        }
    }

    footer: KC.NavigationTabBar {
        id: navBar
        actions: [
            KC.Action {
                icon.name: "globe"
                text: "World"
                checked: true
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "player-time"
                text: "Timers"
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "chronometer"
                text: "Stopwatch"
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            },
            KC.Action {
                icon.name: "notifications"
                text: "Alarms"
                onTriggered: swipeView.currentIndex = navBar.currentIndex
            }
        ]
    }
}
