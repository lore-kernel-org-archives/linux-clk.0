Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591102;
	b=RhYEBHvYnQe9qWzC0w8qRyoxbvVSYDyQXHtFjLHNVVt0zFSWyVe3kXpYiXGJPXIACLt9
	 uu40CsYFtv4txZczyoQw02h6OUN6TgyvwC408T5ov5x9K7ucYwtTn4mSKNYuhYn7VVvaq
	 ezE31qv+QedLd9vVVzRlFzZQyYsrsAlTJQAGW/rrw+3/wQRI/mbOtkoOIBP/7MpRtRs49
	 Vak50x53jW7pJ8nICDOi0mRoSuXPqqvvyKZbbb+v1XoCKlri6bph1tM8Yy9Sn36+Z7agz
	 K15NHU1ZKp99M4JXcbYcWbYexwv5yTrL3Y3DeYJwgkbsBC7KHGw6EyHYMBcdez9MdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
	b=beyB/hXGfL0orSaLLEU31zFZjBkSL2DMQDJjW8dx+HYcdF781RZ6DVWlsTSJnlZiOWy1
	 /vpk9orBB09TDlvgs9G9m1Wb61Jv9qe7izFJ8e6X4dzbaQ520g5s7hq89F0nnJnVU0GnX
	 CQtci5iX9Y0NwQDcjs2DgXAAiXZBR3hVto7K8K1oKv5AmlEOltI3qRGB4BACL9lxK3OMn
	 KIB/l3b8GXPEojXAbVuphEULdvpwp7+jsvdGe7jGAmPc6Lg50IdB6cR1/ZDPZx6UwCpVu
	 bcF/UtcMRktYeDR1oxKxM1njWRXubk84AYGUtxcbgmIjRk7c6MV1+ai8s9AMPh9LRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA2A606A332
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA2A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5ab3189077
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=; b=YONTgwLqHYTIoVw2
	Jh3Oqg5G2MtxtIoHVf6bA30bIPZgeXlBFpSzDRKqusma0EgORyvDncOy2+N60Wlh
	iZHonjezxCY7D7kkg16SREHvpr6lSA8Y4Si5sOyIcd91WJ6vjgzQ2q34j1I4q3kB
	zZlxluE0W2cUES+RIYnRjuSnG52iFSvpYRq0XOleZSbD2kfjYUurOxq0G3hMK3sr
	E6gjXZ4CmaGDZi5POY4kl8agRj6tpjNNndnvAyE0AegZbwvdAfu1vLyeXeYbyEOi
	NfZJYH1002n6Zo5kEbwz+M/Q6mFk6kPZxtoGQc2Fkr0NnpjdW/iayo9M8SoxEer+
	JTzeQw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313uj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2501878a91.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591100; x=1798195900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=GW71lrWAa8g9zBxy2YiKGIqYsS0DroFbQ64B/Rx5Hlf6JkfpDaYC+8shDBo4/Ti5yy
         OyYhUKlUd4KFchkiV0jhGHEgXmzsLRQ9MibyC1AZOH1XX9Gm/FOgJwLQd+VEYN48XxvR
         UgDJV1kMW04B1yjYizc87nG5NaIKdX9kbhtk9KucOIj6vyMg2kZ+1VsRuuHqxCmNNU1I
         l/o00Bn6jyN9RgPUISujtUl0vqoqeaCnM3nbPW22P8bKXBdsl+X04ZKlgqHjlIFEptwG
         w9S/n7tjx3q8t7d8uUu/JLVPacLMFy5KFVnc1WbCKE5mJwPYFC5lvBhbTDBRtfwXA5BR
         KJ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591100; x=1798195900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=mEhfDq7DVEQafN6x9V546UGHABFx1fJMt7VW2gqpCtPrksExJHM427IuTP9QH4JhG7
         AQUuMfXLnYXF+CnzV8fWSo4/tr0RUZEFGhl8ydRroB9C4NOIldTmkydnC1KAJT3KQ2co
         Vio2rHQSNvIqYIItLOuyJCPExLG8UZ/knwNvq789b/OmSrFlp4Yz3xZ3n781bZD/0KgM
         iHaSad0GyVzNLW3BCyyWyPeGdeTEdituPvDCbO6p8Lf2hkSO2v2jng5iuygHLy9uwD84
         Cd7Dg6eIdObgalarEhqVPsoflOuQk3tmgXEspsVGmezkCvLTSAMd9vawdWdZ3nLltK3A
         ygNg==
X-Forwarded-Encrypted: i=1; AL+hErF8Y8BRf39ochHtYcC6ofCvtQ3Dsst82eFnXCNb23P8T/dfeRKyPEtlXXH3lguWJTJ5ozBEGZmxuIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFagmGRLvUU5Vc9n8Q7DanOFVQd+6ixwa6FkdFgTGGEC7PS1sQp
	KBNBUTi15gB5NI3RrJrOqH0H8eeMufGeXdi9oEiYLBRvFmUOsaNQGcjEK9WYSgEl3olKfLUCISH
	PvsOgrUUk4qX04xbAl/5eBAoRIym85XaCgxt65WeGoC6iS7n8HNWG/wC24Mc/YmE=
X-Gm-Gg: AZFdTZeCTI+Kg2fQrgc6TU2HTQb5dvwbvAEn5G7Z58Kh/lugt6TEZXmj2ABh91zZMkW
	QD9PUYycSl/ctF5G/9CD/Y34EEmnBYAKKPuekXFgE5c6MscZs4p8qKH+ohViOCpwqnSHvyAHQp5
	ceO4U3ZuMrYk+BdJFaWiXH9Uy+JD1PwRzsCxayw/A56Q1YA1eadtTZQQ+a4c3NQQ34xWfpPLQ17
	z4fMph4Fc5g+9MXai5OjFZtbonwm6XlOxo7+ASrumLicebRUZj/fpyDOzQLV38viQ9fHZbvokn1
	QoyyTJeMwGaP2cZjLLhxpaStwtMcD248YdO/Cwwu//IMnCTBlp8/Y/mcbNFHlNusKJgXHdorHZ6
	XFoOu0zeS2dlSjb2vOzo1LLdrv8puBXR8zzuvX1MwmavMBmf52hbwL/WnpTW9tuiTQQWWeC46aX
	sPGcO/IZRgFJevcxo=
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549376a91.16.1797591100164;
        Fri, 18 Dec 2026 02:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549347a91.16.1797591099685;
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:13 +0530
Subject: [PATCH 1/8] clk: qcom: camcc-kaanapali: Add MMNoC voting for
 camera titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-1-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXzIgussUW2Mgr
 ye4mxdzO+rDdRsZ/NLwfDO+IJns8i3ZMpz7cvoLe8+CLGGriYgNsFrl/Co0bp57EoIEfu24PvT9
 hefDonh62s8BKM2jqvF7IQ/K0U/l98Q=
X-Proofpoint-GUID: RxQCVhREr3vreOrU9nZLLhFCKS02WM_9
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25103d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXytBseRRuIwv4
 rcbfiMdIGUsH27Jy1zI6yLCHGUuqQkwshd7Ne3epCujcLqnOxL8u3AP4QlrnhFxCDg7LP+JdHKr
 thTM79sliS41bFM00f/oap/CVtInpKn75E3aI87So1wcqRHtpJmdPSe6vyFcAkHr9ZXmDwvTwI7
 695JcAqsfKj+SgwK1PI47AdRNn9hyB7R5LSrLlzHnQfx1JrFuWbqpaXEL7FCOwPn50HGEgd+HFT
 abkRcTIZ7XPOyb75EeI/sZIE2iJsNMnn+4FBg00Yd/H82lHExOJOqzl6mt/0lx15EsKNaJvsuvY
 gHBPqawls5v7JLv5uktX1IOCIpch8pwFMOCMDa6uzy0RRBYVix/adsqxBkQERXJ/vqjFKxn6dFz
 a2V3/oRV8SeFRlYt19NTHN9I/GdmoRPwHgkwRmKHAKYggFUWktEijlJuPLlVKUhGtkRbbHidVRm
 OY4DSS2Qz4gJiZR6qsg==
X-Proofpoint-ORIG-GUID: RxQCVhREr3vreOrU9nZLLhFCKS02WM_9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-kaanapali.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-kaanapali.c b/drivers/clk/qcom/camcc-kaanapali.c
index 50bd19fdaba00e91475934931737709706d64ddb..91e7c8c1f680a13b0ba737a352c2c072660d2714 100644
--- a/drivers/clk/qcom/camcc-kaanapali.c
+++ b/drivers/clk/qcom/camcc-kaanapali.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2385,6 +2389,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.56.1

