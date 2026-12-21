Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842159;
	b=HI8aIYMb2obhq87tDr9Qmz2xXf8Or7JNCL3LpClAWxpeYJLvu+jA1Fy+0K+9S5bMRaXz
	 3GB21lVABOOzuPhoNg3XnTGzoax/htXbXc5pumJ17JnaBMgNhTNilRqJ9ivf1IQbiMKo3
	 7cSfw4v9hSPCdO78LX0l76youFQ1uYdWxTSptY09kSniVRm1Tk33DqbQqJHBAO0gOUdeS
	 RcikalCVIvHtH57WrGNvMiSDJ0pnMvp6hmpdhfDM76ncYAvbpjcylNDWis7n7rXGZ6fqX
	 CEpluZiLhOppV2/bsXPKyvNeSnmCcGkz/xAZRlmDKh0DpEZXBq3ZS8YvwLiNcwOzDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=;
	b=pvMS5sLDE3jNdTKqNewQ8ELH+WqadCnbteXsWVIYJA0DCFs09twj8C4sFeXaNr7drtPM
	 i/Q/B9I3zoj+hTI3b61dscMsdbXiNd2mAui+/EqUBrmSu9K9rIfaLP7BihHBVQ6dmsC8L
	 SuG5d5Ld16TSF7wzgX9YYCRRdffHYrWJRphsF0QzMFc61tuYTiZqihyv45YZAVfpXfSiN
	 tJs1udi7YlKTVGorj9a0PXqh209B138GM76xM2XERResMbTEa4D1LnRtVunXPqCamGCjw
	 KdxbC+fG7fe0JsgPzRPovGH2jQ5Ti+7XwKmo0aL+J66fvTc60ujvENgaPsTiYbAtP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lxxX3LOc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0+ohT4C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3290F606A336
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3290F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lxxX3LOc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0+ohT4C
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgNF530500
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=; b=lxxX3LOc9J+BGQOp
	f6N3inldGpygB5DST/xyrCLmcCLYNZ0D4ow3BgcV+qyBUvnp1D5f/+2fPjIFWmqy
	iBeYD3ouNaA0ejolLq7+U7binLivwxv7e5QuKfW2FmHKfpMZnr3G0BPjvPdSddGs
	DsZzDIKQvT6WQcL4fm/iLUhI79nRsko7jXT6y4mePPsYgv4fwf6uIpbuw+pI49GL
	vL8yPvYfC67eKGl4zIJ/P42DRkpbMc91hrn98BcLnru/7Qm62gB52brJpqwJ/24f
	d9S64kefZOtPzd73vwJtcM0UEQz1KDtxk0W/AC6D/S/CQXozCJS4TKT0myEyFInP
	bMtaZA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgcaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so1206619985a.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842157; x=1798446957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=;
        b=U0+ohT4CXZo2H1lHWnB5HDj6kYOOMZ0D7S3AmkyAP1m3wuhRCe2q4JxL6bLHQTw35N
         tCbKWH+ePaV/PODi5nE5GPs8UKA8O7/4rbz7xHW/qJCXzvxsFj1SS37IUueNjWcFTtYO
         hN1TD333axqR5p1iMGBkW6WhIykktgE8BRoRFwywF++CYcYZZgjxY+EtSNvbvRbntzJJ
         vj0fxTlVndQE1oCzrpQeth7m+me1HGoTgDHLzWur7GRF6KUT/JTjDveW5+zrBIgm+B3p
         x66Yg/Au+zcIvVkl3YF4hMCoc6BDXMOeP6zL7KGG7J4EuBNNiPEr4EE+oh34aP5kcgVG
         8yEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842157; x=1798446957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJqDZ46jpsEPuH/sNhCVtK1XU4hLNCkAkpdfXY72WXA=;
        b=sZf92HsH5Hw/KSBDV8FHLVlIrJEgKaoA+8s991cjUTl+VtVw3o+d147PDgEn9K//B+
         ocaMGeEZp5lJ3jbEXeJ/ai/F3MTPy3Xe5dBK7rK3GCUT5YqEXv5JXWSxM953JKD33EX4
         VwjS3Z0Z8kEwQTxXTI14MwsuR+Aj1+9qynoGnXg1LHS3W+apTkIlj9wqW7NpCj9B6wW9
         nbRBqy0Tf2RuVsOVNz0C/xnPNiQotyiwWUk1ALDhTEZ32wSeonO0yPmo2vJpnKnYEl4t
         1kzvwRIuwAJYmaT6a1dQuLWWgon0pjd57XQ6fpnTZXGdqXvnjTWpk9pZ8/n2PV+n7BXd
         Jwxg==
X-Forwarded-Encrypted: i=1; AL+hErFeZXMB6HiVYR5IzYf72JCs3rVA5EofLQxuEQOSSru+w0V75wR944SdwdmF47LHD6uHxzgEdsaxjAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo/qnnJ7I1qNbzusyrp2NEmRt+W9snB9ZKiq5Va0pSdgutDO1A
	sT26fO93tk57xIw4nYuvCWXXSgN/5n54KxkOHlaixA/0AKnpknwt8MJ8x7708M7FqEioMMnJw7S
	OYpyH5dDnHZX/lLUpL87lCwz6l0ewQDPGO3VADLzrJzQNqvs87/zEwwWuTjcrFn4=
X-Gm-Gg: AZFdTZelsfge2vrV6GBwc7MC9RX6ZeGPHtnLobJ6w5Kgbu+2pc1362ybKTWt5w08nHY
	DS3ZeUUzWO5v0ICfFNDF7GrImq4yb5voI6wzG0JXf4bW3TsknB09Bq8jOIe/51/iAPzvMdVr2l+
	vrfsmvd4TpNSAjB3C8zz1tUsOc7DHyQKsZt65TJWjNIuqyZsIucCy/KQ0YhjTERauZzdfW1eeaX
	rc0qAQvXzZuBxSVyyyn5Mk9JynISJ+PVjoHl7J0/xpb5MIW7P4yA986S6fqDw5pcH9GVSO+W39q
	C5QuOg5r7f0Ng7Ui0q0HHSv6IhOoASJYlr4k6j6cmrox3vqn4LVa3vlFNmxutEjz/3frNP2veCw
	h3jYnDckT2KEQcuSUB4MeYzBeAFryvkNVr+NsPztpEZgWfwyxZh1wo377UcHslF5DZyTCcp4Il6
	7dsT52
X-Received: by 2002:a05:620a:601b:b0:94a:b576:ee1e with SMTP id af79cd13be357-9520c214c0cmr1006035585a.67.1797842157336;
        Mon, 21 Dec 2026 00:35:57 -0800 (PST)
X-Received: by 2002:a05:620a:601b:b0:94a:b576:ee1e with SMTP id af79cd13be357-9520c214c0cmr1006033285a.67.1797842156716;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm157373766b.38.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:44 +0100
Subject: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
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
Message-Id: <20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ikUY9Jh5KDlOaDR0vW6Nm6F6YUypukuZ6J2S0ddEJY4=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTmBf1sBfbCZYxdAdrxDZoiEYQyEW78DiNY7
 NGGPEQ+be2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5gAKCRDBN2bmhouD
 17E8D/99UzQSofv5qREE/9GmzESvyDGXldPanbDiij1FCshWaMCRGmbq58jYq36/hRKAIiUcAn+
 ErgSBhJH2m4bJaFQfTK6alSWDwZRwjyT0JHNGrsPUAXice+fQSbYyDGBcdENATFGMlNgComWeJO
 R0mwqGI1M/9R/6ZryamezeOJWPaQsgDBd7qTHfkRRBiIBHMmZ8uoIhXN8b3Wa/udgsa9C1Q8X/N
 M3aKRS8aWBN6gK2QGgURCgsGKjMYR4f/OHtUhyQvLUaLNXTGMCQ93Km+JcjX1o+hqgadxVT/dCB
 LyjfXeTaCQvy9mbIeA10qAhP2CYMq4f0c17kppQ88FwbFid8F7AQ+Fzr4Mzgr+fjwoTraYUrGF3
 csCxI4loXc747kX+n05VIx6lsOuG1WUO2Bwjw3tLcI/FQXa0Q/hHSjtDALy/mKETZnAwPoahSYM
 DE/zFS15oyqI7PJgYKxzq7o/N6tEheGC5XcMv5X/CEDPPpZ9YcQlfjAKpnXCVJ5rxRPC5olslWU
 azNJfNxM7/XXPdikElY+/mvlN9fevcYoTwHozimTcUy6WHYuB8sUgWVaT0rG6yugjJ+uayqCTU4
 pO3mkG70E5rhN8wHUW5lO3yychVl3sQVPgQftZlymRgzVAILjW7i5uxdBAzRZM/opAMhBmK3EzC
 eMSDQ8ejwJ7S+QQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX7JAh/ZNFbzKt
 UeiUuYuDlmOwICgmEoPNP52QJsp6bWXhkV/+pHhii8I0K0Vvya2rqRw483AXxA6Y6lAIsh1CDTe
 rrRlGIlKWQIqAr2DlcXU1ebeE4uLwnFnEGZDBSDXRhY8La43xFG00N3XIz95JxnWhBKskrTi4oF
 me6ANPD2drZ2VpxgOGIsYqnQTCN7MLAaeWM8AD61fKJ9ySrhVLMYJYpPHVz4GsmuX5aAV92KGo2
 pbAXZHhGJQirzJVeNKSFubHiakXQZstNidejH956NVZdClt36M9ulAWdUIbw1FQQfkkAxdBLr85
 NFXxBjilwF4xVn3A7Br3OgHkQt2Me/TLGDZKNNjug/NZtTkO8jare2t7yGqg/lRfDSdCVooCHf4
 NRvPwpFHfVRGBktHaRRuxypH4e5zc3kVPeWGqVwQB6tRcUeTlyi42DWkQEpyUmeIV6Zio7Sa5n7
 MgJuyeIwstqTBlumthw==
X-Proofpoint-GUID: JtSsr47U2NrOI7bb2avMTpnfpZO1id62
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4kfswcTGy+lQ
 3VTOX3Oa7L8G339phek+f3ukti6XB5JcVm+3CueB4mn+6nDLSFzgmT5s3OMa9EVrOql8ga4DDF4
 0whU4Q89yek1Eq+W9xvnRkUuqKhkbr4=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28e4ee cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=_JpO2rBICvOlndRWXC0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: JtSsr47U2NrOI7bb2avMTpnfpZO1id62
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7870.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7870.c b/drivers/clk/samsung/clk-exynos7870.c
index fd39ec77804a..e9e979bca557 100644
--- a/drivers/clk/samsung/clk-exynos7870.c
+++ b/drivers/clk/samsung/clk-exynos7870.c
@@ -150,6 +150,15 @@
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR1			0x08c8
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR2			0x08cc
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_MIF			(CLK_MOUT_MIF_CMU_PERI_UART2 + 1)
+#define CLKS_NR_DISPAUD			(CLK_MOUT_DISPAUD_MI2S + 1)
+#define CLKS_NR_FSYS			(CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK + 1)
+#define CLKS_NR_G3D			(CLK_MOUT_G3D_SWITCH_USER + 1)
+#define CLKS_NR_ISP			(CLK_MOUT_ISP_VRA_USER + 1)
+#define CLKS_NR_MFCMSCL			(CLK_MOUT_MFCMSCL_MSCL_USER + 1)
+#define CLKS_NR_PERI			(CLK_GOUT_PERI_WDT_CPUCL1_PCLK + 1)
+
 static const unsigned long mif_clk_regs[] __initconst = {
 	PLL_LOCKTIME_MIF_MEM_PLL,
 	PLL_LOCKTIME_MIF_MEDIA_PLL,
@@ -731,7 +740,7 @@ static const struct samsung_cmu_info mif_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mif_gate_clks),
 	.clk_regs		= mif_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mif_clk_regs),
-	.nr_clk_ids		= MIF_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MIF,
 };
 
 /*
@@ -1009,7 +1018,7 @@ static const struct samsung_cmu_info dispaud_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(dispaud_gate_clks),
 	.clk_regs		= dispaud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(dispaud_clk_regs),
-	.nr_clk_ids		= DISPAUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_DISPAUD,
 };
 
 /*
@@ -1130,7 +1139,7 @@ static const struct samsung_cmu_info fsys_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(fsys_gate_clks),
 	.clk_regs		= fsys_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys_clk_regs),
-	.nr_clk_ids		= FSYS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS,
 };
 
 /*
@@ -1246,7 +1255,7 @@ static const struct samsung_cmu_info g3d_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(g3d_gate_clks),
 	.clk_regs		= g3d_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(g3d_clk_regs),
-	.nr_clk_ids		= G3D_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_G3D,
 };
 
 /*
@@ -1433,7 +1442,7 @@ static const struct samsung_cmu_info isp_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(isp_gate_clks),
 	.clk_regs		= isp_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(isp_clk_regs),
-	.nr_clk_ids		= ISP_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_ISP,
 };
 
 /*
@@ -1522,7 +1531,7 @@ static const struct samsung_cmu_info mfcmscl_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mfcmscl_gate_clks),
 	.clk_regs		= mfcmscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mfcmscl_clk_regs),
-	.nr_clk_ids		= MFCMSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MFCMSCL,
 };
 
 /*
@@ -1772,7 +1781,7 @@ static const struct samsung_cmu_info peri_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(peri_gate_clks),
 	.clk_regs		= peri_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peri_clk_regs),
-	.nr_clk_ids		= PERI_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERI,
 };
 
 static int __init exynos7870_cmu_probe(struct platform_device *pdev)

-- 
2.53.0

