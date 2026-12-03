Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334722;
	b=bl0+HBOcurA9NTNqonK5nvUQBhtLTRX0VfeGb/1cQQ5YY/lXlUZIaqZrOvZJGPSTu9yi
	 EDMxM4nLK2AZIHbUADEO2olivWK4/+S7YGMkDyRm+C+oaikQTWikYnY1faSJU46H+4MO1
	 ZSUJxxSYf1IWTqkz+7ulp+O6sjb5btVITTfIVYxveTz+sSSKgOuxCkMpu+vghOGpvwSbf
	 4Tf0h1urN/2phhF6O5KneEf8XDh12ghTSKeh5ZxB17oO+iSPU5yGhVOrZ8BEYBouTg5lH
	 FPLn3tTmWveXsvwdxp2gx2th2sobpbPvazWO8BSHBbsQTEsC2qkTRbeapmefbHCS7TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
	b=OdgwQwLJ/xbqrfsH5h9K9VU6JPFl2qaNCnTbqdHgpF67hJt/j4/l98W/nLirTyei81Kr
	 C0P4BJxZR5QQTMbPVB3sKH6zOrlOBc8OapENrqrqS9VB9zbzDzZAc92+PtYv0uDBGbcGW
	 Nt/IS0j34shpZXGJck9eT1PPEdwdVs6hl0LyT1ydMr3aE9gqAlStc6bElyrtnswRLz6Mt
	 qNw8GV3v0reA0K22kW9YEkEEqIXyHkYFJML9DpKe0N78l3DIb75+yalGmZjTmujWQC5/p
	 NEoHu/zAdeJvV9Uze84fU0YbF6HolJpReA+jMzwfoCEIowmHoQirDUFGiLFq9+/dvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VavAFFWg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjOziGZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A51606A337
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 21:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A51606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VavAFFWg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjOziGZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6SbG1682985
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 21:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+vPezinVfRxk7cJfQ5Sron
	20wtqJhUIYHeEyMx0TLzs=; b=VavAFFWgnMBCxJybXuts6WhNd4YvnJdOkw/JvE
	VKhTWRegl3v5t4QBGfPkX5UqAKWGQVSqq3/uD2HQXkgCVgEtgg0Nszkt9rwbHwA0
	EdbE6HCziKtW/K/UNJEFe7pATtEVX5CfsyNTyL9h7tgNMbYyPpFFjmTxFejYbvWT
	cotC48deQLyLLxN7gpWYBVdDs95WkutxTWeMAhC6yvwNWEG8KWajNClanjnlGrJK
	L2GIli97FzSawv4umavKVog+YhIkhAMusEnW+liLoKT9ILDPsnT91p8+rXWNsVgV
	06rZTrocQ5dhPtkoLNhIFse31EntwrBJMKO3Kul1BM8Y4GvA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21r4gv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 21:52:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f052777c7cso4645215ad.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796334720; x=1796939520; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
        b=LwjOziGZqPNTMg5HB0ngQVv7Hc9zo6wMJVNmdnYFP7eykhjO6t92N0uy5XFeLkxUI6
         38P4ejgTuDAGzyxkvsdx2aetVbfqiz4rGSJ+2FAawb3dQvj5nskKMaSLgpzHyrCsLzqb
         aqjFZJv/dkg1sZ0qTEOLT+GuDFLhb7a11eSWJkjQHfPzmwG1xRzvo57pAcYbu7SoizpE
         k7nBR/cNx9PnBt77zQa++HCYWXm94VwRFY9JiP/nYr+9TkNC2X79DyrYL0B6mbwWF2er
         7zl+P+vkhLf+urD2q/DJ5G/RVHUFxc8Z3V+XNNVFkkf8n+TAFTvZabP7gH8HXkIPbGnI
         anrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334720; x=1796939520;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+vPezinVfRxk7cJfQ5Sron20wtqJhUIYHeEyMx0TLzs=;
        b=PgArLb5tRZBzPr1Y4nkQ2hDMcxeJBCM+C066Z+eKDa6/jjOh67ARU99eT2UtZuANqi
         A2dWm1sKRNmG9pqE24UUe/hgiAyH+8cXVibfBzFfzkhwygODW4I4aROwcgEQ3mY88qZd
         sRr2TVn6S/sFFpJE6uAGMJlv2etEwOQFcZdnF1z+toZZeD4PE2lFKnQBLlsAVU9RoJ/4
         6XIdiR2eRjcPHt/C+bUOaiPhqJgc1CCGDATarjBfPCPcegxFvI4HlpwkAqOLQ0tYV5WX
         LJwoWVkxUwxg0xvUvBifMvE741b/YSI4ukf6FZ7iElprERAmuqzbPwIwaVjz/kxMzByV
         aorA==
X-Forwarded-Encrypted: i=1; AL+hErHpPsuL7z1979dOaX1JSyaoQe+V73ylMZ0/9dBpbxN6U1c2gvzLNXXFiH6z5yt/0QRilpyB9h6gbDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n78eUia/fzRU5EYImlNfdGWhO+OOEyY/B0d0TA0JvUUcrm88+
	RsH8z/eJXXiMunX+zUMJtfJaGgg1Hcu7cHYD39BfQlPD6Wv2K53HT18XMF9NM/gWuDhzFutUhCl
	aPL4rnpe4dOr+Nep5lcTGn5UbRsoNEsKTJxUfA2E9ft7XtaGgLjcakTwZsMShVDM=
X-Gm-Gg: AZFdTZdfy7ixSB9JwFTNALtw4u6iLPUbanjTdSu/nli+fB8R2bTTS2yacL4g4LWZY6F
	c/FLt9+zFqos5/CNLZ406HvKp8JxshFgr3LUr/67h4wM1dXRZ24Kv6ZYSgSsE4LgNghJBAVWkdu
	hy1CXRs7PbOLhP6SVR/fnLBBb/GHFiwBJObbj42Xf+6I6d+QXgj2vgDLAiJh5qDRYMvSKRHaBxB
	lZ0PHz97xeg0acgIyYQfADovPWNEtR5Pq/HgXPCIpbjnGpM3ZMOmJEEEX0k+0oAppr3yFMQ82wt
	CBOsjlSVB46IjaxNGZpNWZik9eNfZxRSCsuTALSu6dUM/WazpyiosrY0VC0j1niM+XMHykBh027
	acYXMbedV6/DfJri0CVdXnvPyHaPX0KTjQurwx+7QYrxCHWoP2/+2RCAZ4QjzKorduknIZ42EpD
	PIZRcAJDsL6l5XRse0TefzLm5WPG58B9H0FNGExWkOKP0=
X-Received: by 2002:a17:903:4b2b:b0:2f0:e66c:4c42 with SMTP id d9443c01a7336-2f0e66c521bmr322122345ad.42.1796334720412;
        Thu, 03 Dec 2026 13:52:00 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2f0:e66c:4c42 with SMTP id d9443c01a7336-2f0e66c521bmr322122145ad.42.1796334719920;
        Thu, 03 Dec 2026 13:51:59 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm861755ad.31.2026.12.03.13.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:51:59 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 03:21:54 +0530
Subject: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
 for USB GDSCs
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
Message-Id: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHnkEWsC/0WNQQqDMBBFryKz7kAMEqtXKS7MZLTpItqMKQXx7
 k1jocsH/7+3g3D0LNBXO0R+efFLyFBfKqD7GGZG7zKDVtrUWjUYlugwicXZCQk6vk5jQ5ZUqyC
 f1siTfxfhbThZkn0wbV/LbxH5mXJpO2f/UF+VTK1NKazkuWRQkqwcHLZj15GxRjfKwHAcH/qbc
 ZC/AAAA
X-Change-ID: 20261204-nord-usb-gdscs-de8fa4cbc070
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796334716; l=2291;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=xSajCKciDIPNNpm9I9kCu2MBtL0INjCVPdWP67XHwCQ=;
 b=gb0cc+SXgWfAVQJrkK8m1WHuD5uspGZzzNze1oeTpXOOHJQBd1yGfayyejdiXxhdkrElkdLMW
 4E78VbmSeJrAJC1DIY1i28bo1ONCtEJB6S3Jxy6aq929DAY/3Likw2v
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6TaMZmbwBXus
 wngH3Zaf7KppK1h4IUXFG0awxCneuIF2/7xxTOZvizs3mhnpDxKuKA0OgniNAQBHCNyK3ekxguH
 vlVIUErYWfmdwGtcEtixdO7JGXW+gyOQ6f+CcFL0ZWaYIOh3C+oOyRLFhgWnt1xYjghiH8489CC
 xI+BP/HzZAQHIW3TAOtjGVy3Yzgk6anG3dFRVCQpkDk5pSuBvixhTSV5YYnuQ6JPdz3mnpOp0It
 zywkgNLRTxtUAz5x27LxfRHLNDz4gku1f0vNnij9VBkbfALzwKTA78IjW+O9AkTrD60pg2Hb2IA
 YokXOaZB9ymiaEQAUi1SszDrRLnAyh5xIt5ULzQZaW9MA2Px7rDbrA60YLiyJnNCFn1MsFyrMI8
 JsqpFxXhQqezCbu+3xvglcWLjQynmsqyFrMf41al7i5WEk7earDdDNcWvI1OYBNxI+3PbFq0bAt
 wTs8LF2nf7Chsg/0JWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX58scbq62dobm
 nfW7MPiW1kAsOzagrFXlZ/VQpfR4BdgBp8M66miLZnTz7cEeONV+BhvbpC7WHTbf6M3b29QQESb
 fBIXDSgCh1nCik4d67l4M3HwwLb2zV0=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11e481 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: YsWN11bgcXuakMAdkmvWsqlBj4dydXnX
X-Proofpoint-ORIG-GUID: YsWN11bgcXuakMAdkmvWsqlBj4dydXnX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
Following up on [1], this patch has only been compile tested.

[1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 68ce4d6278ba..8f6a8cc8edc7 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

---
base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

