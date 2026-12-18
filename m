Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562795;
	b=J2Arde85CObe+OSHNrqaMilc2koisgh6QHX1u9oynjEERIAGbT2tdM1avdKiO/ruzX7T
	 NMbkFdlj/U5yuEW/y5Th5ogkW+jSf15wIwzKo8yiUT3LMVR/C6pTHnQh75iYz9SxOaaYx
	 5lkO6PZI5UQ371o1LqBqUdIp/vmpNssiMsnFrhMlcPVbr+a/NtoyTjz9+nMvMsfXmWLRp
	 rpTNc20o3jejH2HFBHmXNF/tGv1pNBhKCQQswV+kEAIXujJ3yqoC0x5xaui9B7O+qF+lq
	 8JP8/8bNGFh7bHAlpKu5ljnvPVpSmqBh0Bou1qjCniKnCBaGE/+PczWhX7eNIT4mFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
	b=Md5PVABCj2+zZ6+6LGt3PQ/gby2BXEBoX6S75bW2Bx8R2909bl67P2mTmnQdEDLOSrRE
	 asIZGSN06KpWGIbLFazQ+OsmQAY6KaKL/GizGC+ZcFxuSZJpk4RwmDh8hoB1O3i65CjQl
	 CUTfBFe4sJVexW0aqqUIQNzhJzm/D5+8uDWbJXgbPyQwMSnVaojRSXYEAVvVmPRZeLna8
	 8CsoGAlPUCuVbHEc+lEghhRUzPYRsByuH/SD8GvyJS5kgMPeBMAmgIy6P8koLH87FrvnO
	 3AQ44+ZD3Y1QJSRV1MZGIfZb7FggAYPtlGxhPAlHyhGFpBdjC3cZKQwxVlh353ikGnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izVJKnkI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSzXMj4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F08606A31D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izVJKnkI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSzXMj4G
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtwq23032571
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=; b=izVJKnkIS923Y2fL
	5pnpTLfs8BOdZi4VUk3wCwn5p7K7JfX9HTkMIZZucH7pQ//0iD3gyWxViuPvYa+5
	RofwQuz//iY01+F9CfVsrMOLzFjXjP7D6kJ4EVHwhKqFQwe53IwcXDx3wJvdMtTt
	E5fXLgXgnJwjLQiJOCeLP8eppo4FHNp1+u+aD2XUutco22aOgYLlEkG2WF8VRl98
	JHUBs2LV0Gk4TosArfhF8wgYZcJ3xEN2fouSQsO1GHCM7bl285fyI9pDRNnYbcU1
	KBp+WvNgJcbRYG7xxqXhbuLu3BzqB8OqgMfJivNjfrWJNmCSCbJUnFwrrF3rVWDT
	OLthPQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem2qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:59:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so279803885a.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 18:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562794; x=1798167594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
        b=iSzXMj4GeHlbanC1gVc32zpHfBASs+GG537wDVEEp+ffgybvwcXKtAYtUrEy4H8EOr
         1dp6PDM3Xm38GdlpKz61UKpEIeKotBGFxV5MPx1vtyVl4UQqc9pCg2jlBTQNeOK/OIZP
         zLR7efCD6muJBcHYwNHWO3rV9yDgbzx28QSl5YSsBi+ZE3NoAnW6un5UPtRaPqgq/WTL
         mDMFbq2xfEJi6V5DYspV+YHToq7UaYdGHFF/iNi6blYVHevjXceKHTd/BSYbFvWBGDus
         8gWc2NkaUGfjzhmpV09z4KI8RFJBv45wOzqGOtGCxmmjlqbDrk6VEEPwkXvnduXku+h1
         X4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562794; x=1798167594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
        b=PjXhlNEbW9DJmj5ao/aIAkX0F3gvwyb1+bqDJJSj0h08+zhXfPat+zy7t72Lb5iOk0
         12LnJLyVIB0vOAZeJ4gOlTnuYryxeYUF+8mtU7Ch4FfXMIqK6Anf1xALwyULyZIogIaJ
         QConaJDpu0HRQ8RXrKEH3X3JkMTw34NcgxFY85iLA2ufEpou2cZZ7zQuzE3BlVmO+heD
         sKtqtRXo6AOQT0h2LvmMkC3NkkpuTP/8Du/pqBOjnP/LzDOP8OCg5IB2S8w6KV01UN3v
         vly4wYckSmplWy0uTkLrBVM/vFBjURHa4OH8EDV7MQjCZwnvc/b05PHx7Yasz33qHoFW
         1uEA==
X-Forwarded-Encrypted: i=1; AL+hErH7jF5/SX2kmJ1XkhPvuQlEt9YsNVUsz/jHDUClMeFchiKxNJtJoa/iCNBAGdWt3IkvTe9z3tpzHP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Jp9zQVmeW1pl7qEZpqrwVFrn7/aNeah8b+zqSM67qLFvufeP
	AtCBhyGUx+PDbevozNJhQt+thQKphcESIOitfMG+jeNN9yD4vP8tA42ri40aLHAXZy7gTj0n7Af
	ZjVUZoQ4aj08A41GOuJoHXISOxcDWd7loDkaYY17XfrWIyI0k+uW/SxuWAVCHtV0=
X-Gm-Gg: AZFdTZd/9oAGca0BKOSRq5icPiWJA/q8snwG9RJLJ1uyCmJDNFHJ+XmBSNBGO0tS7Do
	DGbDL+FO39UM4GY00rR0PaHn0P3k/4hu3cQl/V+BTv/4PdKTbgwDW9wRloZwkDCiIDqavaVa9fi
	CPQHtxdfJK7zeg2qr2B9D97XjLhIO7mwbWJNT6tPkWOT1a7NG47kTxhSoJ+Y78fIFGEltA5+ZJz
	krkZpZGm/ooPIgE+cy6eLKeQfDDl+6ZHQnDOGklq+zlRU+suLsK6JFL6b9qfDNlIT5v6FwD/FBv
	KgxzCrXoEj4s5YDI9fZWwYITUvqlaO1TtIcC884nwwiS/OXmyvJduF1bkZWjIUhpVC5P4WaVhO8
	eWBdH9GL0t07iVCsQIhKEDP8S7GBOBVQpfF3/TbX4by7Yx3uskDKgbEABvjpPdSAFgu1z8+FrHI
	4vjOiVf2I50sLSUJNFtgcYouWCA1tXJHTQ1SSTvnqtQUxgaQ2hSoDiaDQUSj37iHhHCF2FmQek
X-Received: by 2002:a05:620a:4586:b0:949:710e:2cdb with SMTP id af79cd13be357-9504e490678mr207083785a.69.1797562793785;
        Thu, 17 Dec 2026 18:59:53 -0800 (PST)
X-Received: by 2002:a05:620a:4586:b0:949:710e:2cdb with SMTP id af79cd13be357-9504e490678mr207078985a.69.1797562793302;
        Thu, 17 Dec 2026 18:59:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 04:59:37 +0200
Subject: [PATCH 2/2] clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
In-Reply-To: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=incRWBdKSW1VG/ZUtiIAunetUn09+nyTS7++IWDbcBE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGeO84AMwCmfFMfrljBqolMP1EYvRqf0tbnF
 BL4xY2LD1SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShngAKCRCLPIo+Aiko
 1d9jB/43EISG63H0bCFA4Y/ZnFr+sPfdtEXQXi2nx/xghnBQPTl9jvWMr6GguX5/r7DPzKBMyRn
 5A7rP5BDPu2zpWSUAMopnFjme0hEApKsq5JH5HacC4Ardqwf+HTzkg1Ob73jRsMmhv/9CNQche5
 ObGh/tW/GBC2Ey+k/nae8w32naIS+JHT1fhRriA/FAcafabGylx/9LlcQqPWPivQ8DOhTuzjDSJ
 bjCC1kBTsK95wevypKAKf4KOUvgJlAWKCKW9rEvORhwIM8avEEAldmLHo8wvlu0QcB3gA4K/Z7w
 bFs51wycu+NDMKngUBFOsN+VAiZX1HbJ4vFpWq7ZrlYqfJSx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX7NcUgPjD8h6e
 yCdkIBLSKrbGI491BZwHd/XtJV0fKnXPsgaeYvu/9VeVPuxio3GD0g24tpucDhI5ZMQsFNJie/5
 1c1VoG146ic2fb7GVHn3O5pHzlhcJsI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX2J1qTall4MdU
 tEtFR23ghuRdorRvvvMVt4vwHoFn/iK6PL5hd5anpws7gqCG7rdirS6zWyvqTJ6MCKgV/moHMDd
 JlmndPP8h4B8ytYcmYqT/0JVFndB8Qa3U+yc0CxVQJgHTVOi2pK3AI4k7HgRyGY2xHqtqzqN3dH
 /IyJBH0e5uOfWXIZtXI26YLRAKGdJsMKVuAKraKema00uHzX4Q3xrQLZnKBKLa3cdaD3TGQKvtn
 DL2I2oY2PkwTm3IQUUTR3Y3reXnsd2BBSkeffQDQ6liiZr5L3Qqa4hDIig28OjEenq/UGBx4VnZ
 UIkajVmFoUSHBDJwn4MZbR7mXtb2hWdgFz7w/PpsJRz45f51dMqHFA/C7kmQkNTSx/HYiTUD2jP
 Lw8ZbNZAga8mht3xrOOP1SaGg9S+1L+H3HS44emcCW9ii/YyG8CFNrobdIIRZ6QnQak7gmnUxxi
 d3SOdjGVhu3PJs+0moQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a1aa cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=h_GjNfa0enLZ8MvnswMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: CzHd0gAdsnM4wGQu8ueTaPgqMAdx6gwn
X-Proofpoint-ORIG-GUID: CzHd0gAdsnM4wGQu8ueTaPgqMAdx6gwn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

The table has the same M/N = 4/5 for 3.072 MHz as the one of MSM8916.
That is too close to 1 for the MND counter: there is no suitable D, and
on MSM8916 the clock runs at 2.304 MHz.

Use M/N = 4/25 without the pre-divider, which gives the same rate.

Fixes: 1664014e4679 ("clk: qcom: gcc-msm8939: Add MSM8939 Generic Clock Controller")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8939.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8939.c b/drivers/clk/qcom/gcc-msm8939.c
index 3900a06189ff..ff2c1b51a705 100644
--- a/drivers/clk/qcom/gcc-msm8939.c
+++ b/drivers/clk/qcom/gcc-msm8939.c
@@ -1661,7 +1661,7 @@ static const struct freq_tbl ftbl_gcc_ultaudio_lpaif_i2s_clk[] = {
 	F(2304000, P_XO, 5, 3, 5),
 	F(2400000, P_XO, 8, 0, 0),
 	F(2822400, P_GPLL1, 16, 1, 20),
-	F(3072000, P_XO, 5, 4, 5),
+	F(3072000, P_XO, 1, 4, 25),
 	F(4096000, P_GPLL1, 9, 2, 49),
 	F(4800000, P_XO, 4, 0, 0),
 	F(5644800, P_GPLL1, 16, 1, 10),

-- 
2.47.3

