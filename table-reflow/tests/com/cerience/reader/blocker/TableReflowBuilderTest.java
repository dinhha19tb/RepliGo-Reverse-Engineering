package com.cerience.reader.blocker;
import java.util.Vector;

public final class TableReflowBuilderTest {
  public static void main(String[] args) throws Exception {
    testCellsAndVietnamese(); testWrappedCellLinesMerged(); testTable2ColumnPairOrder(); testFallback(); testSelectionCoordinates();
    testNearestBaselineLookup();
    testBinaryIntervalLookup(); testRasterOnlyColumnInference(); testCompactHeaderDetection();
    System.out.println("TableReflowBuilder tests: PASS");
  }
  private static void testCellsAndVietnamese() throws Exception {
    Blocker owner=new Blocker();
    BlockObj table=new BlockObj(100,100,400,300,0,-1,3,0,0);
    for(int x:new int[]{100,200,300,400}) table.AddObj(new PathColl(x,100,x,300,false,true));
    for(int y:new int[]{100,200,300}) table.AddObj(new PathColl(100,y,400,y,true,false));
    table.AddObj(line(150,new String[]{"STT","Dấu hiệu:","Tiêu chuẩn"}));
    table.AddObj(line(250,new String[]{"1","khí phế thũng","giảm thông khí"}));
    owner.blocks.addElement(table);
    Vector out=TableReflowBuilder.prepare(owner);
    String[] headings={"STT:","Dấu hiệu:","Tiêu chuẩn:"};
    String[] values={"1","khí phế thũng","giảm thông khí"};
    check(out.size()==7,"original table and separate highlighted heading/data blocks expected, got "+out.size());
    check(out.elementAt(0)==table,"original table must remain first and unchanged");
    int previousTop=Integer.MIN_VALUE;
    for(int i=0;i<3;i++){
      BlockObj headingBlock=(BlockObj)out.elementAt(1+i*2);
      BlockObj dataBlock=(BlockObj)out.elementAt(2+i*2);
      check(headingBlock.type==1 && dataBlock.type==1,"heading and data must be text blocks");
      check(headingBlock.backgroundColor==TableReflowBuilder.HEADER_BACKGROUND_COLOR,
          "heading must have its own visible highlight background");
      check(dataBlock.backgroundColor==-1,"data block must keep the source transparent background");
      check(headingBlock.yBegin>=previousTop,"heading block "+i+" is not stacked in reading order");
      check(dataBlock.yBegin>=headingBlock.yBegin,"data block must follow its heading");
      check(dataBlock.yEnd>dataBlock.yBegin,"data block has invalid vertical bounds");
      previousTop=dataBlock.yEnd;
      check(headingBlock.objs.size()==1 && dataBlock.objs.size()==1,
          "heading and data must be separate Reflow blocks");
      TextLineObj heading=(TextLineObj)headingBlock.objs.elementAt(0);
      TextLineObj value=(TextLineObj)dataBlock.objs.elementAt(0);
      check(headings[i].equals(read(heading)),"cell "+i+" heading must end with one colon: "+read(heading));
      check((heading.firstWord.firstChar.flags&0x80)!=0,"heading source line lacks a hard Reflow line-break marker");
      check(countChar(read(heading),':')==1,"each table heading must contain exactly one colon: "+read(heading));
      CharObj colon=heading.lastWord.lastChar;
      check(colon.unicodeValue==':',"heading must end in a colon");
      check(values[i].equals(read(value)),"cell "+i+" data mismatch: "+read(value));
      check(heading.yBegin<value.yBegin,"cell "+i+" heading must appear before its data");
    }
    check(owner.blocks.size()==1 && table.objs.size()==9,"source page objects were mutated");
    int[] frame=TableReflowBuilder.computeFrameBounds(240,310,12,600);
    check(frame[0]==12 && frame[2]==588,"frame did not use the full Reflow content width");
    check(frame[1]==237 && frame[3]==313,"frame did not use Reflow-space vertical bounds");
    int[] narrow=TableReflowBuilder.computeFrameBounds(1,0,20,24);
    check(narrow[0]==11 && narrow[2]==13,"narrow viewport frame must stay inside the viewport");
    check(narrow[1]==0 && narrow[3]>narrow[1],"frame must have a visible non-negative height");
    int[] tiny=TableReflowBuilder.computeFrameBounds(0,0,8,1);
    check(tiny[0]==0 && tiny[2]==2,"degenerate viewport must still produce valid non-zero width");
    check(TableReflowBuilder.mapOutputToSource(150,2,1,50)==50,
        "output X/Y coordinate was not inverted through the Reflow transform");
    check(TableReflowBuilder.mapOutputToSource(260,3,2,20)==160,
        "fractional Reflow transform was not inverted correctly");
    check(TableReflowBuilder.frameVerticalTop(true,237,310)==237,"first cell side edge must start at the table top edge");
    check(TableReflowBuilder.frameVerticalTop(false,400,313)==313,"following side edge must join the previous cell divider");
    try {
      java.lang.reflect.Field boundsField=TableReflowBuilder.class.getDeclaredField("SOURCE_BOUNDS");
      boundsField.setAccessible(true);
      java.util.Map bounds=(java.util.Map)boundsField.get(null);
      int[] markerBounds=(int[])bounds.get(out.elementAt(1));
      check(markerBounds!=null && markerBounds.length>=7,"table marker metadata missing");
      check(markerBounds[4]==1,"first reflow cell must start the outer rectangle at its top edge");
      check(markerBounds[5]==0,"first reflow cell must leave the outer rectangle open at the bottom");
      check(markerBounds[6]==-1,"source marker was not retained for long-press hit testing");
      int[] lastCellBounds=(int[])bounds.get(out.elementAt(6));
      check(lastCellBounds!=null && lastCellBounds[5]==1,
          "last reflow cell must close the outer rectangle at its bottom edge");
      check(lastCellBounds[4]==0,"only the first cell may draw the outer top edge");
    } catch (Exception e) { throw new AssertionError("could not inspect source marker metadata",e); }
  }
  private static void testWrappedCellLinesMerged() throws Exception {
    Blocker owner=new Blocker();
    BlockObj table=new BlockObj(100,100,400,300,0,-1,3,0,0);
    for(int x:new int[]{100,200,300,400}) table.AddObj(new PathColl(x,100,x,300,false,true));
    for(int y:new int[]{100,200,300}) table.AddObj(new PathColl(100,y,400,y,true,false));
    table.AddObj(line(150,new String[]{"A:","B:","C:"}));
    table.AddObj(line(165,new String[]{"bc","de","fg"}));
    table.AddObj(line(225,new String[]{"Abc","Ghi","Mno"}));
    table.AddObj(line(250,new String[]{"def","Jkl","Pqr"}));
    owner.blocks.addElement(table);
    Vector out=TableReflowBuilder.prepare(owner);
    check(out.size()==7,"three separate heading/data pairs expected, got "+out.size());
    String[] expected={"Abcdef","GhiJkl","MnoPqr"};
    for(int i=0;i<3;i++) {
      BlockObj headingBlock=(BlockObj)out.elementAt(1+i*2);
      BlockObj dataBlock=(BlockObj)out.elementAt(2+i*2);
      check(headingBlock.backgroundColor==TableReflowBuilder.HEADER_BACKGROUND_COLOR,"wrapped heading must retain highlight background");
      check(headingBlock.objs.size()==2 && dataBlock.objs.size()==2,
          "each original visual baseline must remain a separate TextLineObj inside the same Reflow block");
      TextLineObj headingFirst=(TextLineObj)headingBlock.objs.elementAt(0);
      TextLineObj headingSecond=(TextLineObj)headingBlock.objs.elementAt(1);
      String[] expectedHeadings={"Abc:","Bde:","Cfg:"};
      check(expectedHeadings[i].equals(read(headingBlock)),
          "source heading lines must retain reading order; expected "+expectedHeadings[i]+" got "+read(headingBlock));
      check(countChar(read(headingBlock),':')==1,"heading must contain exactly one colon: "+read(headingBlock));
      check((headingFirst.firstWord.firstChar.flags&0x80)!=0,"first heading line must mark the cell start");
      check((headingSecond.firstWord.firstChar.flags&0x80)==0,
          "a visual source wrap must not become a new hard paragraph start");
      TextLineObj dataFirst=(TextLineObj)dataBlock.objs.elementAt(0);
      TextLineObj dataSecond=(TextLineObj)dataBlock.objs.elementAt(1);
      check(expected[i].equals(read(dataBlock)),
          "source data lines must retain reading order; expected "+expected[i]+" got "+read(dataBlock));
      check((dataFirst.firstWord.firstChar.flags&0x80)!=0,
          "first data line must mark the cell start");
      check((dataSecond.firstWord.firstChar.flags&0x80)==0,
          "a visual data wrap must not become a new hard paragraph start");
      check(dataFirst.baseline<dataSecond.baseline,
          "source visual baselines must remain ordered instead of being flattened into synthetic X coordinates");
    }
  }
  private static void testTable2ColumnPairOrder() throws Exception {
    Blocker owner=new Blocker();
    BlockObj table=new BlockObj(100,100,300,250,0,-1,3,0,0);
    for(int x:new int[]{100,200,300}) table.AddObj(new PathColl(x,100,x,250,false,true));
    for(int y:new int[]{100,150,200,250}) table.AddObj(new PathColl(100,y,300,y,true,false));
    table.AddObj(line(125,new String[]{"H1:","H2:"}));
    table.AddObj(line(175,new String[]{"A1","B1"}));
    table.AddObj(line(225,new String[]{"A2","B2"}));
    owner.blocks.addElement(table);

    Vector out=TableReflowBuilder.prepare(owner);
    check(out.size()==7,"two-column/two-row Table 2 must produce two headings and four data cells; got "+out.size());
    String[] expected={"H1:","A1","A2","H2:","B1","B2"};
    for(int i=0;i<expected.length;i++) {
      BlockObj block=(BlockObj)out.elementAt(i+1);
      check(block.type==1,"Table-2 item "+i+" must be a text block");
      check(expected[i].equals(read(block)),
          "Table-2 column-pair order mismatch at item "+i+": expected "+expected[i]+" got "+read(block));
      if(i==0 || i==3)
        check(block.backgroundColor==TableReflowBuilder.HEADER_BACKGROUND_COLOR,
            "column heading must keep its independent highlight background");
      else
        check(block.backgroundColor==-1,"cell content must keep its source background");
    }
  }

  private static int countChar(String value,char target) {
    int count=0;
    for(int i=0;i<value.length();i++) if(value.charAt(i)==target) count++;
    return count;
  }
  private static void testRasterOnlyColumnInference() throws Exception {
    Blocker owner=new Blocker();
    BlockObj table=new BlockObj(100,100,500,300,0,-1,3,0,0);
    // Only the outside vertical rules are vector paths. The three inner
    // dividers are assumed to be part of the scanned page image.
    table.AddObj(new PathColl(100,100,100,300,false,true));
    table.AddObj(new PathColl(500,100,500,300,false,true));
    for(int y:new int[]{100,200,300}) table.AddObj(new PathColl(100,y,500,y,true,false));
    String[] headers={"Stage:","HBeAg:","Features:","Treatment:"};
    String[] values={"Immune","Positive","ALT normal","Monitor"};
    // PDF extraction may place all four cells on each shared baseline in
    // ONE TextLineObj. The large inter-column gutters are the only clue.
    table.AddObj(line(150,headers));
    table.AddObj(line(250,values));
    owner.blocks.addElement(table);
    Vector out=TableReflowBuilder.prepare(owner);
    check(out.size()==9,
        "four-column Table 2 must be generated when inner vertical rules are raster-only; got "+out.size());
    check(out.elementAt(0)==table,"original Table 1 block must remain first");
    int[] expected={199,299,399};
    java.util.List<Integer> inferred=TableReflowBuilder.inferColumnBounds(
        tableLines(table),100,500);
    check(inferred.size()==5,"expected four inferred columns, got "+inferred);
    for(int i=0;i<expected.length;i++)
      check(Math.abs(inferred.get(i+1).intValue()-expected[i])<=1,
          "wrong inferred divider at column "+i+": "+inferred);
    check(owner.blocks.size()==1 && table.objs.size()==7,
        "raster-only inference must not mutate the original table block");
  }
  private static java.util.List<Object> tableLines(BlockObj table) {
    java.util.List<Object> result=new java.util.ArrayList<Object>();
    for(Object o:table.objs) if(o instanceof TextLineObj) result.add(o);
    return result;
  }
  private static TextLineObj singleLine(int x,int baseline,String value,int width) {
    TextLineObj line=new TextLineObj(x,baseline-8,x+width,baseline+2,baseline,0,12,0,0);
    line.AddWord(word(x,baseline,value));
    line.lastWord.xEnd=x+width;
    return line;
  }
  private static void testCompactHeaderDetection() {
    java.util.TreeMap<Integer,java.util.TreeMap<Integer,java.util.List<Object>>> compact =
        new java.util.TreeMap<Integer,java.util.TreeMap<Integer,java.util.List<Object>>>();
    java.util.TreeMap<Integer,java.util.List<Object>> cell =
        new java.util.TreeMap<Integer,java.util.List<Object>>();
    cell.put(150,java.util.Arrays.<Object>asList(word(110,150,"Heading")));
    cell.put(165,java.util.Arrays.<Object>asList(word(110,165,"wrapped")));
    compact.put(0,cell);
    check(TableReflowBuilder.isCompactHeaderRow(compact),
        "a compact two-line heading should remain eligible for repetition");

    java.util.TreeMap<Integer,java.util.TreeMap<Integer,java.util.List<Object>>> tall =
        new java.util.TreeMap<Integer,java.util.TreeMap<Integer,java.util.List<Object>>>();
    java.util.TreeMap<Integer,java.util.List<Object>> tallCell =
        new java.util.TreeMap<Integer,java.util.List<Object>>();
    tallCell.put(100,java.util.Arrays.<Object>asList(word(110,100,"Heading")));
    tallCell.put(130,java.util.Arrays.<Object>asList(word(110,130,"first")));
    tallCell.put(160,java.util.Arrays.<Object>asList(word(110,160,"data")));
    tall.put(0,tallCell);
    check(!TableReflowBuilder.isCompactHeaderRow(tall),
        "a tall first band containing data must not be mistaken for a repeatable header");
  }
  /**
   * Regression fixture extracted from the actual one-page PDF
   * "Bảng lỗi 2.pdf" (page number printed in the document: 13).
   *
   * The fixture contains source text words with PDF-space bounding boxes.
   * Its visible grid has four columns, six rows (header + five data rows),
   * only the outside vertical vector strokes, and no vector stroke under
   * the header. The three inner column dividers and header separator are
   * visible in the rendered PDF but are raster-only.
   */
  private static void testHBeAgPage13PdfFixture() throws Exception {
    java.io.File wordsFile=new java.io.File("table-reflow/tests/fixtures/hbeag-page13-words.tsv.gz.b64");
    check(wordsFile.isFile(),"real PDF page-13 word-geometry fixture must be present in the repository root");

    java.util.TreeMap<Integer,java.util.List<PdfWord>> baselines=
        new java.util.TreeMap<Integer,java.util.List<PdfWord>>();
    java.util.TreeMap<Integer,java.util.List<PdfWord>> goldCells=
        new java.util.TreeMap<Integer,java.util.List<PdfWord>>();
    StringBuilder encoded=new StringBuilder();
    java.io.BufferedReader reader=new java.io.BufferedReader(new java.io.FileReader(wordsFile));
    String line;
    while((line=reader.readLine())!=null) encoded.append(line.trim());
    reader.close();
    byte[] compressed=java.util.Base64.getDecoder().decode(encoded.toString());
    reader=new java.io.BufferedReader(new java.io.InputStreamReader(
        new java.util.zip.GZIPInputStream(new java.io.ByteArrayInputStream(compressed))));
    while((line=reader.readLine())!=null) {
      if(line.length()==0 || line.charAt(0)=='#') continue;
      String[] p=line.split("\\t",7);
      check(p.length==7,"malformed PDF word fixture line: "+line);
      int row=Integer.parseInt(p[0]), col=Integer.parseInt(p[1]);
      int x0=Integer.parseInt(p[2]), y0=Integer.parseInt(p[3]);
      int x1=Integer.parseInt(p[4]), y1=Integer.parseInt(p[5]);
      int baseline=y1;
      PdfWord pdfWord=new PdfWord(row,col,x0,y0,x1,y1,p[6]);
      Integer cellKey=Integer.valueOf(row*4+col);
      if(!goldCells.containsKey(cellKey)) goldCells.put(cellKey,new java.util.ArrayList<PdfWord>());
      goldCells.get(cellKey).add(pdfWord);
      Integer key=null;
      for(Integer candidate:baselines.keySet())
        if(Math.abs(candidate.intValue()-baseline)<=3) { key=candidate; break; }
      if(key==null) { key=Integer.valueOf(baseline); baselines.put(key,new java.util.ArrayList<PdfWord>()); }
      baselines.get(key).add(pdfWord);
    }
    reader.close();
    java.util.Map<Integer,String> expectedCells=new java.util.TreeMap<Integer,String>();
    java.util.Map<Integer,java.util.List<String>> expectedWords=new java.util.TreeMap<Integer,java.util.List<String>>();
    int fixtureWordCount=0;
    for(java.util.List<PdfWord> cellWords:goldCells.values()) fixtureWordCount+=cellWords.size();
    check(fixtureWordCount>0,"PDF fixture contains no extracted words");
    for(int key=0;key<24;key++) {
      java.util.List<PdfWord> cell=goldCells.get(Integer.valueOf(key));
      if(cell==null || cell.isEmpty()) continue; // rasterized "Đặc điểm" header has no text-layer glyphs
      java.util.Collections.sort(cell,new java.util.Comparator<PdfWord>() {
        public int compare(PdfWord a,PdfWord b) {
          int y=fixtureBaselineKey(a,baselines)-fixtureBaselineKey(b,baselines);
          return y!=0?y:a.x0-b.x0;
        }
      });
      StringBuilder value=new StringBuilder();
      java.util.List<String> wordsInCell=new java.util.ArrayList<String>();
      for(PdfWord w:cell) { value.append(w.text); wordsInCell.add(w.text); }
      expectedCells.put(Integer.valueOf(key),value.toString());
      expectedWords.put(Integer.valueOf(key),wordsInCell);
    }

    Blocker owner=new Blocker();
    BlockObj table=new BlockObj(39,56,466,643,0,-1,3,0,0);
    // The PDF contains only the two outside vertical vector strokes.
    table.AddObj(new PathColl(40,56,40,643,false,true));
    table.AddObj(new PathColl(466,56,466,643,false,true));
    for(int y:new int[]{190,309,419,509,643})
      table.AddObj(new PathColl(39,y,466,y,true,false));

    for(java.util.Map.Entry<Integer,java.util.List<PdfWord>> entry:baselines.entrySet()) {
      java.util.List<PdfWord> words=entry.getValue();
      java.util.Collections.sort(words,new java.util.Comparator<PdfWord>() {
        public int compare(PdfWord a,PdfWord b) { return a.x0-b.x0; }
      });
      int x0=Integer.MAX_VALUE,y0=Integer.MAX_VALUE,x1=Integer.MIN_VALUE,y1=Integer.MIN_VALUE;
      for(PdfWord w:words) {
        x0=Math.min(x0,w.x0); y0=Math.min(y0,w.y0);
        x1=Math.max(x1,w.x1); y1=Math.max(y1,w.y1);
      }
      TextLineObj textLine=new TextLineObj(x0,y0,x1,y1,entry.getKey().intValue(),0,13,0,0);
      for(PdfWord w:words) textLine.AddWord(pdfWord(w,entry.getKey().intValue()));
      table.AddObj(textLine);
    }
    java.util.List<Object> fixtureLines=tableLines(table);
    java.util.List<Integer> fixtureCols=TableReflowBuilder.inferColumnBounds(fixtureLines,39,466);
    java.util.List<Integer> fixtureRows=TableReflowBuilder.inferHeaderSeparator(
        fixtureLines,java.util.Arrays.asList(56,190,309,419,509,643),fixtureCols);
    check(fixtureCols.size()==5,"PDF fixture must infer four columns; got "+fixtureCols);
    int[] expectedDividers={112,189,396};
    for(int i=0;i<expectedDividers.length;i++)
      check(Math.abs(fixtureCols.get(i+1).intValue()-expectedDividers[i])<=5,
          "wrong inferred PDF column "+(i+1)+" boundary: "+fixtureCols);
    check(fixtureRows.size()==7 && fixtureRows.get(1).intValue()==86,
        "PDF fixture must recover the raster-only header separator at y=86; got "+fixtureRows);
    owner.blocks.addElement(table);
    int originalObjectCount=table.objs.size();
    Vector originalObjects=(Vector)table.objs.clone();

    Vector output=TableReflowBuilder.prepare(owner);
    check(output.size()==24,
        "PDF page 13 must produce 3 column headings plus 20 data cells and the unchanged source table; got "
        +(output.size()-1)+" Table-2 blocks");
    check(output.elementAt(0)==table,"Table 1 must remain the original source table");
    check(owner.blocks.size()==1 && table.objs.size()==originalObjectCount,
        "Table 1 source object list must remain unchanged");
    for(int i=0;i<originalObjects.size();i++)
      check(table.objs.elementAt(i)==originalObjects.elementAt(i),
          "Table 1 object "+i+" was replaced or reordered while constructing Table 2");

    int outputIndex=1;
    int emittedDataWordCount=0;
    int checkedDataCellCount=0;
    // Assert the visible reading order as complete column groups:
    // heading 1 -> all content in column 1 -> heading 2 -> column 2 content.
    for(int col=0;col<4;col++) {
      String heading=expectedCells.get(Integer.valueOf(col));
      if(heading!=null) {
        Object headingBlock=output.elementAt(outputIndex++);
        check(nForTest(headingBlock,"type")==1,"heading block must be a Table-2 text block");
        check(nForTest(headingBlock,"backgroundColor")==TableReflowBuilder.HEADER_BACKGROUND_COLOR,
            "column "+col+" heading must retain its independent highlight background");
        String actual=read((BlockObj)headingBlock).replaceAll("\\s+","");
        check((heading+":").equals(actual),"wrong column heading "+col+": expected "+heading+": got "+actual);
      }
      for(int row=1;row<6;row++) {
        String expected=expectedCells.get(Integer.valueOf(row*4+col));
        if(expected==null) continue;
        Object dataBlock=output.elementAt(outputIndex++);
        check(nForTest(dataBlock,"type")==1,"data cell must be a Table-2 text block");
        check(nForTest(dataBlock,"backgroundColor")==-1,"data cell must retain the source background");
        java.util.List<String> actualWords=readWords((BlockObj)dataBlock);
        java.util.List<String> expectedCellWords=expectedWords.get(Integer.valueOf(row*4+col));
        check(expectedCellWords.equals(actualWords),
            "PDF page-13 cell row "+row+", column "+col+" contains misplaced/lost words. Expected "
            +expectedCellWords+" but got "+actualWords);
        emittedDataWordCount+=actualWords.size();
        checkedDataCellCount++;
      }
    }
    check(outputIndex==output.size(),"unexpected extra or missing Table-2 cell blocks");
    int expectedDataCellCount=0;
    int expectedDataWordCount=0;
    for(int row=1;row<6;row++) for(int col=0;col<4;col++) {
      java.util.List<String> words=expectedWords.get(Integer.valueOf(row*4+col));
      if(words!=null && !words.isEmpty()) {
        expectedDataCellCount++;
        expectedDataWordCount+=words.size();
      }
    }
    check(expectedDataCellCount==20 && checkedDataCellCount==20,
        "all 20 non-empty data cells in the five-by-four PDF matrix must be checked: expected "
        +expectedDataCellCount+" checked "+checkedDataCellCount);
    check(!expectedCells.containsKey(Integer.valueOf(2)),
        "the raster-only 'Đặc điểm' heading must remain an empty text-layer cell, not fabricated text");
    check(emittedDataWordCount==expectedDataWordCount && emittedDataWordCount==fixtureWordCount
        - countHeaderFixtureWords(expectedWords),
        "aggregate data word count mismatch: fixture="+fixtureWordCount
        +" dataExpected="+expectedDataWordCount+" dataActual="+emittedDataWordCount);
  }

  private static int countHeaderFixtureWords(java.util.Map<Integer,java.util.List<String>> words) {
    int count=0;
    for(int col=0;col<4;col++) {
      java.util.List<String> header=words.get(Integer.valueOf(col));
      if(header!=null) count+=header.size();
    }
    return count;
  }

  private static java.util.List<String> readWords(BlockObj block) {
    java.util.List<String> result=new java.util.ArrayList<String>();
    for(int i=0;i<block.objs.size();i++) {
      TextLineObj line=(TextLineObj)block.objs.elementAt(i);
      for(WordObj word=line.firstWord;word!=null;word=word.nextWord) {
        StringBuilder value=new StringBuilder();
        for(CharObj c=word.firstChar;c!=null;c=c.nextChar) value.append(c.unicodeValue);
        result.add(value.toString());
      }
    }
    return result;
  }
  private static int fixtureBaselineKey(PdfWord word,
      java.util.TreeMap<Integer,java.util.List<PdfWord>> baselines) {
    for(Integer candidate:baselines.keySet())
      if(Math.abs(candidate.intValue()-word.y1)<=3) return candidate.intValue();
    return word.y1;
  }

  private static int nForTest(Object o,String name) throws Exception {
    java.lang.reflect.Field field=o.getClass().getDeclaredField(name);
    field.setAccessible(true);
    return field.getInt(o);
  }

  private static WordObj pdfWord(PdfWord p,int sourceBaseline) {
    // WordObj.baseline must match the owning TextLineObj baseline. PDF glyph
    // bounding-box bottoms vary by glyph; using y1 here falsely merges/reorders
    // adjacent visual lines in the production near-baseline grouping.
    WordObj w=new WordObj(p.x0,p.y0,p.x1,p.y1,sourceBaseline,13);
    CharObj first=null,previous=null;
    int width=Math.max(1,p.x1-p.x0);
    for(int i=0;i<p.text.length();i++) {
      CharObj c=new CharObj(p.text.charAt(i));
      c.xBegin=p.x0+(width*i)/Math.max(1,p.text.length());
      c.xEnd=p.x0+(width*(i+1))/Math.max(1,p.text.length());
      c.yBegin=p.y0; c.yEnd=p.y1; c.fontSize=13;
      if(first==null) first=c;
      if(previous!=null) { previous.nextChar=c; c.prevChar=previous; }
      previous=c;
    }
    w.firstChar=first; w.lastChar=previous;
    return w;
  }

  private static final class PdfWord {
    final int row,col,x0,y0,x1,y1; final String text;
    PdfWord(int r,int c,int a,int b,int d,int e,String s) { row=r;col=c;x0=a;y0=b;x1=d;y1=e;text=s; }
  }

  private static void testFallback(){
    Blocker owner=new Blocker(); BlockObj table=new BlockObj(0,0,300,200,0,-1,3,0,0);
    table.AddObj(line(50,new String[]{"keep"})); owner.blocks.addElement(table);
    Vector out=TableReflowBuilder.prepare(owner);
    check(out.size()==1 && out.elementAt(0)==table,"invalid grid did not fall back");
  }
  private static void testSelectionCoordinates() throws Exception {
    CharObj original=new CharObj('A');
    CharObj clone=new CharObj('A');
    clone.reflowXBegin=31; clone.reflowXEnd=42;
    clone.reflowYBegin=53; clone.reflowYEnd=67;
    java.lang.reflect.Field mapField=TableReflowBuilder.class.getDeclaredField("SOURCE_CHARS");
    mapField.setAccessible(true);
    java.util.Map map=(java.util.Map)mapField.get(null);
    map.put(clone,original);
    BlockObj cell=new BlockObj(0,0,100,100,0,-1,1,0,0);
    TextLineObj ln=line(60,new String[]{"A"});
    WordObj word=ln.firstWord;
    word.firstChar=clone; word.lastChar=clone;
    cell.AddObj(ln);
    TableReflowBuilder.syncReflowSelection(cell);
    check(original.reflowXBegin==31 && original.reflowXEnd==42,
        "Reflow X hitbox was not copied to the original character");
    check(original.reflowYBegin==53 && original.reflowYEnd==67,
        "Reflow Y hitbox was not copied to the original character");
    check(original.xBegin==0 && original.yBegin==0,
        "source PDF coordinates must remain unchanged");
    map.remove(clone);
  }

  private static void testNearestBaselineLookup() {
    java.util.TreeMap<Integer,String> baselines = new java.util.TreeMap<Integer,String>();
    baselines.put(100, "first");
    baselines.put(110, "second");
    baselines.put(130, "third");
    check(Integer.valueOf(110).equals(TableReflowBuilder.near(baselines, 109, 4)),
        "nearest baseline lookup failed for a value between keys");
    check(Integer.valueOf(100).equals(TableReflowBuilder.near(baselines, 105, 5)),
        "equal-distance baseline ties must prefer the lower key");
    check(Integer.valueOf(130).equals(TableReflowBuilder.near(baselines, 134, 4)),
        "nearest baseline lookup failed at the upper tolerance boundary");
    check(TableReflowBuilder.near(baselines, 120, 4) == null,
        "baseline outside tolerance must not be merged");
    check(TableReflowBuilder.near(baselines, 100, -1) == null,
        "negative tolerance must not match any baseline");
    check(TableReflowBuilder.near(new java.util.TreeMap<Integer,String>(), 100, 4) == null,
        "empty baseline map must return no match");
  }

  private static void testBinaryIntervalLookup() {
    java.util.List<Integer> bounds = java.util.Arrays.asList(0, 100, 200, 300, 500);
    check(TableReflowBuilder.interval(bounds, 0) == 0, "first table edge was not assigned to the first cell");
    check(TableReflowBuilder.interval(bounds, 99) == 0, "first interval lookup failed");
    check(TableReflowBuilder.interval(bounds, 100) == 0,
        "a divider point must remain assigned to the preceding interval");
    check(TableReflowBuilder.interval(bounds, 101) == 1, "middle interval lookup failed");
    check(TableReflowBuilder.interval(bounds, 300) == 2,
        "a later divider point must remain assigned to the preceding interval");
    check(TableReflowBuilder.interval(bounds, 500) == 3, "last table edge was not assigned to the final cell");
    check(TableReflowBuilder.interval(bounds, -1) == -1, "point before the table must not match");
    check(TableReflowBuilder.interval(bounds, 501) == -1, "point after the table must not match");
    check(TableReflowBuilder.interval(java.util.Collections.<Integer>emptyList(), 10) == -1,
        "empty grid must not match");
  }
  private static TextLineObj line(int baseline,String[] values){
    TextLineObj l=new TextLineObj(100,baseline-8,400,baseline+2,baseline,0,12,0,0);
    for(int c=0;c<values.length;c++) l.AddWord(word(110+c*100,baseline,values[c]));
    return l;
  }
  private static WordObj word(int x,int y,String s){
    WordObj w=new WordObj(x,y-8,x+78,y+2,y,12); CharObj first=null,prev=null;
    for(int i=0;i<s.length();i++){CharObj c=new CharObj(s.charAt(i));if(first==null)first=c;if(prev!=null){prev.nextChar=c;c.prevChar=prev;}prev=c;}
    w.firstChar=first;w.lastChar=prev;return w;
  }
  private static String read(BlockObj block) {
    StringBuilder b=new StringBuilder();
    for(int i=0;i<block.objs.size();i++) b.append(read((TextLineObj)block.objs.elementAt(i)));
    return b.toString();
  }
  private static String read(TextLineObj l){
    StringBuilder b=new StringBuilder();
    for(WordObj w=l.firstWord;w!=null;w=w.nextWord)for(CharObj c=w.firstChar;c!=null;c=c.nextChar)b.append(c.unicodeValue);
    return b.toString();
  }
  private static void check(boolean ok,String msg){if(!ok)throw new AssertionError(msg);}
}
final class Blocker { Vector blocks=new Vector(); }
final class BlockObj {
  int xBegin,yBegin,xEnd,yEnd,layer,backgroundColor,type,direction,wMode; Vector objs=new Vector();
  BlockObj(int a,int b,int c,int d,int e,int f,int g,int h,int i){xBegin=a;yBegin=b;xEnd=c;yEnd=d;layer=e;backgroundColor=f;type=g;direction=h;wMode=i;}
  public void AddObj(Object o){objs.add(o);} public void AddTextLine(TextLineObj l){objs.add(l);}
}
final class PathColl {
  int xBegin,yBegin,xEnd,yEnd; boolean bHorLine,bVertLine;
  PathColl(int a,int b,int c,int d,boolean h,boolean v){xBegin=a;yBegin=b;xEnd=c;yEnd=d;bHorLine=h;bVertLine=v;}
}
final class TextLineObj {
  int xBegin,yBegin,xEnd,yEnd,baseline,layer,fontSize,direction,wMode; WordObj firstWord,lastWord;
  TextLineObj(int a,int b,int c,int d,int e,int f,int g,int h,int i){xBegin=a;yBegin=b;xEnd=c;yEnd=d;baseline=e;layer=f;fontSize=g;direction=h;wMode=i;}
  public void AddWord(WordObj w){if(firstWord==null)firstWord=lastWord=w;else{lastWord.nextWord=w;w.prevWord=lastWord;lastWord=w;}}
}
final class WordObj {
  int xBegin,yBegin,xEnd,yEnd,baseline,fontSize; CharObj firstChar,lastChar; WordObj nextWord,prevWord;
  WordObj(int a,int b,int c,int d,int e,int f){xBegin=a;yBegin=b;xEnd=c;yEnd=d;baseline=e;fontSize=f;}
}
final class CharObj {
  char unicodeValue; CharObj nextChar,prevChar;
  int xBegin,yBegin,xEnd,yEnd,reflowXBegin,reflowXEnd,reflowYBegin,reflowYEnd,flags,index,fontSize;
  char glyphValue; Object textObj;
  CharObj(char c){unicodeValue=c;}
}