Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117131;
	b=ast/YDQg6EetLb2qg7KhE+JPHpjlpm+08z33mHkF+jhTMK4avqPa5KQJhYaMcDRsr0M3
	 P+Hhi6dDDzE4l8R7navJ//TDi3Wn09GAnmwxXMd7z36wOfjs1qyhzt8E0/Gy3T0l5HdlA
	 FxWAUgDb0s5m+bzwLQwb8ZVNkhKHxqr0uxQxZ2iRiPHY2QBv8hrjeRDaj0rRdOWwH5giU
	 lT+BSF6zchuYjhpsVcJngZ70GwkknZgnoW7rebTyeurdEbe1hIv4bsBlGBAAUqSy+1X+o
	 8DYeswJlvHBVDcUVT4ln7Nkd9K2vHLsca0VBgKK1QMSBhJwHKJTr63RBfLUdeJfWZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
	b=yvIGg2xx8auLr+B9bxW4nntT03Jku6UvAWEWfXae3EWsZpf7G5/rcxGR3834RAEwALTP
	 W38x9oiPyzAdR7NiTeIXBstTNkGownWF99LxgjdnGPAIbpPo8RqLZvU5GTkv1RZ05mHCM
	 HUX2CT99oBpURZpZdnN4Kep+pjfimRSiKdKubK4WTNS6rmKUGDkwi4Sqppa2hR0KQYwpz
	 oivaZr623Vk0jGJNyVv9PiPYbqiLD2+fNdrM1xAqsHDXdPQYobe7wd3HbkUeUweS5OjnM
	 feK82zsdhXBijkupuFRS/Lrqg6Gs0MDl6BOTv3kzYtEJK8/lahUfyECXB7l31yOyDUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOIzCr0I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MuQYhEQ2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E990606A32D
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E990606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOIzCr0I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MuQYhEQ2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nUQT1232527
	for <linux-clk@vger.kernel.org>; Tue, 1 Dec 2026 09:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nR8aDWFMExa6SHO3ltIKF4
	CiF+4Fehy6FjsR2b5UlJg=; b=jOIzCr0IreGqbVpLU7ZoeJzGU3kxATsNs6aMEi
	Ogmnzp9JTk84Yf9wb4Y8Hsljh3fIk6p13/F46TyCCqg4xk5nrxJ4NiE9eaI2Zlw1
	BZOe/QbcgEtIxhnM+shZsZjcmqsgo3d2MMjjv9ow16PJn7+EVtpik8RtiAS/PK2I
	b8JQAqIV9kCldP5ew8a/obRjedW2lfUZ85Iu4Arh37qIbX/7nGbdZobTPHQHIGo5
	oMyYohZ3S0+wNbLdBNw8sSQBJ5naa7cpw/sa06YY0ccAwTGyiP0lTiFggqrUw1Tz
	V3CQh7Y9zF34xWMWsgp/APpC8Kn8n7rlGpVwPf33nYn/6bRQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgnfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 09:25:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c5caceee8so188567141cf.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 01:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117124; x=1796721924; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
        b=MuQYhEQ2ExB6zUaFpaxa4vKI0eRdRp3n43WNdC5oBpvhwwMYwybCGmSKugEIvOtcz/
         63GWy2TFDsEhPIsNSZsVha2QTfSgbW87xAqMjbp27zQ6+9x/EG2cwVHLauEcaMG9L9xA
         3v827Tk3RRr+xyC+ZYYag95knh6p/jcxYy6ZsB4VdvraxYkZhg8GVuRWAWJcwtiUIy6M
         6BuiZ065vzxTT4tatifkvgSAEr1R9Kakwu2YNSgPzqd4MlJqQDks4QTRCoS8CBFx0usI
         siwBS+xbJWaZLpet3Lsbn3BLRuauDR+t4VCQI/dIKblM7pcgv2dMoTEb5PIgeEHYOFN8
         ACaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117124; x=1796721924;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nR8aDWFMExa6SHO3ltIKF4CiF+4Fehy6FjsR2b5UlJg=;
        b=qPvm1tX1eqI5wLoT6KVGb2AwemdbrSjrbEQfJ5VQrIhHFV2QZIw8yduz5IxiOkNKX4
         PzqUmS4/v3jV2zxO106UXBbkuBQHg4VBgy1Yc9Tjamw/XdHsQ/EBOR7MYhprCWz0MjQp
         PA6Is+3l9PBkJvTMIBHwQEqD2SbGY7XfzpjP7c6HFgwN7wmwxPLjWOAH8g165sDw2S0M
         3D/vTwDNlHbvV0mCoNuT+Jilyn/v7ikX8Az1jIgu12ilbc6IzJetE4OjevioQLUcUTAq
         wqKXC1BRDaDHKchBriaVnDi6KfohscUjm2Pfsh4KzbJFX0Ne8sHM5ubOeCsLnrWF2j5Y
         rhwQ==
X-Forwarded-Encrypted: i=1; AL+hErFyu6mXHdU66yFck4/ulKRC7k4hCfbLtrPpTzhYWYWXLQ0lPt+HMGYd3PyPjMHl7WqgZ2toP3FCWoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9me3oDhO1xm0Mc/FuJFl2vHew6Lkg2gB+LEIDXpF7Gc0ZSz7Z9
	OBTT+YToaMs16GdKhowG8ZwMWxvMrTx2tSFrZdRMiNkTN+UJ1BmtH/XNGDlZvUkJxmtMB0T8jiE
	6//E+LxJLPF8dc4asr0A2FKjw35X1fVZBVcUiEEIYv9Sp7cCYKQ9c/MBmwn6w9jU=
X-Gm-Gg: AZFdTZeSuLXdngNoZRnoeZU0UqePftIi4JP4Vcix3Tq8UslAJBtAjE/IvKGbfJBp8Uy
	icOZk1tETQefnKV03ZkDZYPHDHbas07IzXDHfXb9/RqrP5lb2PR9mlJkoTVkgWQ/qaN3GQOfCJg
	fQL/K1m//sjwYkAZ1wW0L7tD64b/6fKsDfh//A0id4S+qlzNTX13WjYA42pKgBky4BeQdbXKy9q
	0QvbxFz5FT7ud2cf74kldFt21V+xMQfodg5MEIkAkpEh561eWCGuVq603paP0FsjqC1tIXMSdZr
	d3R6hjOpvHgHyv/Z0GmVYwEdn4Q8IgIrglPE2gnvcR/FnG6aDv2qwPmBzNgmKNuhJcNr4UFqhbi
	x3kha3V+uPU8J77RNNxI4/BASvbO3AMFfFAS0xOy+3YNyILb3I4MojZVqeiXs0iap8Nwcmd44gY
	TQfDqXI82lK8y8YpkZW2fwmcuf4XFOeSUhAsM5ey04jA==
X-Received: by 2002:ac8:5752:0:b0:530:42d4:4c9a with SMTP id d75a77b69052e-55d76a72580mr700773061cf.44.1796117123571;
        Tue, 01 Dec 2026 01:25:23 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:530:42d4:4c9a with SMTP id d75a77b69052e-55d76a72580mr700772731cf.44.1796117123066;
        Tue, 01 Dec 2026 01:25:23 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm304373521cf.26.2026.12.01.01.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:25:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:24:52 +0800
Subject: [PATCH] clk: qcom: camcc-x1e80100: Use clk_rcg2_shared_ops for PLL
 sourced RCGs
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
Message-Id: <20261201-hamoa-clk-fix-v1-1-5d38c3cdfa16@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGOSDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3YzE3PxE3eScbN20zApdU1OjJEvTZOMUk1RLJaCegqJUoDDYvOj
 Y2loAkEhOVF8AAAA=
X-Change-ID: 20261201-hamoa-clk-fix-552b95c3d4e9
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117118; l=5784;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=foVpu8D/r8DIkP0V9qbj+mtFBqZIMTxDnGxLt/y3BqQ=;
 b=dywu169HbqxC42Y8+/KBLpnWPZglpco98tjwNy4/fJODbkiwtNc3jgvORY0mcsBCGHqOzY+Vx
 svvR4Hllz9JAlxZ7gLrASF9Zy5R6ftASnvYzidkxKGZaDSQ1JEZblnr
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: WwPfRAsrshl4LHDkIO0p7Td_o6aQZlu3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX34mij/ch6ZY6
 zrUkkuRUfSXD2QemsCZxTiV5erzLeJHWUE1nJHX788GZnn8sJHHJCtdkxK134Zfz0+oYy1XB6nC
 NwKWOLoUPrpxnFlvLkGUrmSZy+K2moFl9v5BS4XOo8mJ1Qods7ihc6JOwapi2miQ6FRDuaBkbSr
 ZNnxJdwztbXVSkDxtWUXv/Ooh907nZ/2Yi23IkGGeI3a2o0LQ6UXy1jowj6QTqaNtwwRnniQR8l
 g695eXSaVpqg1ZMDfqG4bhwC0vfmpl0GIKlHCF3gL6j8FiU4y9+W1vs+5x2G4TzonmWEQ77cW8/
 IW4cZOaNNXQePavOWztAKNoxZXuMYiZthOsrFGkjIaj6ZXiiIh4z3IC61hCOUNkFKiy6qaN3u6L
 CufcWarBEwMSo1Qbsk0GEnX2WCsR6irCLZhAR7B//hUESJEeDILfTeKgUPUevQqIoBHm7fh++mX
 41pQnM5iK2/8q1pj9Bw==
X-Proofpoint-ORIG-GUID: WwPfRAsrshl4LHDkIO0p7Td_o6aQZlu3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX8rz+Gv487B2u
 +dA4C058fCR+JHVuoxMagBoud0lE0H/LFYdZ3PvS8acB36yCkC1YgD63cjmVRvrKKGhcfv8Ym39
 FgxQKl+00HHNJfEvDcqXess0Pr+u2m8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9284 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-to9cEFa4cuY3jGNckIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037

The camera RCGs fed by the camera PLLs use clk_rcg2_ops, so they stay
parented to their PLL after being disabled. Once that PLL is off and the
clock controller has runtime suspended, they are not restored on the
next use.

Use clk_rcg2_shared_ops for them, so they are parked on XO while
disabled, matching the other PLL sourced RCGs in this driver and the
same clocks in the X1P42100 camcc driver.

Fixes: 76126a5129b5 ("clk: qcom: Add camcc clock driver for x1e80100")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-x1e80100.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/camcc-x1e80100.c b/drivers/clk/qcom/camcc-x1e80100.c
index 2bfd42904a293255bcc31a239b0078751c444014..b8d66db0bd65f1b5afa26055f093f54d9e566e1f 100644
--- a/drivers/clk/qcom/camcc-x1e80100.c
+++ b/drivers/clk/qcom/camcc-x1e80100.c
@@ -578,7 +578,7 @@ static struct clk_rcg2 cam_cc_cci_0_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -593,7 +593,7 @@ static struct clk_rcg2 cam_cc_cci_1_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -616,7 +616,7 @@ static struct clk_rcg2 cam_cc_cphy_rx_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -638,7 +638,7 @@ static struct clk_rcg2 cam_cc_csi0phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -653,7 +653,7 @@ static struct clk_rcg2 cam_cc_csi1phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -668,7 +668,7 @@ static struct clk_rcg2 cam_cc_csi2phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -683,7 +683,7 @@ static struct clk_rcg2 cam_cc_csi3phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -698,7 +698,7 @@ static struct clk_rcg2 cam_cc_csi4phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -713,7 +713,7 @@ static struct clk_rcg2 cam_cc_csi5phytimer_clk_src = {
 		.parent_data = cam_cc_parent_data_0,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_0),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -942,7 +942,7 @@ static struct clk_rcg2 cam_cc_mclk0_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -957,7 +957,7 @@ static struct clk_rcg2 cam_cc_mclk1_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -972,7 +972,7 @@ static struct clk_rcg2 cam_cc_mclk2_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -987,7 +987,7 @@ static struct clk_rcg2 cam_cc_mclk3_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1002,7 +1002,7 @@ static struct clk_rcg2 cam_cc_mclk4_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1017,7 +1017,7 @@ static struct clk_rcg2 cam_cc_mclk5_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1032,7 +1032,7 @@ static struct clk_rcg2 cam_cc_mclk6_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 
@@ -1047,7 +1047,7 @@ static struct clk_rcg2 cam_cc_mclk7_clk_src = {
 		.parent_data = cam_cc_parent_data_1,
 		.num_parents = ARRAY_SIZE(cam_cc_parent_data_1),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-hamoa-clk-fix-552b95c3d4e9

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

