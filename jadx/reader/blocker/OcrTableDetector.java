package com.cerience.reader.blocker;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Vector;

/**
 * Infers a table-like row/column grid from OCR line geometry only.
 * No PathColl, raster pixels, or PDF drawing operators are consulted.
 */
final class OcrTableDetector {
    private static final class Band {
        int y, font;
        Vector<TextLineObj> lines=new Vector<TextLineObj>();
        Band(TextLineObj line){y=line.baseline;font=Math.max(line.fontSize,1);lines.addElement(line);}
    }
    private static final class Row {
        int top=Integer.MAX_VALUE, bottom=Integer.MIN_VALUE, y;
        Vector<TextLineObj> lines=new Vector<TextLineObj>();
    }

    static TableScanGrid detect(TextLineObj first,int pageWidth,int pageHeight) {
        ArrayList<TextLineObj> source=new ArrayList<TextLineObj>();
        for(TextLineObj line=first;line!=null;line=line.nextTextLine)
            if(!line.bInBlock && line.wMode==0 && line.baseline>=0 && line.baseline<=pageHeight) source.add(line);
        if(source.size()<6)return null;
        Collections.sort(source,new Comparator<TextLineObj>(){
            public int compare(TextLineObj a,TextLineObj b){return a.baseline-b.baseline;}
        });
        int medianFont=medianFont(source);
        int bandTolerance=Math.max(5,medianFont/2);
        ArrayList<Band> bands=new ArrayList<Band>();
        for(TextLineObj line:source){
            Band target=null;
            for(int i=bands.size()-1;i>=0;i--){
                Band b=bands.get(i);
                if(line.baseline-b.y>bandTolerance*2)break;
                if(Math.abs(line.baseline-b.y)<=bandTolerance){target=b;break;}
            }
            if(target==null)bands.add(new Band(line));
            else {target.lines.addElement(line);target.y=(target.y*(target.lines.size()-1)+line.baseline)/target.lines.size();}
        }

        // A candidate row must contain OCR lines starting in at least two
        // stable horizontal zones. Independent page columns usually do not
        // share three or more matching baselines, so this is deliberately strict.
        ArrayList<Row> rows=new ArrayList<Row>();
        for(int i=0;i<bands.size();i++){
            Band band=bands.get(i);
            if(columnCount(band.lines,Math.max(24,medianFont*2))<2)continue;
            Row row=new Row();row.y=band.y;row.lines.addAll(band.lines);
            for(TextLineObj line:band.lines){row.top=Math.min(row.top,line.yBegin);row.bottom=Math.max(row.bottom,line.yEnd);}
            rows.add(row);
        }
        if(rows.size()<3)return null;
        int minY=rows.get(0).top,maxY=rows.get(rows.size()-1).bottom;
        if(maxY-minY<Math.max(80,pageHeight/12))return null;

        // Require the same two or more column anchors to recur in most rows.
        ArrayList<Integer> anchors=new ArrayList<Integer>();
        for(int i=0;i<rows.size();i++)for(TextLineObj line:rows.get(i).lines)insertAnchor(anchors,line.xBegin,Math.max(24,medianFont*2));
        Collections.sort(anchors);
        if(anchors.size()<2)return null;
        int stableRows=0;
        for(int i=0;i<rows.size();i++)if(columnCount(rows.get(i).lines,Math.max(24,medianFont*2))>=2)stableRows++;
        if(stableRows<3 || stableRows*100/rows.size()<70)return null;

        int minX=Integer.MAX_VALUE,maxX=Integer.MIN_VALUE;
        for(int i=0;i<rows.size();i++)for(TextLineObj line:rows.get(i).lines){
            minX=Math.min(minX,line.xBegin);maxX=Math.max(maxX,line.xEnd);
        }
        ArrayList<Integer> centers=new ArrayList<Integer>();
        for(int i=0;i<anchors.size();i++)centers.add(anchors.get(i));
        if(centers.size()>4){
            // OCR may create slightly different starts for wrapped lines.
            centers=collapseAnchors(centers,Math.max(24,medianFont*2));
        }
        if(centers.size()<2 || centers.size()>5)return null;
        int[] xs=new int[centers.size()+1];
        xs[0]=Math.max(0,minX-Math.max(12,medianFont));
        for(int i=1;i<centers.size();i++)xs[i]=(centers.get(i-1)+centers.get(i))/2;
        xs[xs.length-1]=Math.min(pageWidth,maxX+Math.max(12,medianFont));
        for(int i=1;i<xs.length;i++)if(xs[i]<=xs[i-1])return null;

        int[] ys=new int[rows.size()+1];
        ys[0]=Math.max(0,rows.get(0).top-medianFont);
        for(int i=1;i<rows.size();i++)ys[i]=(rows.get(i-1).bottom+rows.get(i).top)/2;
        ys[ys.length-1]=Math.min(pageHeight,rows.get(rows.size()-1).bottom+medianFont);
        for(int i=1;i<ys.length;i++)if(ys[i]<=ys[i-1])return null;
        return new TableScanGrid(xs,ys,0);
    }

    private static int medianFont(ArrayList<TextLineObj> lines){
        ArrayList<Integer> values=new ArrayList<Integer>();
        for(TextLineObj line:lines)if(line.fontSize>0)values.add(line.fontSize);
        if(values.isEmpty())return 12;
        Collections.sort(values);return values.get(values.size()/2);
    }
    private static int columnCount(Vector<TextLineObj> lines,int tolerance){
        ArrayList<Integer> anchors=new ArrayList<Integer>();
        for(int i=0;i<lines.size();i++)insertAnchor(anchors,lines.elementAt(i).xBegin,tolerance);
        return anchors.size();
    }
    private static void insertAnchor(ArrayList<Integer> anchors,int x,int tolerance){
        for(int i=0;i<anchors.size();i++)if(Math.abs(anchors.get(i)-x)<=tolerance){
            anchors.set(i,(anchors.get(i)+x)/2);return;
        }
        anchors.add(x);
    }
    private static ArrayList<Integer> collapseAnchors(ArrayList<Integer> values,int tolerance){
        ArrayList<Integer> out=new ArrayList<Integer>();
        for(int i=0;i<values.size();i++)insertAnchor(out,values.get(i),tolerance);
        Collections.sort(out);return out;
    }
}