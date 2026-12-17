#include <stdio.h>
#include <stdlib.h>

#include <TGraph.h>
#include <TMultiGraph.h>
#include <TMath.h>
#include <TColor.h>
#include <TH1F.h>
#include <TH1D.h>

#include <TCanvas.h>
#include <TStyle.h>
#include <TLegend.h>
#include <TRandom.h>
#include <TColor.h>

void plot_tracking(Char_t *filename = "trackone")
{
 FILE *fd;
 Char_t buffer[1000];
 Int_t nparticle = 0;
 TGraph *particle[10000];
 Bool_t *particleLost[10000];
 
 TMultiGraph *mgraph = new TMultiGraph();
 
 
 fd = fopen(filename,"r");
 // skip header
 for (Int_t i=0; i<6; i++) {
    fgets(buffer, 1000, fd);
 }
 
 Int_t count = 0;
 while (fgets(buffer, 1000, fd)!=NULL) {    
    Double_t time, val;
    if ((strstr(buffer,"@")==NULL) && 
        (strstr(buffer,"*")==NULL) &&
        (strstr(buffer,"$")==NULL) &&
        (strstr(buffer,"#")==NULL)) {
        // * NUMBER TURN X PX Y PY T PT S E 
        // $ %d         %d                %le                %le                %le                %le                %le                %le                %le                %le 
        // #segment       1    1025       4       0 start                                                                          
        //  1          0               0.02                  0               0.02                  0                  0                  0                  0                  0
        Int_t number,turn;
        Double_t x,px,y,py,t,pt,s,E;
	sscanf(buffer,"%d %d %le %le %le %le %le %le %le %le\n", &number,&turn,&x,&px,&y,&py,&t,&pt,&s,&E);
	if (turn==0) {
	    particle[number] = new TGraph();
	    particle[number]->SetMarkerColor(number%5);
	    particle[number]->SetLineColor(number%5);
	    particle[number]->SetMarkerStyle(5);
	    mgraph->Add(particle[number],"P");
	    particleLost[number] = kFALSE;
	    
	    particle[number]->SetPoint(particle[number]->GetN(),y,py);
	} else {
	    if ((fabs(y)>0.01) || (fabs(x)>0.01)) {
	      particleLost[number] = kTRUE;
	    }
	    if (!particleLost[number]) {
	      particle[number]->SetPoint(particle[number]->GetN()+1,y,py);
	    }
	}
	count++;
    }
 }
 fclose(fd);
 
 printf("read %i particle trajectories\n", count);
 
 
 TCanvas *c1 = new TCanvas("Tracking","Phase-Space Example",200,10,1200,900);
 //c1->SetRightMargin(0.05);
 //c1->SetLeftMargin(0.15); 

  mgraph->Draw("A");

 TH1 *hist=mgraph->GetHistogram();
   hist->SetXTitle("X [m]");
   hist->SetYTitle("X' [p_{0}]");
   hist->GetYaxis()->SetTitleOffset(1.2);
   hist->GetXaxis()->SetRangeUser(-0.5, +0.5);
   hist->GetYaxis()->SetRangeUser(-0.007, +0.007);

//  TLegend *legend = new TLegend(0.8,0.88,0.975,0.975);
//    //legend->SetHeader("filter: LHC");
//    legend->AddEntry(voltage,"modulation voltage","l");
//    legend->SetFillColor(0);
//  legend->Draw();

 c1->Modified();
 c1->Update();
}
