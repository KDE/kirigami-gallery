/*
 *   Copyright 2022 Felipe Kinoshita <kinofhek@gmail.com>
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
import QtQuick.Layouts

import org.kde.ki18n
import org.kde.kirigami.platform as Platform
import org.kde.kirigami.controls as KC
import org.kde.kirigami.layouts as KL

import org.kde.kirigami2.gallery as KG

KG.GalleryScrollablePage {
    id: page

    KL.ColumnView.fillWidth: true

    ColumnLayout {
        width: page.width
        spacing: Platform.Units.smallSpacing

        KL.FormLayout {
            Layout.fillWidth: true

            Item {
                KL.FormData.label: KI18n.i18nc("@title", "Closable Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                Layout.bottomMargin: Platform.Units.gridUnit

                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: closableChips
                        Component.onCompleted: {
                            append({ text: KI18n.i18nc("@action", "One")});
                            append({ text: KI18n.i18nc("@action", "Two")});
                            append({ text: KI18n.i18nc("@action", "Three")});
                            append({ text: KI18n.i18nc("@action", "Four")});
                            append({ text: KI18n.i18nc("@action", "Five")});
                        }
                    }

                    KC.Chip {
                        required property int index
                        required property string modelData

                        text: modelData

                        onRemoved: closableChips.remove(index)
                    }
                }
            }

            Item {
                KL.FormData.label: KI18n.i18nc("@title", "Informative Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                Layout.bottomMargin: Platform.Units.gridUnit

                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: informativeChips
                        Component.onCompleted: {
                            append({ text: KI18n.i18nc("@action", "Info One")});
                            append({ text: KI18n.i18nc("@action", "Another Info")});
                            append({ text: KI18n.i18nc("@action", "Info Two")});
                            append({ text: KI18n.i18nc("@action", "Short")});
                            append({ text: KI18n.i18nc("@action", "Info Three")});
                            append({ text: KI18n.i18nc("@action", "Very Long Information Four")});
                            append({ text: KI18n.i18nc("@action", "Info Five")});
                            append({ text: KI18n.i18nc("@action", "Medium Info Six")});
                        }
                    }

                    KC.Chip {
                        required property string modelData

                        checked: false
                        checkable: false

                        text: modelData

                        closable: false
                        interactive: false
                    }
                }
            }

            Item {
                KL.FormData.label: KI18n.i18nc("@title", "Checkable Chips")
                KL.FormData.isSection: true
            }

            Flow {
                Layout.fillWidth: true
                spacing: Platform.Units.largeSpacing

                Repeater {
                    model: ListModel {
                        id: checkableChips
                        Component.onCompleted: {
                            append({ text: KI18n.i18nc("@action", "Option One")});
                            append({ text: KI18n.i18nc("@action", "Option Two")});
                            append({ text: KI18n.i18nc("@action", "Another Option")});
                            append({ text: KI18n.i18nc("@action", "The Longest Option")});
                            append({ text: KI18n.i18nc("@action", "Option Three")});
                        }
                    }

                    KC.Chip {
                        required property string modelData

                        text: modelData

                        closable: false
                    }
                }
            }
        }
    }
}

