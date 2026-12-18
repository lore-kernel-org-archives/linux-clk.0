Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591117;
	b=2z0YIN2jvaaHEe2+mAust4plUxAM07NjXRkJJgQXbTVEmEGzJDV8QMx3NeIXvPJTS+2k
	 j/ZRay1N9ouPbrezj9nB4VsYjP1DN/OWHDFFLQM1qQv4A7aIQYyDmYYjukQKn0BkhsJzH
	 BKwPtOd6dQ6icTLwhJ00+e9to18YnkjwWACTABZpk8zlI3ThwctivrSSjmchLqCCZhguL
	 B08kYq8qgmyxXPWAGpxyFwmy6gvJl0w8MVPKiWWpw7livWg6GTC64eeqEO/NXtSl7adJi
	 ong/dDsIXFDPSZWvFYjvCC4pwcaYFzxfaqgAGKuz91mM6YAClURyyQO+YS1LRJYsZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591117;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
	b=45gX0TMEDwHJPqRAQ6C2YqWV6tKtiMVzXMtqA/UDtSI3Moh29H3K+yJtuakZseSi+eyh
	 0omJhkMV0VlDW9nLpOvE/ZBjkQDc0rf1QKhGM8trGWJQHT//WBzcqh+Y1qSuSlifecV8Y
	 KQr3FxshFx4knVTxWDKKk73oH/icNZfFfkfw99odVxFi+xTifjWGjfhfSS4MQ3gvo/nrt
	 XG+OXXpisYqbL4p6LXhb0KaCxF618yJcmdGIK18Z5DV4JueY/vT3Pwhwf05s2YxBA6/10
	 NNreF6dSkTYs+D+KWjrZFZ0rbTKaPRZSrYrNREvYANc3ER9JeF5SXIFCuKjFJqiWrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5548606A337
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5548606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Em2w8PJY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkIUO1KA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QeqL3767978
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=; b=Em2w8PJYQUv3Hd2V
	uyoE9cP3Gjz1VQIzxYopH4QPPgSSX3EwdsInZP7XoxHXSy26i/0qgCxv9QUEtHsc
	8mVT1DCkjjEVIqxm81Zpt1vNKZ99SqdhY6vtXBVUoHPK6tI5TVTZHsdKaP27vkSO
	jtp0iXSE69PMRu4eyOHS0ctr59aAyDULQ+AAI14+LPHmkFlpg6Wlz32Cvvxu3RyP
	Jvuvy2m7pH10BHI3HZNznj3LojjegQb0jxiRUKvPW6HQdBGO6nJlIdfnNHH0+6mm
	s8yLGv1EKDzPQIC86iODzQ3qg//fYTsCFWAMv77ZueZx6ToAeC7HMtuBNDPuXwFs
	JncgUA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vc9p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:51:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2468509b3a.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591115; x=1798195915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=FkIUO1KAxv8uwNM6o4Fe3avsi/SCBRcpig9q9V3ZYnSCLWy4ulcmN4WQyiV5TdeTRE
         qJowNvIwjb8zk34G9JDLc+27ASr0OpbQW4vvZ1gzOzSl50bborxG/y9aSfboacmlQ8Dt
         gPLCZ5eMTaCkxPzXGVyDf/uOFF7wFTeYJJTIgE+kVEI2QPit1DDB4sihduKAUEDdUNBN
         NDYIDu9abk09EmS7XQb2R6ITYum6YUvZQbGnE2cL+YejRC59VTg+sAFpu8Z6yf5KobnS
         PjWPhSbsDzdfQA/JCFop/UNeIoFraYtG803fLemLk4ybKfAh5MJjZze9VTGGC03MCj1Q
         B1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591115; x=1798195915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLnpVUCO1V2s+l7LCOQlv5fXcA2ytXJEvoEyw8A8VQk=;
        b=U3TvGeIiTrO0Q0pVv6kiB/EiGBPyoad0aJE4z6VzEtcw7656SjurVystyFkXupOCXf
         ckIbaFv29HoqE8Pq7KgOuvvM26S78xTGdeWbpeaO9I+5Fgq8w1blPr2lWXGVZPRguLnZ
         SlmfQlTgZsjdMWRjEWfj51Owod7+VLwo+g5TvaofLVEbBMsWw0tayzsDfBmit30MieFa
         yHk2BNIns/PgyOFkNrRwSrtDMKM6203a5w37j5NrHP0SEBcsxMn8HyZmtIJ4DvfFw3Hb
         X3bXJ/1DAPFi9Vy85530QmLbC3TNiQaYfMoZW1IlZbINulBmtvAXIHe21Ye0UAKox8xN
         g1JQ==
X-Forwarded-Encrypted: i=1; AL+hErGMiYvVWuRnkz9cLKg/xHBvD5nckLNhJxOYiPqFMQoJpq3YEYIrFu5j3gXdyf+hO1XixQkZbtRspSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ88WyaXg5auqh0tD6PuEYBygMLVVU86/bXqpWn+LRnwEf2yFn
	MpgDpUJLTJXs8ZXlUyj9BLVtV4sbzIQB+RKCjLcMYE4pO/a7a2cuixh53r6FknenHJLvtJ87ffX
	jtxg1S5pguaQOH1581ygzxRXRM6NrpeKywbNN+FDP4vdr8Tae1jK02XKsNJI/xOI=
X-Gm-Gg: AZFdTZcHoKVuLtB1k6S804ZYIHP+tTsiv9ebW7xXFcPE48EPobLPl2eb2MZTuP+JpT+
	fV+CsT/FPEsl3q1+LeSyyytaHnnzorfJCHl1pNselDaRfMQ3c2UR1SWuGp8+4RJCfplqAhc3sRV
	kS2YaNB5wFfnkn9IqnmxSPb0T24quqFp8n63ZvtGp6p6F/4I7muu0Sbc3zuAGBaD5QLm7HyTzK9
	lw/KIaOfqZDo7arAOEy5zjp+YNN0tJpzbtRpkkhootGb7tgI5v353ZekurztGqEMNt463ncKuYw
	An5VD+49Nbwrc6cxLv5S2kyOaPNYIYRcP5fO4MJyc+mhsRd7sEOtkqeo2yl7wLebtIvIozoswO3
	mX+1JpfErEhhgnc36K827qGjlDRjM9bVA+5/eA5ogzARUNDdatO7WLFege6Qf75M31neNcmDajS
	NlPzV8dj2JTmfueMs=
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046947b3a.17.1797591115535;
        Fri, 18 Dec 2026 02:51:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1a03:b0:8f2:2768:25e2 with SMTP id d2e1a72fcca58-8f2276826c7mr2046921b3a.17.1797591114848;
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:54 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:16 +0530
Subject: [PATCH 4/8] clk: qcom: camcc-nord: Add MMNoC voting for camera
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-4-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: t50RG9j7Eu0dBb8hciF4xyWH9wg286rP
X-Proofpoint-GUID: t50RG9j7Eu0dBb8hciF4xyWH9wg286rP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX7h7eialiSBhK
 Vk/S9m1X0H0UqP5qKclWPlSsck2RXZn9o9Xd+8UelV/Ihofbi9IUVoUMrp21x9JRkPguJzi/68W
 5oKb4nvjNy3ztzxgncyTI6m4vuwr2MeE/zRi6mNxCDjG2xvNtVG7DeO8bKcCAGUDX9OiF9l0XpM
 ceFb0AM4il2uyTeNXw5dNwacr4FBi4CDBXrPmczyPmmN+PxWaJAtG1uQpiVcihxtPuOv2ZiX44L
 b8IWbhnG+80m4bu05hMGl0SmMbxwd8s3UZk9DhefJxaC6lKvpL/qSozINeinWPtEPEF9NcEWJNP
 gGZ7kBrt3JPXK3c0G3cZ+2WXGUQJpma1DUsQFOWQFofUHPoOQfjJ35DzfbEwtQzf9RgMaLv2OZz
 6XU1xZ/MBqb47QQbXVpmJyR73pBdTPVK8pIXxKY9ewfmdbDMQpSMCz+pvKm3ndV24irsqp4PpmT
 gu6NeIRq6U3cwCv+GwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX77f4Fz7On3QL
 oYqPYvmVFvZqcd4ydGz4SmUeNnz4C3Dog8mpULFHdvh6zTWmoVNAQDAzyWLIDLxb784eMV+2aee
 UO60nKIxeUK1jm8XPG3jLw0vQ1XCGuw=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25104c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-nord.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-nord.c b/drivers/clk/qcom/camcc-nord.c
index 1c1314340b92f03af442b82a6402e442f1550a2c..abca8199d6c326c76cc2386c674e67caf7a3eab1 100644
--- a/drivers/clk/qcom/camcc-nord.c
+++ b/drivers/clk/qcom/camcc-nord.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2641,6 +2645,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ife_0_gdsc = {

-- 
2.56.1

