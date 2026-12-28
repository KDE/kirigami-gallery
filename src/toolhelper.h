/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#pragma once

#include <QAbstractItemModel>
#include <qqmlintegration.h>

class ToolHelper : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    /*!
     * \brief A QAbstractItemModel of all available color schemes.
     *
     * \sa QAbstractItemModel
     */
    Q_PROPERTY(QAbstractItemModel *colorSchemeModel READ colorSchemeModel CONSTANT)

public:
    ToolHelper(QObject *parent = nullptr);

    QAbstractItemModel *colorSchemeModel() const;

    /*!
     * \brief Activates the KColorScheme identified by the provided index.
     *
     * \sa KColorScheme
     */
    Q_INVOKABLE void applyColorScheme(int idx);

    /*!
     * \brief Get the row for the current color scheme.
     *
     * \sa KColorScheme
     */
    Q_INVOKABLE int indexForCurrentColorScheme();

    /*!
     * \brief Set the given Qt::LayoutDirection.
     *
     * \sa Qt::LayoutDirection
     */
    Q_INVOKABLE void setLayoutDirection(Qt::LayoutDirection direction);

    Q_INVOKABLE QString idForObject(QObject *object) const;
};
