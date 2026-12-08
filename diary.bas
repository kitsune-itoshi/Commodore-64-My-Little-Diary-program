1 rem *** my little diary ***
2 rem commodore 64 basic v2 - 2026
3 rem diary files are ibm ascii (cr/lf)
10 poke 56,128:poke 55,0:clr
20 dv=peek(186):if dv<8 then dv=8
30 v=53248:poke 53265,peek(53265) and 239
40 gosub 8000
50 poke 56578,peek(56578) or 3:poke 56576,(peek(56576) and 252) or 1
60 poke 648,132:poke 53280,10:poke 53281,4:poke 646,1
70 print chr$(142);chr$(8);chr$(147);:open 15,dv,15,"i0"
80 goto 1500
100 poke 781,r:poke 782,c:poke 783,0:sys 65520:return
150 c=int((40-len(s$))/2):gosub 100:print s$;:poke 212,0:return
200 l$=""
210 print rv$;" ";rf$;lt$;
220 get k$:if k$="" then 220
230 print " ";lt$;:k=asc(k$):if k=13 then return
240 if k=20 and l$<>"" then l$=left$(l$,len(l$)-1):print lt$;" ";lt$;:goto 210
250 if k=160 then k=32
260 if len(l$)>=ml or (dg and (k<48 or k>57)) then 210
270 if (k<32 or k>95) and (k<193 or k>218) then 210
280 l$=l$+chr$(k):print chr$(k);:if k=34 then poke 212,0
290 goto 210
300 poke 198,0
310 get k$:if k$="" then 310
320 return
400 print cl$;:sm=3:gosub 7000:poke 646,10:s$="My Little Diary":r=0:gosub 150
410 r=1:c=0:gosub 100:print rb$;:poke 646,1:s$=h$:r=2:gosub 150:return
600 if s$="" then 620
610 for i=1 to len(s$):print#2,chr$(p%(asc(mid$(s$,i,1))));:next
620 print#2,cr$;lf$;:return
700 r=23:c=0:gosub 100:poke 646,7:print s9$;:gosub 100
710 print "Disk error";str$(e);": ";e$;:ms$="Disk error:"+str$(e)+" "+e$
720 gosub 300:return
800 open 2,dv,2,f$+",s,r":input#15,e,e$,et,es:close 2:ex=(e=0):return
850 f$=right$(str$(m+100),2)+right$(str$(d+100),2)+yr$+".txt"
860 ds$=mn$(m)+str$(d)+", "+yr$:return
900 poke 646,1:r=5:c=2:gosub 100:print "Which month (1-12)? ";e5$;
910 ml=2:dg=1:gosub 200:m=val(l$):if l$="" then m=0:return
920 if m<1 or m>12 then gosub 990:goto 900
930 dm=dd(m):if m=2 and lp then dm=29
940 r=7:c=2:gosub 100:print "Which day (1-";mid$(str$(dm),2);")? ";e5$;
950 gosub 200:d=val(l$):if l$="" then m=0:return
960 if d<1 or d>dm then gosub 990:goto 940
970 gosub 850:poke 646,7:r=9:c=2:gosub 100:print ds$;:return
990 r=9:c=2:gosub 100:poke 646,7:print "Oops! Try again, sugarcube.";
995 for i=1 to 900:next:gosub 100:print left$(sp$,30);:poke 646,1:return
1000 print cl$;:sm=2:gosub 7000:r=0:c=0:gosub 100:print rb$;
1010 poke 646,10:s$="* My Little Diary *":r=1:gosub 150
1020 r=2:c=0:gosub 100:print rb$;
1030 poke 646,7:s$="Hello, "+nm$+"!":r=4:gosub 150
1040 poke 646,3:s$="Diary of "+nm$+" for "+yr$:r=5:gosub 150
1050 for i=1 to 6:r=5+i*2:c=9:gosub 100:poke 646,10
1060 print rv$;" ";chr$(48+i);" ";rf$;:poke 646,1:print " ";mo$(i);:next
1070 poke 646,13:s$=ms$:if s$="" then s$="Press a number key, everypony!"
1080 r=19:gosub 150:ms$=""
1090 get k$:if k$="" then 1090
1100 k=asc(k$)-48:if k<1 or k>6 then 1090
1110 on k gosub 2000,4000,5000,5500,6000,6500
1120 goto 1000
1200 gosub 3000:if nf then gosub 6100:goto 1200
1210 goto 1000
1500 poke 53265,peek(53265) or 16:r=0:c=0:gosub 100:print hr$;
1510 for w=1 to 3:read r0:for j=0 to 4:read s$:r=r0+j:c=int((40-len(s$))/2)
1520 gosub 100:for i=1 to len(s$):k=asc(mid$(s$,i,1))-48
1525 if k<0 then print rt$;:goto 1540
1530 k=k+7*(k>9):poke 646,k:print rv$;" ";
1540 next i:next j:next w:print rf$;
1550 poke 646,7:s$="where friendship is magic":r=20:gosub 150
1560 poke 646,1:s$="please wait...":r=22:gosub 150:r=24:c=0:gosub 100:print hr$;
1570 gosub 8200:gosub 3000:sm=1:gosub 7000
1580 s$="welcome back! press any key":if nf then s$="new diary! press any key"
1590 poke 646,1:r=22:gosub 150:t=0:poke 198,0
1600 get k$:if k$<>"" then 1650
1610 t=t+1:if t>999 then t=0
1620 o=t and 3:if t and 4 then o=3-o
1630 for n=0 to 4 step 2:poke v+1+n*2,yb(n)+o:poke v+3+n*2,yb(n+1)+3-o:next
1640 for dl=1 to 15:next:goto 1600
1650 print cl$;chr$(14);chr$(8);:sm=0:gosub 7000:poke 646,1
1660 s$="Checking the diary disk...":r=12:gosub 150:goto 1200
2000 h$="Write a New Entry":gosub 400:gosub 900:if m=0 then return
2010 gosub 800:md=0:if ex=0 then 2100
2020 poke 646,1:r=11:c=2:gosub 100:print "You already wrote on this day!"
2030 r=13:gosub 100:print "A = Add more to it"
2035 r=14:gosub 100:print "R = Replace it"
2040 r=15:gosub 100:print "C = Cancel":poke 198,0
2050 get k$:if k$="" then 2050
2060 k=asc(k$) and 127:if k=67 then return
2070 md=1:if k=82 then md=2
2080 if k<>65 and k<>82 then 2050
2100 h$=ds$:gosub 400:r=23:c=0:gosub 100:poke 646,15:print hl$;
2110 poke 646,1:nl=1:pr=0:l$="":r=3:c=0:gosub 100
2120 if nl>mx then 2400
2130 print rv$;" ";rf$;lt$;
2140 get k$:if k$="" then 2140
2150 print " ";lt$;:k=asc(k$):if k=133 then 2400
2160 if k=134 then 2500
2170 if k=13 then gosub 2300:goto 2120
2180 if k=20 then 2250
2190 if k=160 then k=32
2200 if (k<32 or k>95) and (k<193 or k>218) then 2130
2210 if len(l$)>=38 then gosub 2350:if k=32 then 2120
2220 l$=l$+chr$(k):print chr$(k);:if k=34 then poke 212,0
2230 goto 2120
2250 if l$<>"" then l$=left$(l$,len(l$)-1):print lt$;" ";lt$;:goto 2130
2260 if pr=0 then 2130
2270 nl=nl-1:pr=pr-1:l$=t$(nl):r=3+pr:c=len(l$):gosub 100:goto 2130
2300 t$(nl)=l$:l$="":nl=nl+1:pr=pr+1:if pr<20 then r=3+pr:c=0:gosub 100:return
2310 for i=3 to 22:r=i:c=0:gosub 100:print s9$;:next
2320 r=3:gosub 100:poke 646,12:print t$(nl-1);:poke 212,0:poke 646,1
2330 pr=1:r=4:gosub 100:return
2350 if k=32 then gosub 2300:return
2360 p=0:for i=len(l$) to 1 step -1:if mid$(l$,i,1)=" " then p=i:i=1
2370 next:if p=0 then gosub 2300:return
2380 w$=mid$(l$,p+1):l$=left$(l$,p-1):r=3+pr:c=p-1:gosub 100
2390 print left$(sp$,len(w$)+1);:gosub 2300:l$=w$:print w$;:poke 212,0:return
2400 if l$<>"" then t$(nl)=l$:nl=nl+1
2410 if nl=1 then ms$="Nothing written, nothing saved.":return
2420 r=23:c=0:gosub 100:poke 646,7:print left$("Saving your entry..."+sp$,39);
2430 if md=2 then print#15,"s0:"+f$
2440 if md=1 then open 2,dv,2,f$+",s,a"
2450 if md<>1 then open 2,dv,2,f$+",s,w"
2460 input#15,e,e$,et,es:if e then close 2:goto 700
2470 if md=1 then print#2,cr$;lf$;
2480 if md<>1 then s$=ds$:gosub 600:print#2,cr$;lf$;
2490 for j=1 to nl-1:s$=t$(j):gosub 600:next:close 2
2495 input#15,e,e$,et,es:if e then 700
2498 ms$="Saved! Thank you, "+nm$+"!":return
2500 r=23:c=0:gosub 100:poke 646,7
2505 print left$("Throw this entry away? (Y/N)"+sp$,39);
2510 get k$:if k$="" then 2510
2520 k=asc(k$) and 127:if k=89 then ms$="Entry thrown away.":return
2530 if k<>78 then 2510
2540 gosub 100:poke 646,15:print hl$;:r=3+pr:c=len(l$):gosub 100:poke 646,1
2550 goto 2120
3000 nm$="":yr$="":nf=1:f$="nmyear.txt":open 2,dv,2,f$+",s,r"
3010 input#15,e,e$,et,es:if e then close 2:return
3020 l=1:lc=0
3030 get#2,a$:s=st:z=asc(a$+chr$(0))
3040 if z=13 or (z=10 and lc<>13) then l=l+1:goto 3080
3050 k=a%(z):if k=0 or l>2 then 3080
3060 if l=1 then nm$=nm$+chr$(k)
3070 if l=2 then yr$=yr$+chr$(k)
3080 lc=z:if s=0 then 3030
3090 close 2:nm$=left$(nm$,16):yr=val(yr$):if nm$="" or yr<1000 then return
3100 if yr>9999 then return
3110 yr$=right$(str$(yr),4):nf=0
3120 lp=(yr-int(yr/4)*4=0 and yr-int(yr/100)*100<>0) or yr-int(yr/400)*400=0
3130 return
3200 f$="nmyear.txt":print#15,"s0:"+f$:open 2,dv,2,f$+",s,w"
3210 input#15,e,e$,et,es:if e then close 2:goto 700
3220 s$=nm$:gosub 600:s$=yr$:gosub 600:close 2
3230 input#15,e,e$,et,es:if e then 700
3240 return
4000 h$="Read an Entry":gosub 400:gosub 900:if m=0 then return
4010 gosub 800:if ex=0 then ms$="No entry for "+ds$:return
4020 h$=ds$:gosub 400:poke 646,1:r=3:c=0:gosub 100
4030 open 2,dv,2,f$+",s,r":input#15,e,e$,et,es:if e then close 2:goto 700
4040 co=0:ln=0:lc=0:wf=0
4050 get#2,a$:s=st:z=asc(a$+chr$(0))
4060 if z=13 or (z=10 and lc<>13) then gosub 4200:goto 4100
4070 k=a%(z):if k=0 then 4100
4080 print chr$(k);:wf=0:if k=34 then poke 212,0
4090 co=co+1:if co=40 then co=0:wf=1:ln=ln+1:gosub 4220
4100 lc=z:if s=0 then 4050
4110 close 2:r=23:c=0:gosub 100:poke 646,7
4120 print left$("* The End *  Press any key."+sp$,39);:gosub 300:return
4200 if wf then wf=0:return
4210 print:co=0:ln=ln+1
4220 if ln<20 then return
4230 r=23:c=0:gosub 100:poke 646,7:print "-- More! Press any key --";:gosub 300
4240 gosub 400:ln=0:poke 646,1:r=3:c=0:gosub 100:return
5000 h$="All Diary Entries":gosub 400:ec=0:hd=0
5010 open 3,dv,0,"$":get#3,a$,a$
5020 get#3,a$,a$:if st then 5200
5030 get#3,a$,a$:n$="":qc=0
5040 get#3,a$:z=asc(a$+chr$(0)):if z=0 or st then 5070
5050 if z=34 then qc=qc+1:goto 5040
5060 if qc=1 then n$=n$+a$
5065 goto 5040
5070 if hd=0 then hd=1:goto 5020
5080 if len(n$)<>12 or right$(n$,4)<>".txt" then 5020
5090 m=val(left$(n$,2)):d=val(mid$(n$,3,2)):yy=val(mid$(n$,5,4))
5100 if m<1 or m>12 or d<1 or d>31 then 5020
5110 i=ec-int(ec/54)*54:if i=0 and ec>0 then gosub 5300
5120 k=i-int(i/3)*3:r=4+int(i/3):c=1+k*13:gosub 100:poke 646,hc(k+1)
5130 print left$(mn$(m),3);str$(d);",";str$(yy);:ec=ec+1:goto 5020
5200 close 3:r=23:c=0:gosub 100:poke 646,7:s$=mid$(str$(ec),2)+" entries found."
5210 if ec=1 then s$="1 entry found."
5220 if ec=0 then s$="No entries yet!"
5230 print s$;"  Press any key.";:gosub 300:return
5300 r=23:c=0:gosub 100:poke 646,7:print "-- More! Press any key --";:gosub 300
5310 gosub 400:return
5500 h$="Delete an Entry":gosub 400:gosub 900:if m=0 then return
5510 gosub 800:if ex=0 then ms$="No entry for "+ds$:return
5520 poke 646,1:r=11:c=2:gosub 100:print "Really delete this entry?"
5530 r=13:gosub 100:print "Y = Yes, delete it"
5535 r=14:gosub 100:print "N = No, keep it"
5540 poke 198,0
5550 get k$:if k$="" then 5550
5560 k=asc(k$) and 127:if k=78 then ms$="Phew! Nothing was deleted.":return
5570 if k<>89 then 5550
5580 print#15,"s0:"+f$:input#15,e,e$,et,es:if e>1 then 700
5590 ms$=ds$+" was deleted.":return
6000 gosub 6100:gosub 3000:if nf then 6000
6010 ms$="Hello again, "+nm$+"!":return
6100 h$="Tell me about yourself!":gosub 400:poke 646,1:r=4:c=2:gosub 100
6110 print "What is your name?":r=5:gosub 100:poke 646,7:print "> ";
6120 ml=16:dg=0:gosub 200:if l$="" and nf=0 then return
6130 if l$="" then 6120
6140 tn$=l$:poke 646,1:r=7:c=2:gosub 100:print "Which year is this diary for?"
6150 r=8:c=2:gosub 100:poke 646,7:print "(yyyy) > ";e5$;
6160 ml=4:dg=1:gosub 200:if l$="" and nf=0 then return
6170 if len(l$)<4 or val(l$)<1000 then 6150
6180 nm$=tn$:yr$=l$:poke 646,13:r=10:c=2:gosub 100:print "Saving to disk..."
6190 gosub 3200:return
6500 print cl$;:sm=0:gosub 7000:poke 646,10
6505 s$="Goodbye, "+nm$+"!":r=10:gosub 150
6510 poke 646,7:s$="See you next time, dear diary!":r=12:gosub 150
6520 for i=1 to 2000:next:close 15:poke 53265,peek(53265) and 239
6530 poke 56576,(peek(56576) and 252) or 3:poke 648,4:poke 53280,14:poke 53281,6
6540 poke 646,14:print chr$(142);chr$(9);chr$(147);:poke 53265,peek(53265) or 16
6550 poke 55,0:poke 56,160:clr:end
7000 poke v+21,0:poke v+23,0:poke v+29,0:if sm=0 then return
7010 if sm=3 then n=0:x=24:y=50:gosub 7100:n=6:x=320:goto 7060
7020 if sm=2 then for n=0 to 7:x=32+n*40:y=218:gosub 7100:next:goto 7055
7030 for n=0 to 5:x=32-248*(n>2):yb(n)=58+(n-3*int(n/3))*48:y=yb(n)
7035 gosub 7100:next
7040 n=6:x=32:y=218:gosub 7100:n=7:x=304:gosub 7100
7050 poke v+23,63:poke v+29,63
7055 poke v+21,255:return
7060 gosub 7100:poke v+21,65:return
7100 poke v+n*2,x and 255:poke v+n*2+1,y:b=bt(n)
7110 if x>255 then poke v+16,peek(v+16) or b:return
7120 poke v+16,peek(v+16) and (255-b):return
8000 dim t$(201),p%(255),a%(255),mn$(12),dd(12),mo$(6)
8010 dim bt(7),yb(5),sc(7),cc(15),hc(5):mx=200
8020 cr$=chr$(13):lf$=chr$(10):rv$=chr$(18):rf$=chr$(146):cl$=chr$(147)
8030 lt$=chr$(157):rt$=chr$(29):sp$="":for i=1 to 40:sp$=sp$+" ":next
8040 s9$=left$(sp$,39):e5$=left$(sp$,5)+lt$+lt$+lt$+lt$+lt$
8050 hl$=left$("F1=Save  F3=Cancel  RETURN=New line"+sp$,39)
8060 for i=1 to 12:read mn$(i),dd(i):next:for i=1 to 6:read mo$(i):next
8070 b=1:for i=0 to 7:bt(i)=b:b=b*2:read sc(i):next
8075 for i=0 to 15:read cc(i):next
8080 rb$=rv$:for i=0 to 5:read k:rb$=rb$+chr$(cc(k))+left$(sp$,6-(i<4)):next
8090 rb$=rb$+rf$:for i=0 to 5:read hc(i):next:hr$=""
8100 for i=0 to 38:hr$=hr$+chr$(cc(hc(i-int(i/6)*6)))+chr$(115+7*(i and 1)):next
8110 for i=32 to 95:p%(i)=i:a%(i)=i:next
8120 for i=65 to 90:p%(i)=i+32:p%(i+128)=i:p%(i+32)=i
8125 a%(i)=i+128:a%(i+32)=i:next
8130 p%(92)=156:p%(160)=32:a%(156)=92:a%(92)=47:a%(9)=32:a%(96)=39
8140 a%(123)=40:a%(124)=33:a%(125)=41:a%(126)=45:return
8200 for n=0 to 7:b=32768+n*64:for i=0 to 62:read k:poke b+i,k:next:poke b+63,0
8210 poke 34808+n,n:poke v+39+n,sc(n):next:poke v+28,255:poke v+37,1:poke v+38,7
8220 return
9000 data "January",31,"February",28,"March",31,"April",30
9010 data "May",31,"June",30,"July",31,"August",31,"September",30
9020 data "October",31,"November",30,"December",31
9030 data "Write a new entry","Read an entry","List all entries"
9040 data "Delete an entry","Change name or year","Say goodbye (quit)"
9050 data 10,14,2,3,2,10,2,8
9060 data 144,5,28,159,156,30,31,158,129,149,150,151,152,153,154,155
9070 data 2,8,7,5,14,6
9080 data 10,1,7,14,13,3
9090 rem title font: row, then 5 rows (hex colour per cell)
9100 data 2,"a...a.e.e","aa.aa.e.e","a.a.a..e.","a...a..e.","a...a..e."
9110 data 8,"7...aaa.eee.ddd.3...111","7....a...e...d..3...1.."
9120 data "7....a...e...d..3...11.","7....a...e...d..3...1.."
9130 data "777.aaa..e...d..333.111"
9140 data 14,"aa..777..e..dd..3.3","a.a..7..e.e.d.d.3.3","a.a..7..eee.dd...3."
9150 data "a.a..7..e.e.d.d..3.","aa..777.e.e.d.d..3."
9155 rem cute mark sprites (multicolour)
9160 data 16,40,4,84,40,21,16,170,4,0,170,0,2,170,128,170,170,170,170,170,170
9170 data 42,170,168,42,150,168,10,150,160,9,85,96,10,150,160,42,150,168,42,170
9180 data 168,170,170,170,170,170,170,2,170,128,0,170,0,16,170,4,84,40,21,16,40
9190 data 4
9200 data 0,0,0,0,0,0,0,60,0,0,255,0,0,255,0,40,255,40,170,255,170,170,60,170
9210 data 170,16,170,170,16,170,40,16,40,4,16,16,1,16,64,1,16,64,0,81,0,0,84,0
9220 data 0,16,0,0,16,0,0,0,0,0,0,0,0,0,0
9230 data 0,0,0,0,80,0,5,84,80,21,85,84,85,85,85,85,85,85,21,85,84,0,11,0,0,44
9240 data 0,0,176,0,2,192,0,2,175,0,0,11,0,0,44,0,0,176,0,2,192,0,11,0,0,44,0,0
9250 data 32,0,0,0,0,0,0,0,0
9260 data 0,0,0,0,40,0,0,154,0,0,106,0,2,170,128,2,170,128,0,170,0,0,170,0,0,40
9270 data 0,0,40,0,0,0,0,8,0,32,26,0,104,26,0,104,170,130,170,170,130,170,42,0
9280 data 168,42,0,168,8,0,32,8,0,32,0,0,0
9290 data 0,0,0,0,0,0,0,48,0,0,136,0,2,106,0,1,170,0,2,170,0,2,170,0,0,168,0,0
9300 data 0,0,0,0,0,12,0,48,34,0,136,154,130,106,106,129,170,170,130,170,170
9310 data 130,170,42,0,168,0,0,0,0,0,0,0,0,0
9320 data 0,0,0,0,68,0,2,138,0,2,170,0,2,186,0,0,184,0,2,186,0,2,138,0,0,0,0,0
9330 data 0,0,0,0,0,17,0,68,162,130,138,170,130,170,174,130,186,46,0,184,174
9340 data 130,186,162,130,138,0,0,0,0,0,0,0,0,0
9350 data 0,0,0,0,0,0,10,0,160,42,130,168,154,130,170,154,170,170,166,170,170
9360 data 170,170,170,42,170,168,42,170,168,10,170,160,10,170,160,2,170,128,2
9370 data 170,128,0,170,0,0,170,0,0,40,0,0,40,0,0,0,0,0,0,0,0,0,0
9380 data 0,0,0,0,40,0,32,40,8,8,40,32,2,0,128,0,255,0,3,255,192,3,255,192,3
9390 data 255,192,171,255,234,171,255,234,3,255,192,3,255,192,3,255,192,0,255,0
9400 data 2,0,128,8,40,32,32,40,8,0,40,0,0,0,0,0,0,0
