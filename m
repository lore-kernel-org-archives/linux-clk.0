Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985101;
	b=T64LRkTlMBzTBTTc4p/KhXbRhDkEO7tNVk10fF1Ic4RjPubOTi9PTNqHL9m66kZM325J
	 DPZeFYVLkN2khV9/oWx4Vye3T7z+/RH8HQU/JFEHQa8v1fVVK47Wj4rz0aWe24+hxRqVw
	 tVsVQb1fwbYDF+2gJeKM9KwX9HZ49SIb8aClwJTudbT3gxGrNMaT6QzLWIwYPOLk6ZXVO
	 BzI5VQ/g/+R1oksuuy27y1Caw+f+SBMtZGMDkXZPyC+YqsKhUlQuLIUQ+igO4U/Q9oaiM
	 vuhGIjhNu4ggr729cu+QYCyCewt9ZT1IaC3HexGg0OseN7eqkP4IFsAhcYgGhjMxoMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
	b=PAhtp1v1CLFSq+GcmPJ6FcGxtRk1BQKZYsNu2MRP6famiVTXfUo7XiSUZyQYLgSY/mH5
	 h+r6XmvYO+RBvB8IaNBWeMu46ISpixFOARzS/tRzeZ1rYuzAqC4M3RCNgDxYuDz0WURBO
	 8iKRNHJBKKNQDINcw0WJDco9ybFBuaKRAcRzw3wI5fKegbFkgAptXSP3iP+MXN+08WJ5v
	 DTdxCfyIFgPcPxg1MMIObT7jVL51c2dJYsM1OgVh6FxL46d4/Dv/n4hf5qoUSJKhGX7GU
	 MnlGDtbjkRGXp6pIHmzpv1JK29jFBC6Ua3Dk5PCRwzvBIEPcSmVYh92xvn3AGqjwJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkCLRoh6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30D0606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkCLRoh6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZnSP3207929
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=; b=Tap51SH9aHgP/U7D
	f2If3oN8sTSAsNVOdgEoC2jYsK61o1qdcsuQtVbSVY3IC8xRZX3HzBT34eHxaAeP
	vz675u9OmEq/Y+jQYeh8q9WSJ3sWD9OL88ZUxJjfDKuY/FJyJ/Yvli61JJHLgtzP
	6uzoKJJBi01VAZMYg3Dz48x4hPsQ9u7D4z8sJdjaRzpaPdMlYQGKzrYA6NRsNiBI
	cLclrykK7yYSCZldoI5a6rjETqTcE4e/C6jb/qJUgUQTb61XIYnv928julYiiJpE
	/CORmCtoXHQ0L4oJHJb3eyPrG/SzjOKi6CqBc6t76taP5okXHSHZhmaet7oHoeie
	iy//EA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53gt6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so249334185a.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985099; x=1798589899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=FkCLRoh6HiyYvZp5pz2L27Xo0NXCRa97W2V3s1Ok9oy78CZt83ZG+eo+/AzAMOsLuk
         s419UbDMrwnaB2bARHV67P/BoTlGEWdUoXuftQBMKmKBXRwKFpH7wEKei7MIGl8SzaOt
         J1d2C00BRUz9BEsZwVKscmg0aSK39J8EbIV11QrjEG2bHF1rIvzXm8D3Yt0w4TrruoBA
         QGpjKGtvhnHtpu2WCwPZHJKQNT+MFhhOBpjIDmVK9Et5zAZXQsmGfmXsD+KRyhvo8px3
         gJIcnw5aUeh3nMXZjY9WyG+tA07sdTXBxFOw2oFYy2Kpi6Uu2DZxiz0cKBVIWFwWLW3S
         0+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985099; x=1798589899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=Q0UXj4KwmJggIw+1UxH2x4EwtQ0eORosGqovPdfMhJUN/eu4VsMSlhrpIDbrCxVKEx
         qg4ZlKbglJwBvKrrSaIBYr/ZuU6r0VRuQyu2fJ+bYybLw1ZlIlLe0GYdsYadxek0HrqA
         tKbJ63Ar9O0vnGWV0IM+d+QL4OzDswza59VkBRhAezH3mp4tQ5slIMYrlTymYM27PK82
         3wLZzYVT72+PdAMb3Ff9ZA426Ze3cTIwjiQt4tJyGAsZ8Bv51y919x9xWsC2hj/6uwT5
         z5M//e0V5MHhbAUOuGIUHuaGkg4qyZsqW7OL32fcxZ2Mu6Y6PGmJ4FvfYX/JDKiUpLPO
         K81Q==
X-Forwarded-Encrypted: i=1; AL+hErGcxVMq79zKXym0GS2F+AUyPL9P2J2cxDUPQn7jL5/TSPM7ulybDBx70gVfmB64rgf50QMszPdDyrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZORd0oJ1TTLjcNQEb1AONxTGM0Zp2Q4rUifWj3nULYjS+eAMW
	rjda62Xmy3C8cwaNOIJVzjO+n6ZDsw3BIG7mRC1fmWW18H92GYa+9rnTsZmPkdAltPcf2zh41Po
	dehChfSRaIAG5NHiAo3yLnEE8tPTPTgkVksm5kAYZPxAGSqTJIAoaTU0b21OVVxE=
X-Gm-Gg: AZFdTZdxQsSTJXRu2NPms7MrSPCcy6pnVrhYMEQwXp+2dw7avGTqh8HpOxG+TZ3xno4
	O6bKY0wibPeLe5M8jkvW4A2OPAbHccEVczZwLjC4cJaWC31goBQWkNldNLp2H8R6qcTv3KeERXL
	gOzvDqhvE7XOcEQ0Fbj1KM55MNjwmsXYIW+aQarJFvNGhjAgn37TkNJZvk2mG/NXFaDsEnG7q4M
	Cuu6RzNfVWfVX7dZBazdDNAs54fnd57W0PKAWPhFeN+9ajIAmDypHr16XDHigobXRsQcprCNGy6
	W+NBhjTizSzqL5f5Ooc0EpEgvRDUD/n+o8xgTviwqmna6llwdENroH/cjgxdrapw6kmeL3hk3BL
	6HivSbJTLvqg2Z3OcFsjJuYq0Ut099KwLqCHhsELdhr5vjzc7TA4EYIwykkZnTQnWKp31jWuReA
	6kS65mnwX3MC4b2FnK+ZGvxs7Y9Tmne6fow6XZgDQ3sZA/Ui9seWqVrZQftArI2FgIssq5ewED
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703078585a.56.1797985098854;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703072885a.56.1797985098168;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:10 +0200
Subject: [PATCH v3 16/19] iommu/qcom: add the MSM8974 instances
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f6wRsAgOaokmuTKIPMnCA6Fr9g+CWLNemn4barWC+CI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFznB0OieTK6DWEE2ZgrtBY/DLaJXkkxfql
 8YzZ+RY/CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1XQzB/9hjP04+SJPoLzHBkFHZW02jCIip1rppjEpk9FXX2R+E4XBnOSD61/8jR8z+Jj5cMtU4/F
 1o21wfAw1kiLRXt8ec1J0wG7UuJA6ESLrkU31KWnohcGrnO3oEoLegS9S5PJc62QzJOP/fu4rz6
 1EnchkkvK6VeEwLfmS0eRTqqHsUuoJ0DH5bFtmbG9aEndKTU5hTXlZDohmYHoN/hA2Cnu3UQhlJ
 LoeMfXt51LrGXCy+EXLv05bptdSutsCuUndOIeaC6R1Ib3wnRoexobVEK1nkSfFfbHA5eMJJ5oD
 wtfUkMYcsK/q5x1FXUnFFgRSmyyqx6n3ZMPuQ+7DZ7bgTi8/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxwtdo1Gx1vGD
 8ZrjslkPTbVqVpaYRsdFMybJwB5eLrjKWzlzoMuxw6yf7VKM2onCNWg0UcXyUOM56dnBBie/dOw
 1BMUmo/NtqXqvWEdtp3V/+cHK89D95TFMzOmKQy1KhbY6MnsoTzFWOhBCploE9ydlOfOrQlt7PL
 qyjrEE93aZqvgfFPBjZ4wZgRNUDbgI1SboEd75WlQQ5EtsD9NAamUOjvsTpJcatbhcm71TX5MQA
 n4liZqy9XM2V4od0uxnKpP4Fmbc36Q66/KVQFpsiuE0JNpXiWr2r/yjbunJpBo8itLCe4OUkDL6
 a+5i0P7WB8LlhYivu/8W5NGabBBbapxU/mS39MXJ9ZTsWTHSwDA6nrWfFGEiKTfn4sKnk9gZtoP
 nd3P9taH2OWPJfiHqNMAP2IYMKgvdWZjeA1YPxMaBx0HoHJ8fNJJf3tSEtsJekV/By2286h+ArX
 QDoUFl+zjyzcrYC3oSQ==
X-Proofpoint-GUID: 1sukIvQUi-b4pU75iQ-kWpt0XF9JYr76
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwqA5mMSJa+5b
 bNiserOm6LltTV2mbCfQuAm55H41UJaWuvu2LLzPZa8nQin6QYgvsTndeTFZKpHqiNG1Iv4FRw8
 Ol9B3C31FUX6CWDQEJDd9iuhmqqibrg=
X-Proofpoint-ORIG-GUID: 1sukIvQUi-b4pU75iQ-kWpt0XF9JYr76
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b134c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

All the infrastructure for driving the MSM8974 IOMMUs is in place, but
no instance uses it yet, so the display and video codec blocks still
cannot be put behind their IOMMUs.

Add the per-instance configurations for the display and Venus IOMMUs.
The camera (VFE) and JPEG instances are left out until their users can
be tested. MDP and Venus are TZ-secured (SCM secure IDs 1 and 0), so
only their context banks are programmed, like on MSM8916. Both use the
short-descriptor pagetable format with the AFE quirk, terminate faulting
transactions rather than stalling them and halt the micro-MMU while
their context banks are programmed, as downstream does on MSM8974 v2.

Verified on the APQ8074 dragonboard: MDP5 scanout works through the MDP
IOMMU.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 09742d3e3afc..c724262d769d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1175,9 +1175,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
 				pm_runtime_force_resume)
 };
 
+static const struct qcom_iommu_bfb_reg msm8974_mdp_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00006800 },
+	{ 0x15c, 0x00006221 },
+	{ 0x20c, 0x00016231 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000034 },
+	{ 0x414, 0x00000074 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_mdp_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_mdp_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_mdp_bfb),
+};
+
+static const struct qcom_iommu_bfb_reg msm8974_venus_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0xffffffff },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000008 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00013205 },
+	{ 0x15c, 0x00004000 },
+	{ 0x20c, 0x00014020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000094 },
+	{ 0x414, 0x00000114 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+	{ 0x024, 0x00000000 },
+	{ 0x028, 0x00000000 },
+	{ 0x02c, 0x00000000 },
+	{ 0x030, 0x00000000 },
+	{ 0x034, 0x00000000 },
+	{ 0x038, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_venus_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_venus_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_venus_bfb),
+};
+
 static const struct of_device_id qcom_iommu_of_match[] = {
 	{ .compatible = "qcom,msm-iommu-v1" },
 	{ .compatible = "qcom,msm-iommu-v2" },
+	{ .compatible = "qcom,msm8974-mdp-iommu", .data = &msm8974_mdp_cfg },
+	{ .compatible = "qcom,msm8974-venus-iommu", .data = &msm8974_venus_cfg },
 	{ /* sentinel */ }
 };
 

-- 
2.47.3

