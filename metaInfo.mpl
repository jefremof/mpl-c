"control" use
"algorithm" use
"JSON" use
"String" use
"Array" use
"HashTable" use


convertStringArray: [
    source:;
    result: JSON Array;
    source [toString stringAsJSON @result.append] each
    result arrayAsJSON
];

serializeDependenciesTable: [
    source:; # String String Array HashTable
    result: String JSON HashTable;
    source.iter [
        entry:;
        entry.key entry.value convertStringArray @result.insert
    ] each
    result
];

convertDeclaration: [
    source:;
    result: String JSON HashTable;
    "file" toString source.file toString stringAsJSON @result.insert
    "line" toString source.line Int64 cast intAsJSON @result.insert
    "column" toString source.column Int64 cast intAsJSON @result.insert
    result
];

convertDeclarationArray: [
    source:;
    result: JSON Array;
    source [convertDeclaration objectAsJSON @result.append] each
    result arrayAsJSON
];

serializeGlobals: [
    source:; # String GlobalDeclaration Array HashTable
    result: String JSON HashTable;
    source.iter [
        entry:;
        entry.key entry.value convertDeclarationArray @result.insert
    ] each
    result
];

serializeMetaInfoStorage: [
    source:;
    fieldsSerialized: {
        dependenciesTable: source.dependenciesTable serializeDependenciesTable objectAsJSON;
        globals: source.globals serializeGlobals objectAsJSON;
    };
    root: String JSON HashTable;
    "dependencies" toString fieldsSerialized.dependenciesTable @root.insert
    "globals" toString fieldsSerialized.globals @root.insert
    root
];


serializeMetaInfo: [
    serializeMetaInfoStorage objectAsJSON saveJSONToString
];

GlobalDeclaration: [{
    file: String;
    line: Int32;
    column: Int32;
}];

MetaInfoStorage: [{
    dependenciesTable: String String Array HashTable;
    globals: String GlobalDeclaration Array HashTable;
}];