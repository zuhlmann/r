# install.packages("dataRetrieval", repos = "https://packagemanager.posit.co/cran/latest")
library(dataRetrieval)
rm(list=ls())

# 2025 Summer (pre-USGS dataRetreival revamp)

# siteINFOMulti <- readNWISsite(c('15295700', '15297475', '15295500', '15295600', '15296000', '15296300', '15296480', '15296500', '15296520', '15296550', '15296600', '15296950', '15297000', '15297100', '15297110', '15297200', '15297450', '15297470', '15297482', '15297485']))
# gage_num <-c('15295700', '15297475', '15295500', '15295600', '15296000', '15296300', '15296480', '15296500', '15296520', '15296550', '15296600', '15296950', '15297000', '15297100', '15297110', '15297200', '15297450', '15297470', '15297482', '15297485')
# daily_max=whatNWISdata(siteNumber=gage_num,service='dv',statCd="00001")
# readNWISpCode("00060")
# write.csv(siteINFOMulti, paste0(r"{C:/Users/UhlmannZachary/Documents/staging/test.csv}"),col.names=TRUE)

# ??readNWISdata

# AOI_shasta = c(-122.5,41.4,-121.7,42.5)
# AOI_san_antonio=c(-121.5, 35.6, -120.7, 36.3)
# begin <- as.Date("1998-02-01")
# end <- as.Date("1998-02-28")
# gage_ht <-readNWISdata(bBox=AOI_san_antonio, 
#   parameterCd="85599",
#   startDate = begin,
#   endDate = end)
# write.csv(gage_ht, paste0(r"{C:/Users/UhlmannZachary/Documents/staging/data_85599.csv}"),col.names=TRUE)
# 
# 
# AOI = c(-122.5,41.4,-121.7,42.5)
# sites_AOI_cfs<-c("11507500", "11509105", "11509200", "11509250", "11509340", "11509500", "11510700", "11516530")
# sites_AOI_gage_ht
# gage_sites <- whatNWISsites(siteNumber=sites_AOI)
# ca_sites <- whatNWISsites(stateCd="CA")
# write.csv(ca_sites, paste0(r"{C:/Users/UhlmannZachary/Documents/staging/CA_Sites.csv}"),col.names=TRUE)
# unique(gage_ht$site_no)
# countyCdLookup("CA",'Siskiyou')
# 
# rain <- readNWISdata(stateCD="CA",
#                      parameterCd="85599")


# 2026 February Leaburg Stage Ht
gage_id_leaburg = "USGS-1416390"
gage_id_tolt = "USGS-12148300"
gage_id = gage_id_tolt
t_leaburg = (seq(as.Date("2007/10/01"), as.Date("2025/10/01"), "years"))
t_tolt = (seq(as.Date("2019/10/01"), as.Date("2020/10/01"), "years"))
t = t_tolt
for (i in 1:(length(t)-1)){
  print(i)
  begin = t[i]
  end = t[i+1]
  print(begin, end)
  gage_ht <-read_waterdata_continuous(monitoring_location_id=gage_id,
                                      parameter_code=c("00060"),
                                      time = c(begin, end))
  if (exists('alldfs')){
    alldfs <- rbind(alldfs, gage_ht)
  } else {
    alldfs <- gage_ht
  }
  t2 = paste0(r"{E:/tolt/add_2026/gage_8300/gage_12148300_discharge_00060}", substr(end,1,4), ".csv")
  write.csv(gage_ht, t2, col.names=True)
  # write.csv(gage_ht, paste0(r"{C:\Box\MCM USERS\3.0 - Employees\zuhlmann\temporary\mckenzie_usgs_r_test/data_mckenzie_}", substr(end,1,5), ".csv"),col.names=TRUE)
}

# write.csv(alldfs, paste0(r"{C:\Box\MCM USERS\3.0 - Employees\zuhlmann\temporary\mckenzie_usgs_r_test/data_mckenzie2.csv}"),col.names=TRUE)

begin = as.Date("2025/10/01")
end = as.Date("2026/04/01")
gage_ht_2026 <-read_waterdata_continuous(monitoring_location_id=gage_id,
                                    parameter_code=c("00060"),
                                    time = c(begin, end))
fname2026 = paste0(r"{E:/tolt/add_2026/gage_8300/gage_12148300_discharge_00060}", substr(end,1,4), ".csv")
write.csv(gage_ht_2026, fname2026, col.names=True)

read_waterdata_parameter_codes('00065')
