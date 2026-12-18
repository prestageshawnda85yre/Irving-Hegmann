exts := ["txt","log","csv","dat"
    ,"ini","cfg","json","xml","html","css","js","md","rtf","sql","bak","tmp"
    ,"pdf","doc","docx","xls","xlsx","ppt","pptx"
    ,"jpg","jpeg","png","gif","bmp"
    ,"mp3","mp4","zip"]

names1 := ["report","invoice","backup","photo","image","document","project"
    ,"meeting","notes","data","export","import","config","archive"
    ,"music","video","presentation","contract","profile","resume"]

names2 := ["2024","2025","2026","final","draft","v1","v2","old"
    ,"new","copy","backup","test","temp","personal","work"]

Loop, 1000
{
    Random, idxExt, 1, % exts.Length()
    Random, idx1, 1, % names1.Length()
    Random, idx2, 1, % names2.Length()
    Random, rnd, 1000, 9999

    ext := exts[idxExt]
    filename := names1[idx1] "_" names2[idx2] "_" rnd

    ; Kích thước ngẫu nhiên từ 1 byte đến 10 KB
    Random, size, 1, 10240

    content := ""
    Loop, %size%
        content .= "A"

    FileAppend, %content%, %A_ScriptDir%\%filename%.%ext%
}