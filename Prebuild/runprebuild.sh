#!/bin/sh
dotnet ../bin/prebuild.dll /target vs2026 /targetframework net10_0 /excludedir = "obj | bin" /file prebuild.xml
