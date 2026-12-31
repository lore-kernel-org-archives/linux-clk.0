Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719190;
	b=pv8WEESK6rpxybaH5jen++mn64Zq65A8uYjJJIumKAYMBwGqXqsZ1Ib8vVSJWadx+b9q
	 CPph6/wmfbrA4iekDxtUYHA51c7VRJgDKdGnEBbwgyFssEzSfe/GWp3O4/XtBA8D7D8Ni
	 nb/e9smWDB47uSZTvkiT0+2QJ7+a/yc/MUowJknBIhQhoTzQL4wzl6h6au6ZlTRItRluq
	 hb5GXroVUn3isw3FOFdwCFpTawUiqz3xWx2VsrjuC1oOeV/3cjdAk3jHkMcUpxfiDh7jT
	 v+hE4JHbw05LY6tENhx2uPy/aZhyOp1UJwIIvorvIyGCeZaYsxYtqcRFNhCq6NERIsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
	b=w9ykFbWckxCVEsgjaZen3SP2b0hXTLWgTlpgZMz3NNRsIKV8g6kKv9RAB0AAf7W3zAqf
	 lERXFkgS9URnf6FG22LPqZXBZlrI9glTxbt9kJqn3iFafxowMtEHu88Psj7ghXv+ScK2x
	 /Qib5QcvCGrrFAZxIuRM9Kl8nSMDIjBUa5OUY9ZxLAfm+x6alwPI6F2q7VwT0UKxguGxm
	 HHNrDr5uAid0697nSg7BOYYk8l73LCrB1zmhEKXMioJ9fQOwRMFpoA6MmWUWA7lGa3i0N
	 I/ZJS4BTSPIXPHeSauz5zNspFk4pBUyd4AQYBaePO9YddTFfssRfiKfDdlx18iLWfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/11HQtC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J225pZ0Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7554D606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 12:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7554D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/11HQtC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J225pZ0Y
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtVnd1945117
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 12:13:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7CcZNWUyJ0JFmWY8ikUyjQ
	DdHzPjXeMFpxg8Ex9OFzs=; b=M/11HQtCaJP9/7Pbz7BhTclk2lSLkllpMTpUbJ
	tfaCO/9xxlDxEAUdvYRDl5I2otlftvP567VIAd5HKlTcDdtpoyExlvIEJyNNFP3M
	6lIfLpGc52baVPYAX4+8kNqcm33b+d+xnCcN45rgSz/IVB7GLSLpoIUP/6vgh/s5
	aUKeVrKbo20G3+XrScby9d2xvtqIVl9d1bWeoUGkjPzRHble92y96LMC6MBxOp7a
	uClpAQnozw9SaOkovIfA2qeYc/jK/i81NguLJePueF8ecav+JSZxe6MpaJVPjVqH
	icxtjBrYJ2QvuUJrwNN04vLkXvJethYx11mXdXVmS3RSv8jw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhe23-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 12:13:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so4928291a91.3
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 04:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798719188; x=1799323988; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
        b=J225pZ0Y3JLfes/UDK8qMZrLOiERc1dv457Af1zItgRMFrs6icLhBoeG0wNiKhxPxf
         FO080LXIM4gpDmbKjj1FHdKN3LWU1hPjynuZoLA3uoK9cXbkpZYsjp480XtxJB4JbgE6
         hMlOmQilxAThCXe154KwRDWN0MDCE/8H0ZpT/RN/mVtXIIzbIaaF6c90BDDDcvIsfVeS
         fhGkBKmAQa/dqG/nMB84W+89SYogNktL655hlMNi3gHLjEVc9r1YKX6B8oz/V+gm9gHl
         BBoSmPUdc3xXKm4fJWJGZpTDFkosc31eKuVG8NKlH5rHUr8+tf6b8Qo5u9mwuXVDOUGC
         VNiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719188; x=1799323988;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
        b=GrJJWmOqGVrZGyg0zHKceko8OWS/MNpnn6iCEdDo/I9g0l93tbT+rTH48MQksYdVgd
         6eQE7860iVs7xZjdpzxQ/IsBWac12Ntl5Cz0BOxjTifGRI8m/x9naMrs7RTkkkEaGRPV
         ZZuTNTjz6azcjH/FmR9XsZP8K7+z84jxDiSTTRD0jydkGaPHpTTDvqB0Xk1MsIaS1nHZ
         oVHjMefizuKnn1enlgvG2SG5/rXfFkWs0bBsyqs9jBf89nrPlLpnk6g9Llo0rAv0Geyp
         PZTGfWXN+E+M9wmKW3rOPEEIZNaouh+rvYvBreNYgXZQP6HL1kS4qWZLeB6AMgVRc0VB
         8SMg==
X-Forwarded-Encrypted: i=1; AL+hErH9ZUTA3tokSZuWQfFS3zCtytBN5pxjXq53I2vtxJAnsfEGP/UIdo9NdNRsrFoen6q9KUAZDz1xEEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDcanBc2w1Uy4nnFKabAIFuTOvu6yFpF7hVZ7XX9ENoE9hZGTQ
	ZLEUlJcjpPED1het4tx8SgMHePNziwLrH2pQhwyJS7nvS+NTwJqF4CEJ7Xiddb6j3E75XSTX8bm
	lHiwiPKHTS2FG6vbJnu1jHCMwRDmbwg6B8Rsd10pv8WkhFlI7J+1b57CQpGO2D59z7kzHPOo=
X-Gm-Gg: AZFdTZdiRyIyoyA1FxZi4tPuqKo3MMAwdmac9KFc5M4tyuSBtpaiK8oPY/BnR3kN5oM
	94uTa9mdO0ymQZ+GDdVivON+cQnxn9h90SASugRw4A9ik+BJdPS04Ob/S8PAMQFFMF1WNjBeE00
	pzvLe4A7AOhcQmKGNc+3drqsr7V2MwzSHQmTGPZwFOXFCUVSi8llLNwaESwQ1DRv7u68tvL2IK7
	67nWYrr3nhKKDm6p0dgxNU2sKonxqBsxVc0kwISrfoPtuM4xfY0Vzttof3/5YW5vJxZZk5BqQ1k
	RjcSqWF8mOkdzq8g79Y/MVk3JFmOQW7BksiQa20zWYR4y4xu6Zqk5dzDozXenUub4+eBa/h1+wS
	OYoHcPd+ahJ4CG+9/WWSPBj9AtZd48cHh1+N0NRcaKWDM1t3RLwQuHpBFyeTiR2PIGcIAdLl28T
	MslXKyr/n5yEttT7uelrATaQWAK58YEccrZJ9yC5PKyrtC+G7xpvUHa49xjMDlF8d2Yk5qpFiZS
	87DOyI=
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr21989525a91.35.1798719188022;
        Thu, 31 Dec 2026 04:13:08 -0800 (PST)
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr21989489a91.35.1798719187276;
        Thu, 31 Dec 2026 04:13:07 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm21356063a91.12.2026.12.31.04.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:13:06 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:42:54 +0530
Subject: [PATCH] clk: qcom: gdsc: deassert SW_COLLAPSE for collapse-voting
 GDSCs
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
Message-Id: <20261231-pcie_gdsc_collapse_voting_fix-v1-1-cc69ebb7e075@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMVGNmsC/yXMQQqDMBBA0avIrBswUYR6FSlBJ2M6RZKQUSmId
 2+qy/cX/wChzCTQVwdk2lk4hgL9qADfY/Ck2BWDqU2nTaNVQibrnaDFuCxjErJ7XDl4O/NX4fT
 sHOq6bRxBeaRMJV//4XVbtulDuP6ncJ4/Dv+vbIEAAAA=
X-Change-ID: 20261231-pcie_gdsc_collapse_voting_fix-cb96dc1043de
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Johan Hovold <johan+linaro@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798719183; l=2365;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=hJngB7DG9yl66MNUsCW5KMeQlK0jDOQrb1UPKIcGsWM=;
 b=p808bE/pjNPRBY6ENyQKJJjVKW/RzZmppxX2i2FLybkhgTT4oqmSW1Js1xL48WsDHHU6AGCJO
 xbItiLSHd53D+XD70zzmSpju7XaxS0k/AUu8n7ciDGNLlhIqrnwIoS8
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-GUID: gSFVUWlB8OxtCP6vus97uma-YRZdRo2I
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3646d4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Slgq_OjPBmu3df8IqYQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OCBTYWx0ZWRfX5FVsNgoLfvjj
 Pk9NGB4hvpB5b/UbKJlB1mnrNf2NRmtKUQ/2o8E+zOpRPllDFQzIpRuQ1ARZWqP439Xo5uW2H9X
 FrRttzeEMJQ6Nch4UBnd0EcKV54ZqN0=
X-Proofpoint-ORIG-GUID: gSFVUWlB8OxtCP6vus97uma-YRZdRo2I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OCBTYWx0ZWRfXyMvHdWYd8ZJ1
 x2gAVEvbE0zRgw+saXsAitqto7FYaNPhv8XZ1g+rUfyQP7LVAWHAd8HNylUUNdclABbN5r26Oa9
 TbJ0N7JxktDohiqBYDMH413JWpCNqR5XLBzUq+n+IFzPXlo9izM5GAEvxe91b4hRE2kU9u9qRmo
 1ElIer3wjLDas/k0B4fv7vJhjkPQbJ9wUX7VcjzmjifwiFaEzv9OFiM6UimB9RhZmH1ASXlijV4
 DgPhJWW61CxnSqpkzrKz2gMswDBCsfiyCerlM6p/ddvtPO/HryUYWQyiXASsNzaH8b4HJ/o3N6l
 hg1KH7nJLZDR1vxNZL9xlLQIRskO3Wsv0tkavKQE4q6nTnL98Utw2wJoeJGBL4gbzp0MMnmlQtR
 IR7dV6hfix5dOLb8d+7m2QiznjN3aKF4k70FAxQFEAy+zfX2dTFp2ESI9aJEKxmTm/sK1UrCY4W
 2Yokco08OzLFOvGAY7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310048

GDSCs that use a separate collapse-vote register (collapse_ctrl/
collapse_mask) are controlled through the APCS vote register instead of
the SW_COLLAPSE bit in GDSCR. The hardware keeps the domain collapsed if
either source requests a collapse, so a stale SW_COLLAPSE bit in GDSCR
keeps the domain off no matter what is written to the vote register.

Deassert SW_COLLAPSE in GDSCR during gdsc_init() for collapse-voting
GDSCs, so that the vote register is the only collapse source

During Glymur CRD boot it's observed that the PCIe 4,5 and 6 GDSCs come
out of reset with SW_COLLAPSE asserted in GDSCR, so the vote placed by
gdsc_update_collapse_bit() never brings the domain up and enabling it
times out:

  gcc_pcie_4_gdsc status stuck at 'off'
  WARNING: drivers/clk/qcom/gdsc.c:192 at gdsc_toggle_logic+0x1a4/0x1c0
  Call trace:
   gdsc_toggle_logic+0x1a4/0x1c0 (P)
   gdsc_enable+0x6c/0x290
   _genpd_power_on+0x18c/0x230
   genpd_power_on+0x1d4/0x3e8
   __genpd_dev_pm_attach+0x148/0x2b8
   genpd_dev_pm_attach+0x70/0x88
   dev_pm_domain_attach+0x80/0x90
   platform_probe+0x54/0xc0

Fixes: 77ea2bd72da4 ("clk: qcom: gdsc: add support for collapse-vote registers")
Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/clk/qcom/gdsc.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7b06..9aee5a2eea20 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -454,6 +454,19 @@ static int gdsc_init(struct gdsc *sc)
 	if (ret)
 		return ret;
 
+	/*
+	 * Collapse-voting GDSCs are controlled through the APCS vote
+	 * register; the per-GDSC SW_COLLAPSE must be deasserted, as the
+	 * hardware collapses the domain if either source requests it, and
+	 * some platforms come out of reset with SW_COLLAPSE asserted.
+	 */
+	if (sc->collapse_mask) {
+		ret = regmap_update_bits(sc->regmap, sc->gdscr,
+					 SW_COLLAPSE_MASK, 0);
+		if (ret)
+			return ret;
+	}
+
 	/* Force gdsc ON if only ON state is supported */
 	if (sc->pwrsts == PWRSTS_ON) {
 		ret = gdsc_toggle_logic(sc, GDSC_ON, false);

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261231-pcie_gdsc_collapse_voting_fix-cb96dc1043de

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

