#!/usr/bin/python3
import requests
from bs4 import BeautifulSoup
import re
import time
from datetime import datetime
from pathlib import Path

start_time=time.time()


hom = Path.home()
home=str(hom)


def stock_price(stock_id,country_index,shares_table):
    #initial value
    shares = None
    market_value = None
    with open(shares_table, "r", encoding="utf-8") as f:
        shares_list = f.readlines()
    for share_item in shares_list:
        data = share_item.split()
        if not data: continue # if not empty
        if (stock_id == data[0]):
            shares = data[1]
            break
    if country_index == "TPE":
        forex = 1
    else:
        web_curl_exchange="https://rate.bot.com.tw/xrt?Lang=zh-TW"
        response_exchange= requests.get(web_curl_exchange)
        soup_exchange = BeautifulSoup(response_exchange.text,"html5lib")
        rate_table = soup_exchange.find('table', attrs={'title':'牌告匯率'}).find('tbody').find_all('tr')
        forex = re.findall(r"(\d{2,2}\.{0,1}\d{0,4})",str(rate_table[0].find('td', attrs={'data-table':'本行即期買入'})))[0]
    if shares is not None:
        if int(shares) != 0:
            if stock_id != "org_cap":
                web_curl="https://www.google.com/finance/quote/"+stock_id + ":" + country_index
                response = requests.get(web_curl)
                soup = BeautifulSoup(response.text,"html5lib")
                market_value=int(int(shares)*float(re.findall(r"\$(\d{1,6}\.\d{1,3})",str(soup.find("div",class_=re.compile("YMlKec \w+"))).replace(",",""))[0])*float(forex))
            else:
                market_value = int(shares)
        else:
            market_value = 0
    else:
        market_value = None
    return market_value, shares

#print (stock_price("QQQ","NASDAQ",home + "/stock_config.txt"))

org_cap, org_cap_shares= stock_price("org_cap","TPE",home + "/stock_config.txt")

tw_006208, shares_006208 =stock_price("006208","TPE",home + "/stock_config.txt")

tw_00675L, shares_00675L=stock_price("00675L","TPE",home + "/stock_config.txt")

tw_00670L, shares_00670L=stock_price("00670L","TPE",home + "/stock_config.txt")

tw_2330, shares_2330=stock_price("2330","TPE",home + "/stock_config.txt")

usa_vt, shares_VT=stock_price("VT","NYSEARCA",home + "/stock_config.txt")

usa_qld, shares_QLD=stock_price("QLD","NYSEARCA",home + "/stock_config.txt")

usa_qqq, shares_QQQ=stock_price("QQQ","NASDAQ",home + "/stock_config.txt")


show_all="${:,.0f}".format(usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330)
show_tw="${:,.0f}".format(tw_006208+tw_00675L+tw_00670L+tw_2330)
show_usa="${:,.0f}".format(usa_vt+usa_qld+usa_qqq)

log=home + "/stock.log"
list_history = []
with open(log,'r') as in_file:
   in_file_line = in_file.readlines() 
   for line in in_file_line:
       list_history.append(line)


diff_all=usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330-float(re.findall(r"\$([\d,]+)",list_history[-1])[0].replace(",",""))
if diff_all >= 0:
    show_diff="${:,.0f}".format(diff_all)
else:
    show_diff="-${:,.0f}".format(-diff_all)

diff_pct=(usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330)-org_cap

if diff_pct >= 0:
    show_diff_pct="{:.2%}(${:,.0f})".format((usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330)/org_cap,abs(diff_pct))
else:
    show_diff_pct="{:.2%}(-${:,.0f})".format((usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330)/org_cap,abs(diff_pct))

with open(log,'a') as out_file:
    if (int(diff_all) <= 100000 and int(diff_all) >=0) or (int(diff_all) >= -10000 and int(diff_all)<=0):
        #print ("zero gains")
        out_file.write(str(datetime.now().strftime('%Y%m%d')) + "\t" + show_all + "\t" + show_tw + "\t" + show_usa + "\t" + show_diff + "\t\t" + show_diff_pct +'\n' )
    else:
        out_file.write(str(datetime.now().strftime('%Y%m%d')) + "\t" + show_all + "\t" + show_tw + "\t" + show_usa + "\t" + show_diff + "\t" + show_diff_pct +'\n' )
end_time=time.time()

#--20231203--portfolio--#
log_pflo=home + "/portfolio.log"
usa_vt+usa_qld+usa_qqq+tw_006208+tw_00675L+tw_00670L+tw_2330
show_usa_vt="${:,.0f}({:.2%})".format(usa_vt,usa_vt/(usa_vt+usa_qld+usa_qqq))
show_usa_qqq="${:,.0f}({:.2%})".format(usa_qqq,usa_qqq/(usa_vt+usa_qld+usa_qqq))
show_usa_qld="${:,.0f}({:.2%})".format(usa_qld,usa_qld/(usa_vt+usa_qld+usa_qqq))
if tw_006208+tw_00675L+tw_00670L+tw_2330 != 0:
    show_tw_006208="${:,.0f}({:.2%})".format(tw_006208,tw_006208/(tw_006208+tw_00675L+tw_00670L+tw_2330))
    show_tw_00675L="${:,.0f}({:.2%})".format(tw_00675L,tw_00675L/(tw_006208+tw_00675L+tw_00670L+tw_2330))
    show_tw_00670L="${:,.0f}({:.2%})".format(tw_00670L,tw_00670L/(tw_006208+tw_00675L+tw_00670L+tw_2330))
    show_tw_2330="${:,.0f}({:.2%})".format(tw_2330,tw_00670L/(tw_006208+tw_00675L+tw_00670L+tw_2330))
else:
    show_tw_006208="${:,.0f}({:.2%})".format(0,0)
    show_tw_00675L="${:,.0f}({:.2%})".format(0,0)
    show_tw_00670L="${:,.0f}({:.2%})".format(0,0)
    show_tw_2330="${:,.0f}({:.2%})".format(0,0)
with open(log_pflo,'a') as out_file_pflo:
    out_file_pflo.write(str(datetime.now().strftime('%Y%m%d')) + "\t" + show_all + "\t" + show_usa_vt + "\t" + show_usa_qqq + "\t" + show_usa_qld + "\t" + show_tw_006208 + "\t" + show_tw_00675L + "\t" + show_tw_00670L + "\t" + show_tw_2330 +'\n' )

#--20231226--portfolio-shares-#
log_pflo_share=home + "/portfolio_shares.log"
with open(log_pflo_share,'a') as out_file_pflo_share:
        out_file_pflo_share.write(str(datetime.now().strftime('%Y%m%d')) + "\t" + str(shares_VT) + "\t" + str(shares_QQQ) + "\t" + str(shares_QLD) + "\t" + str(shares_006208) + "\t" + str(shares_00675L) + "\t" + str(shares_00670L) + "\t" + str(shares_2330) +'\n' )

print("It takes {0:.4f} seconds".format(end_time-start_time))

