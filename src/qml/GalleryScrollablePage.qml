/*
 *  SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail.com>
 *
 *  SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Effects

import org.kde.kirigami.platform as Platform
import org.kde.kirigami.primitives as Primitives
import org.kde.kirigami.controls as KC
import org.kde.kirigami.dialogs as KD

/*!
  \qmltype GaleryPage
  \inqmlmodule org.kde.kirigami2.gallery
  \inherits ScrollablePage

  \brief Base for creating scrollable pages in Kirigami-Gallery.

  This is a \c Kirigami.ScrollablePage with additional properties to allow the page
  info to be populated.
 */
KC.ScrollablePage {
    id: root

    /*!
      \brief A description of the gallery page.
     */
    property string description

    /*!
     \ brief URL pointing *to the source code of this page.
     */
    property url sourceUrl

    /*!
      \brief URL pointing to the relevant api.kde.org documentation.
     */
    property url apiUrl

    titleDelegate: RowLayout {
        KC.Heading {
            text: root.title
        }
        QQC2.ToolButton {
            text: "Info"
            icon.name: "documentinfo"
            display: QQC2.ToolButton.IconOnly

            onClicked: (Qt.createComponent('org.kde.kirigami2.gallery', 'InfoDialog').createObject(QQC2.Overlay.overlay, {
                page: root
            }) as KD.Dialog).open()
        }
    }
}
