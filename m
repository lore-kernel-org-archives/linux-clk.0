Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591113;
	b=aHpZTyaMCx+67kOSTJTJeN63dhG7gG+SSd0ynvYmZlETjJff2xSLUCsmdEmzrIc5JMrs
	 cu3W+m+vUcZGqv60jn3mnSFWUomZEe8RyjQioGIUjWOt6cS6RWsMB86r4r322teQFbDu0
	 o0lghO0Wle6w6voQxzjpLKeL0rnIBa9s4W3rf7exfBnk7aY4R+TqesHPLCgEBlRAs68CW
	 NPKnN7s0q7Et7etmYBMCDGof+/uCVm2kSHpM8ukK92S6vrchh/6YrlauEwm/d8rnbrO40
	 RnBwti5dET6DIWv+9l8Ha49bs2hmK8Mk/iRjm8OYRYZDiGUwjWxSURQYxmBGor8YCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
	b=gfqkjZlMzWkgM5tHhDafKweuT9qTyJZLYLTDySfyKIaS8lLJwPzlTzyGYGvcfSvhzkj7
	 GQDLr4I1OUTojp/5O0RUet7BCgP40Ur19XTOC2X7cEoMSApshQtLUJMO9QQWnif5QEBEr
	 3a/mgR1HZrfwazancjZhqSi0jbt0SsfwvR7pgZpH9gYzLsi0KIRfqm9m92X6qKhpcNj6n
	 rciJEr3RJmpkK/5gM2guzGe0/wfOZlUgzH6JKUrS9kbJWL5YFbF0XV1X+26idp8cTBEc+
	 GCaiGFF7kGHWqQL9ayz/PLQ0mAtgfSgB4m4bPLlnwV+hnCoiFsRtRDx8xwu0hF+WhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B985606A333
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B985606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q04t1844612
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=; b=l9nJp52Ugvk1qf9E
	fvymQ1dZA60uwbWppqyQcD9LguZ8nJwI9xvdFD7g0DhpNE6oXDEW4viNGUx+PAnJ
	KXjaDSuHrWAVlC3f0wSp+FdBthhDai4kQz23jL+VlNYaILSJ58pp0zghD6eBjdPE
	qCPBHqv/D/xZwL+DtexfWaddPJppUONIfzZ3k2G+oHUT0R0pAuGiNirwesgVxDjT
	pCCf79Yaz3PwEUVB+B6nrzN8JHz29SmvYJQ8rPGjCG5EvAd8TQaIS/0JrjIoahj8
	VR137xoSSIM/YgkEpnUUaTVA/OYsBDIhYVDRxbYV1CO83jUzrgt8tDSQqB7ioefi
	WlNbJw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp13bw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2304e2653so633671b3a.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591110; x=1798195910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=QBKCWPlwYHCDObs1M5k6+8MjtAuzzUHT/w/djJdC9g3S2mcnVj5F1RlQc2jKE3NuX+
         aMbH7Pfpx1ZIc8GW9n2F31jGNHEWlXwr6qKgNUTDfTIPgfeyc6O71KelGbrMP207LuTd
         MVXzDb/Ul8vWi0JCejb7LxdjqocTIcibSY21VoFmoYldUgVTLb4Q6CBm7CrW+gzltpuF
         JBki4Fdb2YcIC/7mdnhQccgOa0aledHq8H55pK6Qr1SJrdmzJ3CCygA6de+lwfajiyHa
         pgUxLslJu/eJDzl+Y49ePYbZuvTIgpxR3vStL3d4zEqNDRgorRadUAG0x9R2cf/vaUYM
         /5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591110; x=1798195910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=1RrKzfrnw0kwGGxX/ELWtNKfOme7fmpk9J2n56f77KWG7I4lF7f+NpfkOZpjh5MaVG
         JsG9+9qjyfBIT4soveBogmxvZ+JeZXcg1vOdZPWOaYf8JBG8Re1+TPvczxSTtki7ncXT
         w0R8DSpO7fYqe6nn4DyuoyGCbTnHZVQEq7/ee3F6NbuJNYHpgTLHZBEFYw4f0RJJe7jr
         RnDOiD4CJ8zhVhX3himq5fc4Z2Gp6ifHlNVr9I8c+IChY9RQgBjYgX+7FfRFaqWI9rsz
         Jzo+kLio4+qdDPE0RAy6zx0oTJ8XvNI3ZK+HaChm/QuBcgHdJH7NQ7+8nnPvhMx8bj0s
         /9/A==
X-Forwarded-Encrypted: i=1; AL+hErGm93kj2U2M/uNJ32vcU2k+zXD9tt724CeTwo48htmeoVqeaXigllAtqvbjqVpOExW38RIaTx7fCFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmLAGw6RkFfm5P55l1nGpprjT8jM3qVkOHiWM9Btmi0RwDIPXB
	Vrm0DoU0U955fZDJL4Wg42F5tWWZSLZ1rroh1r2QAmAjU8hIH8tZ1amq9v8bf2bzYszb68GEJWy
	Q0CPs0fxl3r3ww7Y2ND+wHTlTefWFSHkB6z56NKTzEB7NWlRTjeAm+b0dD1uIiKU=
X-Gm-Gg: AZFdTZcHt73+bwzGWkX5Rs7TiH03hSM6c8mi+Yq4Of2ydjek9jhkSLcgnJakz1CBoQb
	WBYhTp8/3GjqYJdkGGVicf9vsMAG2JmE3AMjIz8Xufi5QXljbRvE1y1AR0POph3KLnGGC+JxzV5
	ixLudtEv49rzRscKeNZrSGH5paE//9yaaQ1zDGV2O/2FcSRnYx18aEpqoT1EZa6zOtv9GzoeM5H
	GxzA/Y+/iL+Yff4ONguw/NPuFpRzlN2UJEniYL/yEFVz83LtmsKAxHDt+wzctE4MvHW2H1K/jvk
	KaTsj6Cr8yz0Tf55Zp8boqMixDewa3GCbWM6BJhOgO8EqmnZnLZrJIzhVaB7X6be0dnvi1R/d8C
	w8UIK93nMdfMC0wAo1Q79g58qzMJMUc4AIvIQ3xVQnV0i1icFDvWNGdSGP8ePIKo0qiNpfa7AWE
	2OZW92Xjl1B+t5Wxs=
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936599b3a.22.1797591110409;
        Fri, 18 Dec 2026 02:51:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936568b3a.22.1797591109840;
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:15 +0530
Subject: [PATCH 3/8] clk: qcom: camcc-sm8650: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-3-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: jEaUT1SnpzLktmx9CZ_tUSvyiJ_3KFej
X-Proofpoint-ORIG-GUID: jEaUT1SnpzLktmx9CZ_tUSvyiJ_3KFej
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXxORURDuB6FKF
 R+/OxVAd8Z47+KNvEDZBJKl0ZioRs81pee2AuhXa1G+ageEIvWtPLVUUISuDuHlvjIeAocmzHfn
 wF82RM8+6sxycaT1EfoRXraPqY6Y68bHOUuknfd+AumfoLRPFq77WUkwamati6eFExX0LVXnomj
 Cr83tmL9N79VGePruJeiuQ+7m9Hw9tonzKly+Tlel01qrVbEJsXGpHxYCjLEgQo8IfEtORCplel
 FCcBzEGKFCDJKHPPPEB3xgmpea3P/VVEHQHVcVPPClbpU97PKo9cmffDQr46nm6CSxVdaPGJ8sl
 AFVtwG1/0U/mbnh9paEC6FirkKs5FYBO6RRUdeN77dLMZzAS5AcWIJLG7ClayRwGrCFYKJm9HTD
 anpO3mSR517b/Z0cJmqUnHzrdznMgYg9BhF4LrEcyf069Ujv+q3fr4XOZimd7kAPd7/QjSjsPut
 czARXcflr8geQhQFyxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX6r5HnQSPv+tR
 hD0bgRrC3INpESKZQvoL4+0j2XGQLL2ZMaj67RJ1XhIWO0YgYss65oeDIGZPHI9YrhpobB0LU6V
 5X0Nyfx4ryU1aeNGYyQcT73ntuk5toI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b251047 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8650.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8650.c b/drivers/clk/qcom/camcc-sm8650.c
index 3aad816ed23390a64aa84057eb96fd1802e63e66..978074af74d9e33dcc27335a24ff5cb5a61649cc 100644
--- a/drivers/clk/qcom/camcc-sm8650.c
+++ b/drivers/clk/qcom/camcc-sm8650.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -3214,6 +3218,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_bps_gdsc = {

-- 
2.56.1

