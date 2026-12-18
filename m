Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635285;
	b=PSzpujT9Q+g/9LS3YzXvSim6Az7eTMnd0Zf0yVucCOpq/D+l3B/xBYa067mOcC2sNd9o
	 NESmbeGgHSBSap2byCrQ0+jpnAtkK/vC0otUxY+2V80StpwBPhq3u+DefYTSL0k6Aabn3
	 vTMUPD0TyeFpE3OW+lB8D60v7dgdGZrCNh1VYu3iMn9GPfyA/vtIdx8q8YBny8dLYamBD
	 xU74EaVc+gnpRT14ecayOunEo/sS6PSXi8vsY634FmgqoJ8m66qHLf7PR1h+Gm2iRrUkL
	 Vq65679vYTYoFtscnefYLRx+mnQ/do7db87gD3V87o51hD14Lbz0uz/KdE5zspfJVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=69kdqw75F3/Ksi522/hIwO0uRFEt/Ioorai4Y27d1T8=;
	b=ogtfi2puRCQelGeNoDOqaJRiFS1DE9xkjYR2rz4dweW1hU8UreWOoPvZ12A4JnNC+Epx
	 vyeaxfYzkjOJJ0sDEGWJfAm83fz85Dh3TVBeNPpuCU+k8vDvZcMDXxqX7fBWFxeoPdOt1
	 qJC6efMhRHWr70PufBxwaCI6JY9NXy6PwJ2tBdMQYC4139ChBK51EIEacA4nZxsKFrSgC
	 x1STWyxZOO2dZAAu9Q7Q4FInXV+TAw+5MTpwJT51mgF0VkiqPLdQ3/gmZHZsUSRf5UKsR
	 sEu3nnbPpXhdaSBNtpSTVltLxWsmLMlp9onKfiv0zsv5Bt/j4ovqmwyoJ8eIw2duHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHksgHBY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8+cSvaH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D27160875EA
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D27160875EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHksgHBY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8+cSvaH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXPQ331598
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	69kdqw75F3/Ksi522/hIwO0uRFEt/Ioorai4Y27d1T8=; b=ZHksgHBYXTqfhiiE
	KsyGhYpPUBdbqjDGABEBvBKVYlKsL58llpiJNNDTNvLgIvIpkl+SXKb1bscFTOu6
	FYW7vZUXztBEgNtdVFuYIrrahCAP1JvQH1dcz5fghbiZqXKIwW6ZdbqwPL/oiAoE
	HeLIA40YP8MmcgXAVMFOfqNsxouia9KUtAJOv3xzKvajqGkYr0Vvn8TGom9qyvzt
	I8hAQuzR9bll9AZNxC6iX6dw2wCHKPPrugqR9GMD5Fi4hKbctLDCQAyc+xeggqfk
	lhh0jiIKE/EOzHWnaHAuDEjYTz4qI8jGQ6Ow4AMWlI1x5WzwakHxcmgywvCNMST0
	JAjc5A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:08:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so584389385a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635284; x=1798240084; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69kdqw75F3/Ksi522/hIwO0uRFEt/Ioorai4Y27d1T8=;
        b=N8+cSvaHOhn9uw0alTWblvLzyo1B/J8k19JjWhAkpZObQWUHUK12nLjjNpP7u8+xC+
         EsMqB74dKYtHSawcMVwrEEjkMIHp7Hm1amwOn9jD9q84JnY1KtO3MNG8HBVoJMSml93+
         QcSXUhrGjojm4Psthlu5f4yH1+LsWRHVQTnPpfjl3ztwp55oJvvy8lgvYN8zfs8kgRBU
         ofC3Ky10KcR0F93LkwcxU8I/doipZmsdNR4x/Zv0mzH4vrqOgTHU1WeRBAhEtFNam6jm
         M2VqaB+jsj8ubPl4fNq9VFVCmqxWUPucdLg9Yxi2SVAbZw+/nWOolitRSHFWP0+2nktc
         ZAIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635284; x=1798240084;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69kdqw75F3/Ksi522/hIwO0uRFEt/Ioorai4Y27d1T8=;
        b=Me/RMU3TUetVyYHYPkPb7gOvYE/styyqsNCZrYx60U8C7rkiTZvXzWs1CdBlcMbjgF
         pzyg7UNbJXiHHyb5L/jRFCJ4imO7OsynkWm9Pz7zENVggHCw3TBvXkW86cEx9KJC3f9N
         YaikX74zXhtHztzuRLkNV+4oMqPXILwurB+jL+Um8isD3U4MtE8aaNlNUjV37Brjk7H/
         PcBxSSRzkrywVGBgHXbZiUxvamdhUpA4jQpoF83bQfC9Jt+7xvC4jdxC5n0gcKr4Xt0C
         PUPRUGauMnRA+sarLAFXymyV2Xr2CAjNYyl4mnVpA9Ft1BXEAAI5g/6FOSjZeHkqK30P
         YJUg==
X-Forwarded-Encrypted: i=1; AL+hErFMpenkwhlCEQdnmOb6EL5i/mF28s7pS3tNO4oMMcSCnglwpCo97Vk8YY+M8kz97qmI3UgKqWJLtLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyArNE/ANd+zfifDySYlNRfLL7CCtwl2pyCbBbi22HJYL7hVN8
	ic2oxVvIFHuynjinEFML/ShC8DUVxHo4RgSqILQN8AGx/TSMkfCF7OuG5ChBD3Z6dMyBcRXOW9R
	y1yZUdvnSmBm0AftwVOA/3oVAhkevRjhQ4MkllHwnH+rPCY+4RLnO0r6+K4tz4YY=
X-Gm-Gg: AZFdTZcLEC3XgKMPq6pLeY9vOCVjdFHKvoU/2O+ouF5SAdKv10+FuX+8H7QmKabZrag
	4e3yXbsqSI2m1BE8DJqaeNKB6XTRwGBGiRtarZhe5Ia2DB16QrDN0LDTBWiO+xb4zwlz+/ckyNB
	VPY9PtSYx+kPB3w+i6dbqQ+tE/f93Avx69RIGFQtuN0dWje9QqnBHdpZ6V3d4t+OQDw2pToSNq1
	VrhHlO5H8Z7ALt0aSgLQV11ucgTFa2o1i0VbefN28WFkhJriuO1ghzQdi5mzwD0TnC60N/iNDEM
	IV9xtt2XSjp4OCutKtDKwKbhJYbHsCU1qD0cDg99UbyEvqpmobfRZbRTmvnLQL98VTtZdpU//s9
	Swk+1nAnyFSYhMVTHTP5t/pM+2uORvzPKCupL7X5/ZhgucM/bpUYUsXSayTDl45Cleu2mNOQ1PE
	aygBz1OAxdwqQH7Ei654elQ1WLOxJ72tUihhe+Pq3+Xj78X+38zD/HlV+TM/c9JPi36t9uJY8B
X-Received: by 2002:a05:620a:c42:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-951de5824e8mr8389085a.81.1797635283654;
        Fri, 18 Dec 2026 15:08:03 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-951de5824e8mr8383485a.81.1797635283035;
        Fri, 18 Dec 2026 15:08:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:08:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:32 +0200
Subject: [PATCH v16 48/70] cpufreq: qcom-hw: Add kerneldoc to some
 functions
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
Message-Id: <20261219-cpr3-gfx-v16-48-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4124;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wQ9rb64se82SWAFVEyZiojJvCj9UtZwNs0ZwnfJCnys=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw4LdRBhn6svQ8npa+k2qkqGKhmoj7kL1/o2
 rLKL6GXTAiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8OAAKCRCLPIo+Aiko
 1daXB/9SfCcpvO3mWkw5srfNHnwtciHttcMWfRDtjYnWdp0i2w8Q5JCdvno/yVz7ajnvxjRTxen
 RsaOxbdIdNEyCY/uHHVttqx8F2/yVMhQtacO+7P1ivT/wXCDYPBjV9qbPipmVRjD33u5kCqrHvG
 mXRir0jvd8XQNfNwstDoIdr0dDWYKJyYGZRmhZNpI9wdJkTwD9+VTjM2U0cU0kvzPJujfJcVQTE
 nIeXDOF6otkuio+yc6gZ8O1X2rLCW1H6+pB4+oZFMuoRYg/1wHPCPfMHrIp4xlnYXATQRcSK5d1
 kDZlx8KQrJ1YzmkPdy29WXzGqAc/jo9Z2fVIkbqtM5e2vji7
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: I4tDTL-KRpMmPr97lWeH1mLtuHLsuEeG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxsYyrU5faXza
 5qqt9asGII0Vgu2wy7JhWCoiW3Uda4mtkaiVnMAB1fieTxnkgC1mK4bpbKyiq4pacZFLWcuXAkf
 beOKSgMplF/rHll7hAa/WOQoDEWy2JA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8Su+QDk9ul0w
 Fa+uC/Zeph2I6Jre71itbF9gz+UJhUoBiPBSySVondtfWbzl3bCBtPfFQ7tsaonPyTcAy7cnFur
 kB22VHHBzf3ts6VXVE4jyGP6YpIer9JEPf23SL6692o7B62G0moQdL/Bsx+T8Tu9O5gEM4oQMbu
 RpIo2VPMm9qqC28O7t0C3CytppXeay4NID+UTpJRoHIKSzdgZxpr6bCwYuL9+SKvVWl7g702Md7
 teTeuYJqcpYxUusZpblzcCPqB4fW+yBPLNSfgBu/FL3bGoeKGujxDFPf39ZDM1GPejXI5gy1xhG
 14GHx2pAviPh9JIUu3vpEJ01MuctItgL9FMKBU+5a1cM4lnvQ51D6LMr8LeNizhDdJEgdGMC7F4
 +L0WdqUrF4eugRzK7B6j77MoKr7guWDahzfoq3ZZniFvioiMmW/w2b6rm6uGJ4M/MX+fHaxusvO
 hMifIpGymun/Oo/IHyg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bcd4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tVI0ZWmoAAAA:8
 a=EUspDBNiAAAA:8 a=FVDAJTKge8yKgaQ3V54A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: I4tDTL-KRpMmPr97lWeH1mLtuHLsuEeG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

Some functions may not be very straightforward to understand:
add kerneldoc to some ones in order to improve readability.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[db: document the cpu_dev parameter of qcom_cpufreq_update_opp()]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 55 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 2f731ec31774..3f420677f5c2 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -71,6 +71,13 @@ static struct {
 static unsigned long cpu_hw_rate, xo_rate;
 static bool icc_scaling_enabled;
 
+/**
+ * qcom_cpufreq_set_bw() - Set interconnect bandwidth
+ * @policy:   CPUFreq policy structure
+ * @freq_khz: CPU Frequency in KHz
+ *
+ * Returns: Zero for success, otherwise negative value on errors
+ */
 static int qcom_cpufreq_set_bw(struct cpufreq_policy *policy,
 			       unsigned long freq_khz)
 {
@@ -92,6 +99,20 @@ static int qcom_cpufreq_set_bw(struct cpufreq_policy *policy,
 	return ret;
 }
 
+/**
+ * qcom_cpufreq_update_opp() - Update CPU OPP tables
+ * @cpu_dev:  CPU device
+ * @freq_khz: CPU Frequency for OPP entry in KHz
+ * @volt:     CPU Voltage for OPP entry in microvolts
+ *
+ * The CPU frequencies and voltages are being read from the Operating
+ * State Manager (OSM) and the related OPPs, read from DT, need to be
+ * updated to reflect what the hardware will set for each p-state.
+ * If there is no OPP table specified in DT, then this function will
+ * add dynamic ones.
+ *
+ * Returns: Zero for success, otherwise negative value on errors
+ */
 static int qcom_cpufreq_update_opp(struct device *cpu_dev,
 				   unsigned long freq_khz,
 				   unsigned long volt)
@@ -112,6 +133,17 @@ static int qcom_cpufreq_update_opp(struct device *cpu_dev,
 	return dev_pm_opp_enable(cpu_dev, freq_hz);
 }
 
+/**
+ * qcom_cpufreq_hw_target_index() - Set frequency/voltage
+ * @policy:   CPUFreq policy structure
+ * @index:    Performance state index to be set
+ *
+ * This function sends a request to the Operating State Manager
+ * to set a Performance State index, so, to set frequency and
+ * voltage for the target CPU/cluster.
+ *
+ * Returns: Always zero
+ */
 static int qcom_cpufreq_hw_target_index(struct cpufreq_policy *policy,
 					unsigned int index)
 {
@@ -163,6 +195,13 @@ static unsigned int qcom_cpufreq_get_freq(struct cpufreq_policy *policy)
 	return policy->freq_table[index].frequency;
 }
 
+/**
+ * __qcom_cpufreq_hw_get() - Get current Performance State from OSM
+ *                           (after throttling, if supported)
+ * @policy:   cpufreq policy of the CPU/cluster to query
+ *
+ * Returns: Current CPU/Cluster frequency or zero
+ */
 static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
 {
 	struct qcom_cpufreq_data *data;
@@ -201,6 +240,17 @@ static unsigned int qcom_cpufreq_hw_fast_switch(struct cpufreq_policy *policy,
 	return policy->freq_table[index].frequency;
 }
 
+/**
+ * qcom_cpufreq_hw_read_lut() - Read Lookup Table from the OSM
+ * @cpu_dev:   CPU device
+ * @policy:    CPUFreq policy structure
+ *
+ * The Operating State Manager Lookup Table can always be read, even
+ * in case it was pre-programmed by the bootloader or by TrustZone.
+ * Read the LUT from it in order to build OPPs containing DVFS info.
+ *
+ * Returns: Zero for success, otherwise negative number on errors.
+ */
 static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 				    struct cpufreq_policy *policy)
 {
@@ -302,6 +352,11 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 	return 0;
 }
 
+/*
+ * qcom_get_related_cpus - Get mask of CPUs in the same frequency domain
+ * @index: CPU number
+ * @m:     Returned CPU mask
+ */
 static void qcom_get_related_cpus(int index, struct cpumask *m)
 {
 	struct device_node *cpu_np;

-- 
2.47.3

