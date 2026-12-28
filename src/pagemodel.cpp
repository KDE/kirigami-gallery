/*
 *   SPDX-FileCopyrightText: 2026 James Graham <james.h.graham@protonmail,com>
 *
 *   SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
 */

#include "pagemodel.h"

#include <QFile>
#include <QJsonObject>

using namespace Qt::Literals::StringLiterals;

PageModel::PageModel(QObject *parent)
    : QAbstractListModel(parent)
{
    QFile file(":/qt/qml/org/kde/kirigami2/gallery/page-data.json"_L1);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        return;
    }
    const auto infoSheetData = file.readAll();
    file.close();

    QJsonDocument data = QJsonDocument::fromJson(infoSheetData);
    if (data.isEmpty()) {
        return;
    }
    m_pageInfo = data.object().toVariantMap();
}

QVariant PageModel::data(const QModelIndex &index, int role) const
{
    if (!checkIndex(index,
                    QAbstractItemModel::CheckIndexOption::IndexIsValid | QAbstractItemModel::CheckIndexOption::ParentIsInvalid
                        | QAbstractItemModel::CheckIndexOption::DoNotUseParent)
        || index.column() != 0) {
        return {};
    }

    auto entry = m_pageInfo[m_pageInfo.keys()[index.row()]].toMap();
    switch (role) {
    case TitleRole:
        return entry.value("title"_L1, QString());
    case DescriptionRole:
        return entry.value("description"_L1, QString());
    case CategoryRole:
        return entry.value("category"_L1, QString());
    case PageComponentRole:
        return m_pageInfo.keys()[index.row()];
    case ImageUrlRole: {
        auto file = entry.value("imageUrl"_L1, QString()).toString();
        if (file.isEmpty()) {
            return {};
        }
        return QUrl("qrc:/qt/qml/org/kde/kirigami2/gallery/img/%1"_L1.arg(file));
    }
    case SourceUrlRole:
        return entry.value("sourceUrl"_L1, QUrl());
    case APIUrlRole:
        return entry.value("apiUrl"_L1, QUrl());
    }
    return {};
}

int PageModel::rowCount(const QModelIndex &parent) const
{
    return parent.isValid() ? 0 : m_pageInfo.size();
}

QHash<int, QByteArray> PageModel::roleNames() const
{
    return {
        {TitleRole, "title"},
        {DescriptionRole, "description"},
        {CategoryRole, "category"},
        {PageComponentRole, "pageComponent"},
        {ImageUrlRole, "imageUrl"},
        {SourceUrlRole, "sourceUrl"},
        {APIUrlRole, "apiUrl"},
    };
}

#include "moc_pagemodel.cpp"
