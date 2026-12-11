REPLIGO READER 4.2.9 - REVERSE ENGINEERED SOURCE

This archive contains two representations of the original application:

1. apktool/smali:
   Android Smali disassembly. Use this to verify actual bytecode behavior.

2. jadx/com/cerience/reader:
   Decompiled Java source. Use this to understand class structure and algorithms.

IMPORTANT CLASSES:

- blocker/Blocker
- blocker/ReflowBlockObj
- blocker/ImageColl
- render/RenderContext
- render/ImageObj
- render/EncodedImage
- render/RenderComps
- pdf/CpdfRender
- pdf/CpdfRender$PageCache
- pdf/RenderOutputDev
- app/RenderView

PROJECT GOAL:

Build a new native Android PDF reader with IMAGE-FIRST REFLOW.

The original scanned page images must remain the primary reading content.
OCR is only an auxiliary layer for search, text selection, copying and TTS.

Preserve original image proportions, tables, diagrams, clipping,
rotation, reading order and document layout.

Do not assume that every decompiled Java method is accurate.
When behavior is uncertain, verify it against the Smali source.

This is a reference code archive, not a request to copy the original
application or its proprietary implementation wholesale.
