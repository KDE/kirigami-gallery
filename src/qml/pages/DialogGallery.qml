/*
 *   Copyright 2021 Devin Lin <espidev@gmail.com>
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
import org.kde.kirigami.delegates as KDelegates
import org.kde.kirigami.dialogs as KD

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: root

    KL.ColumnView.fillWidth: true

    KD.PromptDialog {
        id: promptDialog
        title: KI18n.i18nc("@title", "Reset settings?")
        subtitle: KI18n.i18nc("@info", "The stored settings for the application will be deleted, with the defaults restored.")
        standardButtons: KD.Dialog.Ok | KD.Dialog.Cancel

        onAccepted: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Accepted"))
        onRejected: (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Rejected"))
    }

    KD.PromptDialog {
        id: textPromptDialog
        title: KI18n.i18nc("@title", "New Folder")

        standardButtons: KD.Dialog.NoButton
        customFooterActions: [
            KC.Action {
                text: KI18n.i18nc("@action", "Create Folder")
                icon.name: "dialog-ok"
                onTriggered: {
                    (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Created"));
                    textPromptDialog.close();
                }
            },
            KC.Action {
                text: KI18n.i18nc("@action", "Cancel")
                icon.name: "dialog-cancel"
                onTriggered: {
                    textPromptDialog.close();
                }
            }
        ]

        QQC2.TextField {
            placeholderText: KI18n.i18nc("@info", "Folder name...")
        }
    }

    KD.Dialog {
        id: selectDialog
        title: KI18n.i18nc("@title", "Alarm Snooze Length")
        preferredWidth: Platform.Units.gridUnit * 16

        ColumnLayout {
            spacing: 0
            Repeater {
                model: [
                    {name: KI18n.i18nc("@option", "1 minute"), value: 1},
                    {name: KI18n.i18nc("@option", "2 minutes"),value: 2},
                    {name: KI18n.i18nc("@option", "3 minutes"), value: 3},
                    {name: KI18n.i18nc("@option", "4 minutes"), value: 4},
                    {name: KI18n.i18nc("@option", "5 minutes"), value: 5},
                    {name: KI18n.i18nc("@option", "10 minutes"), value: 10},
                    {name: KI18n.i18nc("@option", "30 minutes"), value: 30},
                    {name: KI18n.i18nc("@option", "1 hour"), value: 60}
                ]
                delegate: QQC2.RadioDelegate {
                    required property string name
                    required property int value

                    Layout.fillWidth: true
                    topPadding: Platform.Units.smallSpacing * 2
                    bottomPadding: Platform.Units.smallSpacing * 2

                    text: name
                    checked: value == 1
                    onCheckedChanged: {
                        if (checked) {
                            (root.QQC2.ApplicationWindow.window as KC.ApplicationWindow).showPassiveNotification(KI18n.i18nc("@info", "Selected %1 with value %2", name, value));
                        }
                    }
                }
            }
        }
    }

    KD.Dialog {
        id: subtitleDialog
        title: KI18n.i18nc("@title", "Select Number")
        implicitWidth: Platform.Units.gridUnit * 16

        ColumnLayout {
            Repeater {
                model: 5
                delegate: KDelegates.RadioSubtitleDelegate {
                    required property int index

                    subtitle: KI18n.i18nc("@option", "Subtitle text")
                    text: index
                    Layout.fillWidth: true
                }
            }
        }
    }

    KD.Dialog {
        id: scrollableDialog
        title: KI18n.i18nc("@title", "Select Number")

        ListView {
            id: listView
            implicitWidth: Platform.Units.gridUnit * 16
            implicitHeight: Platform.Units.gridUnit * 16
            leftMargin: 0; rightMargin: 0; topMargin: 0; bottomMargin: 0;

            model: 100
            delegate: QQC2.RadioDelegate {
                required property int index

                topPadding: Platform.Units.smallSpacing * 2
                bottomPadding: Platform.Units.smallSpacing * 2
                implicitWidth: listView.width
                text: index
            }
        }
    }

    KD.PromptDialog {
        id: noFooterDialog
        title: KI18n.i18nc("@title", "No Footer Dialog")
        subtitle: KI18n.i18nc("@info", "This dialog has no footer buttons.<br/>It also has no close button.")

        standardButtons: KD.Dialog.NoButton
        showCloseButton: false
    }

    KD.MenuDialog {
        id: menuDialog
        title: KI18n.i18nc("@title", "Track Options")

        actions: [
            KC.Action {
                icon.name: "media-playback-start"
                text: KI18n.i18nc("@action", "Play")
                tooltip: KI18n.i18nc("@info", "Start playback of the selected track")
            },
            KC.Action {
                enabled: false
                icon.name: "document-open-folder"
                text: KI18n.i18nc("@action", "Show in folder")
                tooltip: KI18n.i18nc("@info", "Show the file for this song in the file manager")
            },
            KC.Action {
                icon.name: "documentinfo"
                text: KI18n.i18nc("@action", "View details")
                tooltip: KI18n.i18nc("@info", "Show track metadata")
            },
            KC.Action {
                icon.name: "list-add"
                text: KI18n.i18nc("@action", "Play next")
                tooltip: KI18n.i18nc("@info", "Add the track to the queue, right after the current track")
            },
            KC.Action {
                icon.name: "list-add"
                text: KI18n.i18nc("@action", "Add to queue")
                tooltip: KI18n.i18nc("@info", "Enqueue current track")
            }
        ]
    }

    ColumnLayout {
        spacing: Platform.Units.smallSpacing

        QQC2.Button {
            text: KI18n.i18nc("@action", "Prompt Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: promptDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Text Prompt Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: textPromptDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Selection Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: selectDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Selection Dialog with subtitles")
            Layout.alignment: Qt.AlignHCenter
            onClicked: subtitleDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Scrollable Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: scrollableDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "No Footer Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: noFooterDialog.open()
        }
        QQC2.Button {
            text: KI18n.i18nc("@action", "Menu Dialog")
            Layout.alignment: Qt.AlignHCenter
            onClicked: menuDialog.open()
        }
    }
}
