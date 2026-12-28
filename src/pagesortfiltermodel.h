/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#pragma once

#include <QSortFilterProxyModel>
#include <qqmlintegration.h>

class PageSortFilterModel : public QSortFilterProxyModel
{
    Q_OBJECT
    QML_ELEMENT

    /*!
     * \brief The text to used to filter the pages.
     */
    Q_PROPERTY(QString filterText READ filterText WRITE setFilterText NOTIFY filterTextChanged)

public:
    explicit PageSortFilterModel(QObject *parent = nullptr);

    [[nodiscard]] QString filterText() const;
    void setFilterText(const QString &text);

protected:
    /*!
     * \brief Returns true if the value of source_left is less than source_right.
     *
     * \sa QSortFilterProxyModel::lessThan
     */
    [[nodiscard]] bool lessThan(const QModelIndex &source_left, const QModelIndex &source_right) const override;

    /*!
     * \brief Whether a row should be shown out or not.
     *
     * \sa QSortFilterProxyModel::filterAcceptsRow
     */
    [[nodiscard]] bool filterAcceptsRow(int source_row, const QModelIndex &source_parent) const override;

Q_SIGNALS:
    void filterTextChanged();

private:
    QString m_filterText;
};
