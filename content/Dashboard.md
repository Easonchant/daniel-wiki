# 📊 Study Vault Dashboard

> 需要安裝 **Dataview** 插件（Community Plugins → Dataview）才能顯示動態內容。

---

## 🗂️ 各課程筆記數量

```dataview
TABLE length(rows) AS "筆記數"
FROM ""
WHERE file.folder != "BEFORE_SLEEP_WATCH" AND file.name != "Dashboard" AND file.name != "_index" AND !contains(file.name, "MOC") AND !contains(file.name, "錯題") AND file.ext = "md"
GROUP BY file.folder AS "課程"
SORT file.folder ASC
```

---

## ❌ 錯題本（SRS 卡片）

```dataview
TABLE file.path AS "檔案", length(file.tags) AS "Tags"
FROM #flashcards
SORT file.folder ASC
```

---

## 🌙 最近的 Before Sleep Watch

```dataview
TABLE file.mtime AS "日期"
FROM "BEFORE_SLEEP_WATCH"
SORT file.name DESC
LIMIT 7
```

---

## 📝 最近更新的筆記

```dataview
TABLE file.mtime AS "最後修改"
FROM ""
WHERE file.folder != "BEFORE_SLEEP_WATCH" AND file.name != "Dashboard" AND file.name != "_index"
SORT file.mtime DESC
LIMIT 10
```

---

## 🔗 快速導航

| 課程 | MOC | 錯題 |
|---|---|---|
| ECON3334 | [[ECON3334/MOC]] | [[ECON3334/錯題]] |
| ECON3014 | [[ECON3014/MOC]] | [[ECON3014/錯題]] |
| ACCT2200 | [[ACCT2200/MOC]] | [[ACCT2200/錯題]] |
| COMP1945 | [[COMP1945/MOC]] | [[COMP1945/錯題]] |
| SOSC1960 | — | [[SOSC1960/錯題]] |
| 跨課程索引 | [[_index_master]] | — |
