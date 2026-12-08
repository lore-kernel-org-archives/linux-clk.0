Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701628;
	b=5kDMtfqnEta6vKtLUCFQ7JIo5ljBP3LEZf7wuR5EhkPYOl6ErY6Du69RtKOvM++/ZwxC
	 wpFjO+XSmpo2DW0oev++0nZQIHH9JQm5c7LM2Fcv4zpuE1CviFrSaBKUMr43LhL3xphGc
	 2Y054p1s7E1pKaIVkHnIIDSmghvibz3p1HmIGKERA++PCYlIl+NQLAZnWBrjIOOtrs4/f
	 BJAVYMxBwMqmi9T42zV8xMU0RVWoxVjFgs7BIfLh9wzTQOM+omhBKa4RY6KttZVAh8xRK
	 JeW1KjiHwAqPXKuX3b3bgvhyqs+MfOTifYAeMvV7li2rdbqBchE+3MR7yoLgU75VUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
	b=JMUpJtZcXUy6/di3P11E7ppexhI80679yEdiueHdJs7Ua4BVNyB4fAKSzzdABlFAiCxs
	 8lmoO1+uDrEd7moq3w/xD4SXiaIlt/TlGYZQyGEhCRpbgdIr8TUGs0HfIDJtIz/jvvCIB
	 D0jfPraUuri5tzKRqElCM4s0To5qXPpCGF0wOsBLrAHwOmmJ1DyQORoWfgp+j5rrjveDd
	 6ZW9WWeJA/MwzyUPFmVRJyzIk9vJT+u6taKS9DbivLxvhbRR7Roz5PwqLOgYyX/Dj62Ac
	 jSSnA1nLlqkaSDiudd6k36G+MdUboqm8Sk4RC+H5dH0n0v09ORPeoJqahwAUKwYveYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiNzXSQZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811B2606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iiNzXSQZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWZr956424
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:47:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=; b=U1Q3q7jyhaPvq4b9
	vwtE5HHyeNvG0oVceMHCQrxvZoUP2mj16VvRYyqLh0/eXleQVICjU5LHsagjurdJ
	WpseOcs5NvNXJAvi9E+J8gEkeS3boklfC10m+W2gv22+H7l2zeWnbILi1bmPVk71
	aiyprpXldyFnPCM5jCmn/9UHbhEIwRYIJiylwu2C+mKKgRAn68OryWc8YhmHuYhc
	IEVWfrczr4NIJ7H8ezOPkdqp5fchczrnmrpcT8jN6YWpBkFIhIwiCCwSSQKC17FP
	XMF0DsW9Gbg3cLuEL7tlFaIeQTPiyEk45EVKpRwx7avRqCzChmEJdWXPwxbAAHr1
	qFHPLg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcs6fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:47:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so52778165ad.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701626; x=1797306426; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=iiNzXSQZS8AhZgZvtXpO7TasW6sAuNzECdqRwlXf5eoWgbBvHSXp8sv5PdLE2xnv7a
         YksieRk9m6eF3p5vywi3eHX3ePBMni00FsqUfsAwtgjDm7rXhiJwdMCkMMuwiYzA1WvC
         B4kk8DnE6lAaptWrne/VVy2ObOtwSqmyw42YpKvzgWYd72505zgBYlxO+7Enu/TrNo/j
         3IhfU67L+QIjwDDNM85Kp8VSaX0Q0u6Rzz0VUInKVNDUGHfjL7xi1pbfylS1wOEo92+Q
         QIZ9ec/dKXTftcSAp9ThotkqCh4NohailpDsCzba+FHS/iZ1BHBqrLaYjaSM2avBhLeR
         9m7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701626; x=1797306426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=2mreWpXF5Fro86nyUvFU95reY+ohFRNrH2HJ1nAZTxf249gU9EbOVNb2SHysPEk+EC
         PxbP8qtOvSwhBlfseZRleFWsI3y89NHppOqp83VhDkPaWzg90spGIKiiJk+2ubwcnpVQ
         OWTFLM7LjL5Bk64w4ygNNm6pXDVJG4AwKWZ50O1aFKAi55hHOsYzgLC2V7UJ5lCRufmn
         chnorJDbBU12eyyY2pPrZxVU/q2g4R4aqxwEDjQWcjjlsJ4cgR3MbJIu7LD+I3MxmHHo
         yKU3Hq6xnELqySjVQd2WjcGJKHsxZnJqyS3R1sFsetFN7mdLYR2t4eckNCuE+qKjYj0p
         vKyg==
X-Forwarded-Encrypted: i=1; AL+hErFvieQPfm3kWaxOO8onYSRgZlMFpJ8FN8vdFAWq4auaGlz0MlAOPrTZNhgVd6ioWSiOByFdfk59ymI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGth0mXQ/YYH6ne4Ts1g7V22/fUP9QaH338ZpriKL2YDj9gi5eQ
	+Uh0f9VQxPuIs/W5Ae6ch3EhaqOX1Stzmm0P1qUwuLdnanU9M2ww08MUdBCJR41UbxDqkrDYX2N
	Uy61r1zyIh1Q1TTPSxdI79jV5wLDrvwKvPFLFPQIL4QB+K9RyeYQ/+a6CwqHqY10=
X-Gm-Gg: AZFdTZdQxngpUwdFKBfC+svRb7fKz6vdPAIheirQ1G75yDRfYkRQGI2kJFQINjQ6Ayi
	xJhu9lXIXOwazHf+fvPBHiHD0+rupS1zmwK1VL99bG/Qqt7HR93s4pYCkm1eXRrBrxjh5GEqNXy
	L2G5G5sdgoVvLw3tGrFDJcyC4ddsaxXh/bxcR9twzFwoe56cKmKBf+SFN8g8f8uVHFuewNUHIW5
	9V7UxS9+6ltNCmQCUGrcwIXFypdzBsN+SfLG17VsWM/9Exe3dc2IpeqEUL8RtAGeqSnhskH2b6I
	7T+jKbq2Bt5xhnJW293FrM8FWN1m7XqCIecWRbt9R3ERdddQxBdz3AdLBBpI4wst364+lhOgCdy
	jCkx5u35+m8ifvCPJ4gHDi79+x6GZOgnU8dQDRGwg3rjLuN7uKoPCKDcKhjDlO0KhTxslU4REgY
	uEFGbx
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113521225ad.55.1796701625553;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113520885ad.55.1796701625062;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:58 +0530
Subject: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b177dba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: EuY9nADIspexAurdj8R5mQ9UzGYc32L6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX4GAe7mko4MQZ
 2WUKqEQi2zpMY1Vnr1p2/HknGx6aZbjGme2IaJuTkCoqIN8eeSK16X2PXA4uBewMhcLajWk1QMC
 g1usKdxYM1wEAAP+A8Wpc/D1598o7AKIRdb+9yhHtdRye1wTLns64WShZHOtkZfUPn/mSFrWyu1
 x2Ue+IAIAezVT/HHuDUe/fAe7lhwGOK34q27iWVTVznkCrWzPLmpVP2MFTc9Yd5TxX5PFPP2TaQ
 CJuYjWnCCcfZ5p2WoIsCnfKLFfwEzOthBigfIbSBGJ6ImptwMh3wu2PwZQ22dqHLVsAavwpqLDZ
 4WEgs1wRe1Tp5UZY1l1nMKpMIOJr4Nj+SmCgSiUPyVZS5buDK1FWFg5k6TE7zKpEvVWZJxLyvYN
 HhRgjScSYr3x2QbA7k9fF6vK5qKW0+BgvdrEvsT0t/veUhW4mD/OoE3U0baonzi3vXttLuDxw0E
 snvhB50+Set3/BHQwnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8seIzwhRe1xr
 Pxg2YI61wFVVUOP8HakyfdaHoFNgAGqsVguetWyHdqbL8fEDLuBEz6e3gVzNLCQ6PkAQjHGim9R
 b8N+oHjnjd5qRpJJcFHioNuo++aunAM=
X-Proofpoint-GUID: EuY9nADIspexAurdj8R5mQ9UzGYc32L6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Prashanth K <prashanth.k@oss.qualcomm.com>

Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
so that PHY can resume without losing PHY state.  Allow it to turn off
when init_count is zero, or when set_hwmode_dev() isn't supported.
This allows PHY to consume lesser power when nothing is connected.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -16,6 +16,7 @@
 #include <linux/of_graph.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_combo {
@@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
+	.toggle_gdsc		= true,
 };
 
 static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
@@ -4723,16 +4728,25 @@ static void qmp_combo_disable_autonomous_mode(struct qmp_combo *qmp)
 static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 {
 	struct qmp_combo *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
 	guard(mutex)(&qmp->phy_mutex);
+	dev_pm_genpd_set_hwmode(dev, false);
 
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
 	}
 
+	/*
+	 * Keep the PHY GDSC ON during suspend, so that phy can resume
+	 * without losing its state after host mode bus suspend.
+	 */
+	if (cfg->toggle_gdsc)
+		dev_pm_genpd_set_hwmode(dev, true);
+
 	qmp_combo_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1

