#property copyright     "Atomjoy"
#property link          "https://github.com/atomjoy"
#property version       "1.0"                                                     
#property description   "Month, week and day open lines."

#property indicator_chart_window
#property indicator_buffers 1
#property indicator_color1 Black

double dailyopen[];
double line;
double d;

int init()
{
   SetIndexStyle(0,DRAW_LINE,1,2);
   SetIndexBuffer(0,dailyopen);
   
   string dopen;
   dopen = "Daily Open";   
   
   IndicatorShortName(dopen);      
   SetIndexLabel(0,dopen);   
      
   return(0);
}

int deinit()
{
   ObjectDelete("Weekly_open");   
   return(0);
}
  
int start()
{
   IndicatorShortName("Daily");
   int counted_bars=IndicatorCounted();
   int limit, i;
   
   if(counted_bars==0)
   {
      //d=Period();
      //if (d>240)return(-1);      
      ObjectCreate("Daily_open",OBJ_HLINE,0,0,0);      
   }
     
   if(counted_bars<0) return(-1);
   
   limit=(Bars-counted_bars)-1;
   
   for(i=limit; i>=0; i--)
   { 
      if (TimeDay(Time[i]) !=TimeDay(Time[i+1]))
      {
         d=Open[i];
         ObjectMove("Daily Open",0,Time[i],line);
      }
      
      dailyopen[i]=d;      
   }
   
   return(0);
}
