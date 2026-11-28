Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795864804;
	b=3DdORfncfiy4GRQyniyzGGNujAJB+BEwqjAYnt6/psMfnpBk0uqbe6DW2MivOf1nFfCb
	 uisT6vyMSej0duOXxzHhhhm1eRDuRFiDL91siMSFGvrcRny+togprdwhkApBA+KdyHro6
	 nCfQv0903l6N1H1rVuWf3EOLKXraKOGNpGNnxFJc3r13u4dWzhNGAsMbiNT86KtnK5ls2
	 VKNwfzpUjrGgp4p71znbkS3hD17HsLSH4hVveGJnrpx5IR9aJ7Ygrr1wafnHJ7kZ+SRhB
	 kl4rpsyZUJBa9MY/GOUkGlrCrlF+UFW252BghfkmQLx+489NAAhCQx1Yk+JWevDsVkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795864804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1coskfJL/xwUqRqzVemesjD97mYcQZ580EkdR9miVXk=;
	b=aIwHjRxiL6Oby1P2LKUW610QQnb9MMTeAzO+JQG5kSzV7sWyYQLvHET8a8jvOOJlIqJA
	 AMV2V2y8HfDfhekZsPglCovAPsqakJjrqqvKpHYfysvYLhy+Wlrp6StBncFDs16Cvarca
	 ns788VwkTyW81MFMJC+k6xL4XfB7LA3Us46LAlhZkIPT6VxhpVv7nrTBGz31/o/1oPHMB
	 7qOO87S6mQU9v38UOOXC4deyy/yQaaJut7SAgTlDtm7DlQmRBRv4ddNae4zfgNB9uEpnw
	 sDu20JO7Qkrpl/gmryuUiUXEtuEl0pAtLoIkrpolI9hOXIScywoIIO2FjMHHC2eKt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+YJy9Z5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eflOl25C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EBC606A31C
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 11:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EBC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+YJy9Z5;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eflOl25C
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ASAIsuI1628834
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 11:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1coskfJL/xwUqRqzVemesj
	D97mYcQZ580EkdR9miVXk=; b=S+YJy9Z5pJWqpyA/bqCQwl6ud8VgJfncIYAq3e
	TW8J0uhaDiq7yHLjWqiWbLz2ui/Mds4knGKLDXw2Nk8ga3w86x7cpkpAtDWbn9ew
	rdtUnTniqzztbPEFGhY3A46uGRRhGX4LLuonnad9sCRZNkmYoUJyPomJQediEBNO
	uwwG7unKKBYFCPeg/1cDrAoCt3jHQWtm6oQQJzodCymfFEi5/xanaUOmsIQhHwPs
	84Nau10c4rv/LxfmQfNEqbHgQcnD0E5JjyjIeH2UYs8yxum1pDzY6fmEMykhHqYj
	AhKyg/2WPbztgJ4Qld4oxF26j2mYRrZKVF7/BUoKV70ci5Ww==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mneh1q1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 11:20:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2480507a91.2
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 03:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795864803; x=1796469603; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1coskfJL/xwUqRqzVemesjD97mYcQZ580EkdR9miVXk=;
        b=eflOl25CyBqhTyHFguDFUcC9mNAiuGnmruem+JBp7VN4aKwaBzMz54oSkVnyA/XtDu
         EOFCNy2Fh+d/yfIlwY4CcjgTAjXW/15UY1L6KeHA8yLJt7OJySpZk2irsMT0lGSx+23b
         xFTJnzKechZipBqDnjg0dUe8rHfOhxfbL0/ACVS7InM6qsLfUhRz4uRBc7/K7OU5zy7O
         Ao9YUdF1fvYrQZLEe4liJXJz1WdnByelUWiR60pElFVVACvvrvOaNrmKFG//UKwewlSV
         YvOjdO1/UIMHZiaymQiv/m957cbXMLJMhi+zCvXpo6DxLzp9DE6b5mR5oRYxOJn/2m1l
         ThGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795864803; x=1796469603;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1coskfJL/xwUqRqzVemesjD97mYcQZ580EkdR9miVXk=;
        b=nm8aR0+70g2pFt8mNeoK1P3u36vxL0aKwvv2hkcyfEtn79zjXRj9IG9/896HW7P3fP
         +TabqhRVOu+01eLJbL13g3iZ9dJENX6vlgG0sZk9kgEYNjsUCijmMLOFVcEYD82glKGn
         A4ZLkgdFlgMIUj4sq0uU1i65aRqSW24wVYmNSvtBDTvtYDK9WF8LDHjkB5YlZjfyLtL9
         tUR77DXWu0OxDJW57v6Fwp0AFtcgNQBH4j15WMFRFwTYrO8lBwICSlwu0xSr3rRiJUKB
         /5NoG+i+xTrJvRkY23q7lAYVO7CwMwpBLh/WuTYloGhj696Sc+lRjs+7jCPeaJ7YUBcN
         nk3g==
X-Gm-Message-State: APuU4Z+qIsdZgIJGSehuPJiQ5qF6yP3Ao8tbK3FrIu2hLAIgq8tP75W6
	zk1FbKhWVArjj3uVYdWv6Iwr8VsWZAwFsnpaLdCrQ1KwjqURQW8PAXPE1/h7BdOXvQqOX2Ewnbw
	+HQvmhajL4FzQhYXECW9XyotaxROOO1LOe1ow2yvtoqW7wyCMvSq8uxlezVxE4wF5UFaCzfc=
X-Gm-Gg: AZFdTZf1Vfy+smxCxXUM8zoca9PCMyG/+6irY3MdFuDoEtFHa6uvFbN6325O8AAexWJ
	dQqbI+fpzHmPq7WRgDwDq54WMp+k47JE2bYTZ5LRS4KtZR5YYQDDt3cdQmmdjmpMDkVk1AhAyWu
	V+5YSIwXCcqRAvO/fSBx6Yw/NqOnkLwMxwcN9kKy1A7akuu9FTT3RsZ3ltSjOJBFfqe1gAa3OQv
	UOPXJFC4yBu6EuH0XL/rfXC8xaHHF1qDfU9Jdeyq8fFQZ+J/i0x7Hj7/dsCUb/Hb13AnBHms5ch
	0ilBkn0qa0cxreRoLFdMLv3p9fayGQdIQEK2lS/yUeIBZqO4g/MEBAvNdB1X3r4eE7mJEK9olG1
	mtT9A5k9SbYS1HbiZtvRjYaVR5N8QEHeNB73gUGgDgtVRSnyr0Dl7n1iv/ugPBC/fAZlARdnRoZ
	BZ25AM4ucTKMc2FQcSSjKxCLSGjsfCgBk5oALPtjwU5ao=
X-Received: by 2002:a17:90b:4ac5:b0:3ab:c80:936f with SMTP id 98e67ed59e1d1-3b41c8e16e3mr22873887a91.16.1795864802625;
        Sat, 28 Nov 2026 03:20:02 -0800 (PST)
X-Received: by 2002:a17:90b:4ac5:b0:3ab:c80:936f with SMTP id 98e67ed59e1d1-3b41c8e16e3mr22873869a91.16.1795864802130;
        Sat, 28 Nov 2026 03:20:02 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm45420560a91.17.2026.11.28.03.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 03:20:01 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Sat, 28 Nov 2026 16:49:56 +0530
Subject: [PATCH] clk: en7523: drop PHY_MODE_USB_DEVICE_SS from serdes mux
 guards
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261128-clk-change-phy-modify-v1-1-fa6809007198@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANu4CmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyML3eScbF2oTEFGpW5ufkpmWqWuQZqBhbmxQZqphZmxElBvQVFqWmY
 F2NzoWAi/uDQpKzW5BGSYUm0tAJQ9QJl5AAAA
X-Change-ID: 20261128-clk-change-phy-modify-0f08730f5863
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795864799; l=2487;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=0ksmXRIRR+Fo19AcXSO5hwab04B/NLV+WDNdFOhKOqc=;
 b=WS+Cu7/qDc08w2CELIbMxa2itZr5Hm2oP71jNTLUcPMMGDq3eNgSovDIHlUv8bAVpYs79SU15
 yXjsI0Hln/tC9XBFGmqfKM1vSY7wQZWgMaYkdkJYndqn/PUDFzNy87D
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-ORIG-GUID: kgvxagwNYQTTy6WH4hdntouXzLYZlvj8
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0ab8e3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_IujHORX-0S5AqAo2ZUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA0NCBTYWx0ZWRfX2KfcIGQrdhG+
 RcmFlWiJx49hsJtAM86WV48DyxWwejyLw43JREVvOZ7U5URXPyw7zneysuysZLOJJ6Nw8pwIh0Y
 xvJH3IlA3HJzgbLRK4oBmjqywEkmoz8rmxB+bVuLWBes+PrZwvlNulkFOFXfvh3d9OWcblZGN8T
 y0Qw41ilKPs8b9O8+Gp6+lPUUHoeSPhkfohB7je6PLYtJXoUBY/fm68kioXr7dHsWFvbqRXvCEa
 yduAtTAzmvrB1NYeGMpbez1+2JaN/GhHhkhiSd/j+C8qcp9kSrevFycphQinsmtarqmUbafUDEI
 35Icb0qImBZouAP9pM64OI+70m43PZ5QaDfCSOBB4F4mmNS0sBid1oqWR0ueqkskTXZY2WT9b34
 N7nGon5SZieASOMh+l+3FCqmq1dumY8ngK3ecCWA8v/VEufP9UCK4wL//jNOvtA0YBFF06q/xBO
 WXcDdXlWKLY9XMIvKFQ==
X-Proofpoint-GUID: kgvxagwNYQTTy6WH4hdntouXzLYZlvj8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA0NCBTYWx0ZWRfXwLFz4m1or8ZI
 6HADv2qmLlIKrWKaS4s4nUmzcq+XI9wj3U3qxpDRUaNl0q22mqBUTZKFeG+urcrrfI85kQUpTec
 H6SyLpFVQMD55M3FqWRviBcHa2ttf4I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280044

The two USB serdes port validation guards in en7581_serdes_phy_set_mode()
accepted PHY_MODE_USB_DEVICE_SS as an alias for PHY_MODE_USB_DEVICE.

No caller in the tree ever passed PHY_MODE_USB_DEVICE_SS to these paths —
the _SS guard was therefore dead code. Both cases already fell into the
same else branch (REG_SSUSB_HSGMII_SEL_USB / REG_USB_PCIE_SEL_USB), so
the two modes were handled identically anyway.

As a prerequisite to removing the eight speed-suffixed enum phy modes:
PHY_MODE_USB_{HOST,DEVICE}_{LS,FS,HS,SS} in favour of communicating link
speed through phy_configure(), remove the dead _SS arms here.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
I don't have a device to test this change. Hence compile testing with
W=1 now. This is a pre-requisite patch to remove the dead suffix enums.
The effort being put now is to remove the speed suffixed enums and replace
them with phy_configure API to let consumer drivers set usb phy opts along
with phy_set_mode call being done here. If the maintainers decide that
this change is not dead code removal and _SS enum is intended in the code,
although no one sets in the tree currently, then phy_configure can be done
from consumer drivers.
---
 drivers/clk/clk-en7523.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index b38d7b5dc0ac..a30b83a5020c 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -942,8 +942,7 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 		reg = REG_NP_SCU_SSR3;
 		mask = REG_SSUSB_HSGMII_SEL_MASK;
 
-		if (mode != PHY_MODE_ETHERNET && mode != PHY_MODE_USB_DEVICE &&
-		    mode != PHY_MODE_USB_DEVICE_SS)
+		if (mode != PHY_MODE_ETHERNET && mode != PHY_MODE_USB_DEVICE)
 			return -EINVAL;
 
 		if (mode == PHY_MODE_ETHERNET)
@@ -956,8 +955,7 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 		reg = REG_NP_SCU_SSTR;
 		mask = REG_USB_PCIE_SEL_MASK;
 
-		if (mode != PHY_MODE_PCIE && mode != PHY_MODE_USB_DEVICE &&
-		    mode != PHY_MODE_USB_DEVICE_SS)
+		if (mode != PHY_MODE_PCIE && mode != PHY_MODE_USB_DEVICE)
 			return -EINVAL;
 
 		if (mode == PHY_MODE_PCIE)

---
base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
change-id: 20261128-clk-change-phy-modify-0f08730f5863

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

