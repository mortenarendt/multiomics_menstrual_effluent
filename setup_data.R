# load and setup data for full publication

## TODO
## (Remove long format from files, and add gather() in the libs_init file)
### From ME objects
## _Samples Names_

### From phyloseq objects
## Remove _participant_, _Sample.name_, _samplenameold_ from phyloseq files, as this is the old code
## Remove _Barcode_,_Varioscan.c..c1._, _V1..h2o.volume._, _c2_, 
rm(list = ls())
load(file = '~/Dropbox/Bekzod&Isabella/Yongxin/data/tmp_import_dec2025.Rdata') # merged
rm(list = c('MEconc_newlong_old','PBconc_newlong_old','colorcodes','colorcodesnames','myround2'))

## Kill B2.PB from the ME set it is wrong. 

MEconc_new <- MEconc_new %>% 
  dplyr::select(`Samples #`,`Sample ID`,`Blood origen`,Batch,Participant:Period,Cycle,`Cycle day`:`Medication during sampling`,TSP:`bin-4`) %>% 
  filter(`Sample ID`!='B2.PB')

MEconc_newlong <- MEconc_newlong %>% 
  dplyr::select(`Samples #`,`Sample ID`,`Blood origen`,Batch,Participant:Period,Cycle,`Cycle day`:`Medication during sampling`,met,end_ppm:type,y,logy) %>% 
  mutate(type = 'ME-NMR') %>% 
  filter(`Sample ID`!='B2.PB')

PBconc_new <- PBconc_new %>% 
  dplyr::select(`Samples #`,Sample,`Blood origen`,Batch,Participant:Period,Cycle,`Cycle day`:`Medication during sampling`, TSP:`bin-tyramine-tyrosine`)

PBconc_newlong <- PBconc_newlong %>% 
  dplyr::select(`Samples #`,Sample,`Blood origen`,Batch,Participant:Period,Cycle,`Cycle day`:`Medication during sampling`,met,end_ppm:type,y,logy) %>% 
  mutate(type = 'PB-NMR')

load(file = '~/Dropbox/Bekzod&Isabella/16S_data/ME16s.RData')
# sd <- phyX@sam_data %>% data.frame %>% filter((str_detect(Sample.name,'neg') | str_detect(Sample.name,'poz')))
# sd %>% dplyr::select(Sample.name,BRK,Position.on.plate)
# sd %>% tail

load(file = '~/Dropbox/Bekzod&Isabella/ITS/ME_ITS.RData')

smd <- phyITS@sam_data %>% data.frame() %>% 
  dplyr::select(-participant,-Sample.name,-Batch,-samplenameold,-Barcode,-Varioscan.c..c1.,-V1..h2o.volume.,-c2) %>% dplyr::select(BRK,Position.on.plate,V2..µL.,Sample.ID,Blood.origen,Participant,Period,cycle,Cycle.day,day,cycle_day,cycle_part,Age:Medication.during.sampling,
                      TSP:bin.4) %>% sample_data()
phyITS@sam_data <- phyX@sam_data <- smd

rm(list = c('smd'))
save.image(file = '~/OneDrive - University of Copenhagen/KU_work/menstrual_effluent/multiomics_menstrual_effluent/MEdata.RData')

rm(list = ls())
load('~/Dropbox/Bekzod&Isabella/NMR data/analysis/NMRcategories_lbs.RData')
load('~/Dropbox/Bekzod&Isabella/NMR data/analysis/16scategories.RData')
load('~/Dropbox/Bekzod&Isabella/NMR data/analysis/ITScategories.RData')
save.image(file = '~/OneDrive - University of Copenhagen/KU_work/menstrual_effluent/multiomics_menstrual_effluent/summarystats.RData')


