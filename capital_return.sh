#!/bin/bash
stock_return=~/"stock.log"
capital_return=~/"capital.log"
tmp_file=~/"tempx.log"
cat $stock_return | sed 's/\$//g' | sed 's/,//g' | sort -n -k2,2 | grep -v total > $tmp_file
minimum_date=`head -1 $tmp_file | awk '{print $1}'`
maximum_date=`tail -1 $tmp_file | awk '{print $1}'`

echo "-----------------------------------------------------------------------------------------------" > $capital_return
echo "Maximum and minimum capital for all years" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
echo -e Date"\t\t"All_cap"\t\t"TW_cap"\t\t"US_cap"\t\t"Gains"\t\t"Ratio"("Gains")" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
grep -w $minimum_date $stock_return | head -1 >> $capital_return
grep -w $maximum_date $stock_return | head -1 >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
rm $tmp_file


#--20231203--portfolio--#
pflo_log=~/"portfolio.log"
echo "Stock portfolio today" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return


echo -e Date"\t\t"usa_vt"\t\t\t\t"usa_qqq"\t\t\t"usa_qld >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
today_pflo=`tail -1 $pflo_log  | awk '{print $1}' | head -1`
usa_vt_pflo=`tail -1 $pflo_log  | awk '{print $3}' | head -1`
usa_qqq_pflo=`tail -1 $pflo_log  | awk '{print $4}' | head -1`
usa_qld_pflo=`tail -1 $pflo_log  | awk '{print $5}' | head -1`
echo -e $today_pflo"\t"$usa_vt_pflo"\t\t"$usa_qqq_pflo"\t\t"$usa_qld_pflo >> $capital_return

echo "-----------------------------------------------------------------------------------------------" >> $capital_return
#-----------------------#

echo -e Date"\t\t"tw_006208"\t\t\t"tw_00675L"\t\t\t"tw_00670L >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
tw_006208_pflo=`tail -1 $pflo_log  | awk '{print $6}' | head -1`
tw_00675L_pflo=`tail -1 $pflo_log  | awk '{print $7}' | head -1`
tw_00670L_pflo=`tail -1 $pflo_log  | awk '{print $8}' | head -1`
echo -e $today_pflo"\t"$tw_006208_pflo"\t\t"$tw_00675L_pflo"\t\t"$tw_00670L_pflo >> $capital_return

echo "-----------------------------------------------------------------------------------------------" >> $capital_return

#this_year=`date +%Y`
#grep "^$this_year" $stock_return > $tmp_file

#--231118--for recent year--#
now=`date +%Y%m%d`
year_now=`date +%Y`
lstyr_frm_now=$(date +%Y%m%d -d "$now - 365 day")
lstqt_frm_now=$(date +%Y%m%d -d "$now - 90 day")
lstmt_frm_now=$(date +%Y%m%d -d "$now - 30 day")
lstwk_frm_now=$(date +%Y%m%d -d "$now - 7 day")
lstyr_frm_now_line=`grep -n $lstyr_frm_now  stock.log | sed 's/:/ /g' | awk '{print $1}' | head -1`
lstqt_frm_now_line=`grep -n $lstqt_frm_now  stock.log | sed 's/:/ /g' | awk '{print $1}' | head -1`
lstmt_frm_now_line=`grep -n $lstmt_frm_now  stock.log | sed 's/:/ /g' | awk '{print $1}' | head -1`
lstwk_frm_now_line=`grep -n $lstwk_frm_now  stock.log | sed 's/:/ /g' | awk '{print $1}' | head -1`
yoy_frm_now_line=`grep -n ^$year_now stock.log | sed 's/:/ /g' | awk '{print $1}' | head -1`
all_line=`cat stock.log | wc -l`
lstry_frm_now_lines=$((all_line-lstyr_frm_now_line))
lstqt_frm_now_lines=$((all_line-lstqt_frm_now_line))
lstmt_frm_now_lines=$((all_line-lstmt_frm_now_line))
lstwk_frm_now_lines=$((all_line-lstwk_frm_now_line))
yoy_frm_now_lines=$((all_line-yoy_frm_now_line))

tail -n $lstry_frm_now_lines $stock_return > $tmp_file

tail -n $lstqt_frm_now_lines $stock_return > $tmp_file.qt
tail -n $lstmt_frm_now_lines $stock_return > $tmp_file.mt
tail -n $lstwk_frm_now_lines $stock_return > $tmp_file.wk
tail -n $yoy_frm_now_lines $stock_return > $tmp_file.yoy

#---------------------------#

cat $tmp_file | sed 's/\$//g' | sed 's/,//g' | sort -n -k2,2 | grep -v total > $tmp_file.1
mv $tmp_file.1 $tmp_file
minimum_date=`head -1 $tmp_file | awk '{print $1}'`
maximum_date=`tail -1 $tmp_file | awk '{print $1}'`

cat $tmp_file.qt | sed 's/\$//g' | sed 's/,//g' | grep -v total > $tmp_file.qt.1
mv $tmp_file.qt.1 $tmp_file.qt
stqt_cap=`head -1 $tmp_file.qt | awk '{print $2}'`
edqt_cap=`tail -1 $tmp_file.qt | awk '{print $2}'`

cat $tmp_file.mt | sed 's/\$//g' | sed 's/,//g' | grep -v total > $tmp_file.mt.1
mv $tmp_file.mt.1 $tmp_file.mt
stmt_cap=`head -1 $tmp_file.mt | awk '{print $2}'`
edmt_cap=`tail -1 $tmp_file.mt | awk '{print $2}'`

cat $tmp_file.wk | sed 's/\$//g' | sed 's/,//g' | grep -v total > $tmp_file.wk.1
mv $tmp_file.wk.1 $tmp_file.wk
stwk_cap=`head -1 $tmp_file.wk | awk '{print $2}'`
edwk_cap=`tail -1 $tmp_file.wk | awk '{print $2}'`

cat $tmp_file.yoy | sed 's/\$//g' | sed 's/,//g' | grep -v total > $tmp_file.yoy.1
mv $tmp_file.yoy.1 $tmp_file.yoy
styoy_cap=`head -1 $tmp_file.yoy | awk '{print $2}'`
edyoy_cap=`tail -1 $tmp_file.yoy | awk '{print $2}'`

cat $tmp_file | sed 's/\$//g' | sed 's/,//g' | sort -n -k3,3 | grep -v total > $tmp_file".tw".1
mv $tmp_file".tw".1 $tmp_file".tw"
minimum_date_tw=`head -1 $tmp_file".tw" | awk '{print $1}'`
maximum_date_tw=`tail -1 $tmp_file".tw" | awk '{print $1}'`

cat $tmp_file | sed 's/\$//g' | sed 's/,//g' | sort -n -k4,4 | grep -v total > $tmp_file".us".1
mv $tmp_file".us".1 $tmp_file".us"
minimum_date_us=`head -1 $tmp_file".us" | awk '{print $1}'`
maximum_date_us=`tail -1 $tmp_file".us" | awk '{print $1}'`


echo "Maximum and minimum capital for recent year" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
echo -e Date"\t\t"All_cap"\t\t"TW_cap"\t\t"US_cap"\t\t"Gains"\t\t"Ratio"("Gains")" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return


check_min_gain_zero=`grep -w $minimum_date $stock_return | head -1 | awk '{print $5}' | grep "\\$0" | wc -l`
check_max_gain_zero=`grep -w $maximum_date $stock_return | head -1 | awk '{print $5}' | grep "\\$0" | wc -l`


if [[ $check_min_gain_zero -eq 1 ]] 
then
	grep -w $minimum_date $stock_return | head -1 | awk '{print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t\t"$6}' >> $capital_return
else
	grep -w $minimum_date $stock_return | head -1 | awk '{print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t"$6}' >> $capital_return
fi
if [[ $check_max_gain_zero -eq 1 ]]
then
	grep -w $maximum_date $stock_return | head -1 | awk '{print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t\t"$6}' >> $capital_return
else
	grep -w $maximum_date $stock_return | head -1 | awk '{print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t"$6}' >> $capital_return
fi


echo "-----------------------------------------------------------------------------------------------" >> $capital_return
echo "Capital today" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
echo -e Date"\t\t"All_cap"\t\t"TW_cap"\t\t"US_cap"\t\t"Gains"\t\t"Ratio"("Gains")" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return


tail -1 $stock_return | head -1 | awk '{print $1"\t"$2"\t"$3"\t"$4"\t"$5"\t"$6}' >> $capital_return

echo "-----------------------------------------------------------------------------------------------" >> $capital_return

echo "Return of week month quarter and YoY" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return
echo -e Week"\t\t"Month"\t\t"Quarter"\t\t"YoY >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return


#qt_ratio=`echo "$edqt_cap/$stqt_cap*100" | bc -l `
qt_rat=`echo "$edqt_cap $stqt_cap" | awk '{printf "%0.2f%\n",$1/$2*100}'`
#mt_ratio=`echo "$edmt_cap/$stmt_cap*100" | bc -l `
#mt_rat=`echo $mt_ratio | awk '{printf "%0.2f%\n",$1}'
mt_rat=`echo "$edmt_cap $stmt_cap" | awk '{printf "%0.2f%\n",$1/$2*100}'`
#wk_ratio=`echo "$edwk_cap/$stwk_cap*100" | bc -l `
#wk_rat=`echo $wk_ratio | awk '{printf "%0.2f%\n",$1}'`
wk_rat=`echo "$edwk_cap $stwk_cap" | awk '{printf "%0.2f%\n",$1/$2*100}'`

#yoy_ratio=`echo "$edyoy_cap/$styoy_cap*100" | bc -l `
#yoy_rat=`echo $yoy_ratio | awk '{printf "%0.2f%\n",$1}'`
yoy_rat=`echo "$edyoy_cap $styoy_cap" | awk '{printf "%0.2f%\n",$1/$2*100}'`

echo -e $qt_rat"\t\t"$mt_rat"\t\t"$wk_rat"\t\t"$yoy_rat >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return



echo "85% 70% 55% of maximum capital for this year" >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return

today_cap=`tail -1 $stock_return | awk '{print $2}' | head -1`
maximum_cap=`grep -w $maximum_date $tmp_file | awk '{print $2}' | head -1`
maximum_format=`printf "$%'.f\n" $maximum_cap`
#maximum_85p=`echo "$maximum_cap*0.85" | bc -l`
maximum_85p=`echo "$maximum_cap" | awk '{printf "%0.2f\n",$1*0.85}'`
maximum_85p_format=`printf "$%'.f\n" $maximum_85p`
#maximum_70p=`echo "$maximum_cap*0.7" | bc -l`
maximum_70p=`echo "$maximum_cap" | awk '{printf "%0.2f\n",$1*0.70}'`
maximum_70p_format=`printf "$%'.f\n" $maximum_70p`
#maximum_55p=`echo "$maximum_cap*0.55" | bc -l`
maximum_55p=`echo "$maximum_cap" | awk '{printf "%0.2f\n",$1*0.55}'`
maximum_55p_format=`printf "$%'.f\n" $maximum_55p`
today_value=`echo  $today_cap | sed 's/\\$//g' | sed 's/,//g'`
#today_max_ratio=`echo "$today_value/$maximum_cap*100" | bc -l `
today_max_ratio=`echo "$today_value $maximum_cap" | awk '{printf "%0.2f%\n",$1/$2*100}'`
td_max_rat=`echo $today_max_ratio | awk '{printf "%0.2f%\n",$1}'`

today_cap_tw=`tail -1 $stock_return | awk '{print $3}' | head -1`
maximum_cap_tw=`grep -w $maximum_date_tw $tmp_file".tw" | awk '{print $3}' | head -1`
maximum_format_tw=`printf "$%'.f\n" $maximum_cap_tw`
#maximum_85p_tw=`echo "$maximum_cap_tw*0.85" | bc -l`
maximum_85p_tw=`echo "$maximum_cap_tw" | awk '{printf "%0.2f\n",$1*0.85}'`
maximum_85p_format_tw=`printf "$%'.f\n" $maximum_85p_tw`
#maximum_70p_tw=`echo "$maximum_cap_tw*0.7" | bc -l`
maximum_70p_tw=`echo "$maximum_cap_tw" | awk '{printf "%0.2f\n",$1*0.70}'`
maximum_70p_format_tw=`printf "$%'.f\n" $maximum_70p_tw`
#maximum_55p_tw=`echo "$maximum_cap_tw*0.55" | bc -l`
maximum_55p_tw=`echo "$maximum_cap_tw" | awk '{printf "%0.2f\n",$1*0.55}'`
maximum_55p_format_tw=`printf "$%'.f\n" $maximum_55p_tw`
today_value_tw=`echo  $today_cap_tw | sed 's/\\$//g' | sed 's/,//g'`
#today_max_ratio_tw=`echo "$today_value_tw/$maximum_cap_tw*100" | bc -l `
today_max_ratio_tw=`echo "$today_value_tw $maximum_cap_tw" | awk '{printf "%0.2f\n",$1/$2*100}'`
td_max_rat_tw=`echo $today_max_ratio_tw | awk '{printf "%0.2f%\n",$1}'`


today_cap_us=`tail -1 $stock_return | awk '{print $4}' | head -1`
maximum_cap_us=`grep -w $maximum_date_us $tmp_file".us" | awk '{print $4}' | head -1`
maximum_format_us=`printf "$%'.f\n" $maximum_cap_us`
#maximum_85p_us=`echo "$maximum_cap_us*0.85" | bc -l`
maximum_85p_us=`echo "$maximum_cap_us" | awk '{printf "%0.2f\n",$1*0.85}'`
maximum_85p_format_us=`printf "$%'.f\n" $maximum_85p_us`
#maximum_70p_us=`echo "$maximum_cap_us*0.7" | bc -l`
maximum_70p_us=`echo "$maximum_cap_us" | awk '{printf "%0.2f\n",$1*0.70}'`
maximum_70p_format_us=`printf "$%'.f\n" $maximum_70p_us`
#maximum_55p_us=`echo "$maximum_cap_us*0.55" | bc -l`
maximum_55p_us=`echo "$maximum_cap_us" | awk '{printf "%0.2f\n",$1*0.55}'`
maximum_55p_format_us=`printf "$%'.f\n" $maximum_55p_us`
today_value_us=`echo  $today_cap_us | sed 's/\\$//g' | sed 's/,//g'`
#today_max_ratio_us=`echo "$today_value_us/$maximum_cap_us*100" | bc -l `
today_max_ratio_us=`echo "$today_value_us $maximum_cap_us" | awk '{printf "%0.2f\n",$1/$2*100}'`
td_max_rat_us=`echo $today_max_ratio_us | awk '{printf "%0.2f%\n",$1}'`

echo -e Ratio"\t"All_cap"\t\t\t"TW_cap"\t\t\t"US_cap >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return

echo -e "today\t"$today_cap"("$td_max_rat")""\t"$today_cap_tw"("$td_max_rat_tw")""\t"$today_cap_us"("$td_max_rat_us")" >> $capital_return
echo -e "100%\t"$maximum_format"\t\t"$maximum_format_tw"\t\t"$maximum_format_us >> $capital_return
echo -e "85%\t"$maximum_85p_format"\t\t"$maximum_85p_format_tw"\t\t"$maximum_85p_format_us >> $capital_return
echo -e "70%\t"$maximum_70p_format"\t\t"$maximum_70p_format_tw"\t\t"$maximum_70p_format_us >> $capital_return
echo -e "55%\t"$maximum_55p_format"\t\t"$maximum_55p_format_tw"\t\t"$maximum_55p_format_us >> $capital_return
echo "-----------------------------------------------------------------------------------------------" >> $capital_return

rm $tmp_file
rm $tmp_file".tw"
rm $tmp_file".us"
rm $tmp_file".qt"
rm $tmp_file".mt"
rm $tmp_file".wk"
rm $tmp_file".yoy"

