/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#include "pagesortfiltermodel.h"

#include "pagemodel.h"
#include <qnamespace.h>

PageSortFilterModel::PageSortFilterModel(QObject *parent)
    : QSortFilterProxyModel(parent)
{
    sort(0);
}

QString PageSortFilterModel::filterText() const
{
    return m_filterText;
}

void PageSortFilterModel::setFilterText(const QString &text)
{
    if (text.compare(m_filterText) == 0) {
        return;
    }
    beginFilterChange();
    m_filterText = text;
    Q_EMIT filterTextChanged();
    endFilterChange(QSortFilterProxyModel::Direction::Rows);
}

bool PageSortFilterModel::lessThan(const QModelIndex &source_left, const QModelIndex &source_right) const
{
    return source_left.data(PageModel::CategoryRole).toString().compare(source_right.data(PageModel::CategoryRole).toString()) < 0;
}

bool PageSortFilterModel::filterAcceptsRow(int source_row, const QModelIndex &source_parent) const
{
    const auto index = sourceModel()->index(source_row, 0, source_parent);
    return index.data(PageModel::TitleRole).toString().contains(m_filterText, Qt::CaseInsensitive);
}

#include "moc_pagesortfiltermodel.cpp"
