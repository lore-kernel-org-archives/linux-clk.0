Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701619;
	b=kKJPj1uHQyUP1h95gJ0E+ahJlc/5mUSywcgI9Ukd3yUZ3QRHzw/IUWou/m5LAFMXrP0/
	 9cEiNLOlQDISxRgXwRLuHTJ/fs6THc3mj0+I6UCrJo4NkEsq121uwYhdJzbCXXY8Ues6h
	 mpTO42qfaoqkMxxTYkNgjPg6J3Ft7hOex7jtVDKTANT7BOvoRfUfEa77C7r+4SCXEVuFl
	 Zp3+bmU5dsVcYnxThWPlFphssCbW6FPC72w1PDpt+pBLdfwq6s4t62pP0gYUpiYeGUl/y
	 mFWfjYwxUpja5L/8QMrDnqCXaPApC5t7L0A/TXYU5VGT4gKcKQI2FH8c2RvY/t9qj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
	b=PjXdGVI/b2IR80E3k1NcjZdzsdxd1tcLRRbu2BFEVpIE4CoiKez6YiImu8ie/M8MJJGM
	 yAHNymEdVHTue9d/yaSXHACwlq+J0HyGEmspesWnzl0fMx5fIZxJ6TxQzleodAwL83HNv
	 NNvUaAQ5QCqtCd6cPno7xj8vaGbxSo0kpVivnVTus1Mqgh/nbaR4xiLBeTW1IcYSCAxoK
	 VhnIkEbDYm/Bh0I5MQO58hR4UFG+idSE4GujE4uWjdC2kjdVztxPOa3pnnOXz4WRRDiqz
	 9EXD1gO/Ajf1lrG6vBozCAQSdT/5/eu1gfB4yjU8oWNv6F/f6wAW2fgzla3Fl+/G+MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0D8606A32F
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDUrB3223334
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=; b=EvBDKRHHV3mnXC4w
	VOso4AUUpKlnsn/KixPK+1uiDw2XKhI/Ja+TE2ccC0Oo7jWsU8JMkedBB7fUDApl
	Kc9Vwl/1HIV5DPSV8OFTmEuOMpCb91a9ySx+IfZ9dvcTHyAPqo0i6BTwdHD2ePrU
	3/3l8phBMFq40ku/NZC878SoNTmGxfQXsV7eJVN0lCgBG5es9pIbZthIXavMQ3Z5
	LleWyvDCDBSVbFi/mxXx/ECkERvO4IZKQiVJJVPPYd/HXW1hMc5BWQlHKpNmrdqm
	+HR4O1vamH9cu4NKFVa11hVOUx62dtYWFZFC2oneSQf2Auloifri2usLSXkuAS61
	vUVD+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqskynv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:46:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05b674e3eso4613505ad.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701618; x=1797306418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=Jd5U+rgFx09hj0Zs4TcMSkrCZ2SBhP6MNljB5eTzTqDO8K2HjvFjDlewf/z+/aEZwY
         I171p/VRCRHyQCXE5a6GbIuBXnlZF2NVjvoSuZAjFoHk9SooxxXt2qGCdx38krBHxz2u
         AdeuVShjPIhiScdHUkUOJoDx40z05GlLsc0Bf7w9kC+LJ92L6vl7A3z5jY+e5n42fRby
         jowKwLXCOh0xN9A/g3Mg8cbur6YMZxyprsuXxt00gAA6E3wXLTgy5pKOeTsinoNV5lNM
         mitVgoDLh9rfQUMpNl+didtBbedYdbHYtvMXKGFHzpLIYfCdsRAgaJlT5bAyw9vQca4q
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701618; x=1797306418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=WeHb6qgK+k8JuK2F84tMFZIGstd6MNjcYBMKNrDOHsl2hIho0/TcDHdKIgG0Lcv6em
         k15uh6nj6bdXLjZeElQn8kyRuGWegSWD0ZdeKZwzhS4fQHa/1hAproPbzBifR6QHulRB
         PVK7i13/0FmInmKjM+r07Dk4agIg29/eZUN6nur+GRooCNAZPxZjb/Ul3rzuXe82oZLT
         Tx69qTjsxgy70gPXxvGYvQlYtAI8nOPPH9KK3xh218g2ifVpuS33IulwQc2XxWiQy7ds
         zCiiUsYzRCRgyMjD5o/UB5+VVS4Ttxxmgwtcmzv8fP99+jic7/fFt1GdnTLe6sHp+w2E
         Z/Fg==
X-Forwarded-Encrypted: i=1; AL+hErE6BeJL4qauRIIE4Uy5hL5eqWcziSRbbu5dkDbIr59MgR5PL3fMR39WhqWJtOy05C5hflR6wMeYeSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaDkeyW2TjQYjLbyCq5C0/c/QfQSBR5cSN6Ix/XxKEBdKdtxcu
	sBqb8VALKY4kXfoDqvpxyDbhCXA3ndPD8lBXkrr1SUXXoipLA8oHp2PoraOwcLp+naCynl/oM94
	IOZi0+/fxMcxWq8FELLLZM0G45DIdlNr4pScuDVt2rKaY6Ha5ZdfQw7Irky1ifkY=
X-Gm-Gg: AZFdTZf7ArK5k1AAGJQdRJTDv30UAq/Mpz5DOfo7GRykrapFoyXOCkCS02Qg2upe8n4
	lvliui2aP7pc5G8AzuJjscwsaUACoCuSWGYYkX2x3IJ3saNCJumP5lJZIwn3Yq2QPao7BeS+VaA
	xqUjiWExu/PW8myDyegceOQjkuid+41uIXwdtU5L/TnkitfJGbfQByja66nwk0G9KMsgj2kU7M+
	G9f41rtXvI8aPUVMF8fkfG7/1pmcjeCgup/m89EbbmoNAYPazN5n5IhrWncVZWBkyiq2PdZmkMO
	P0Ksh8s/TszsRluc5JQ7mPlcef2srbsJaXvK3Tr0viUnjCAnuLxBkQchyukYSg7q4D/HgVJvXMP
	f9DJEBkvM3L/Hx7XzeuhX2lOsPl6wyXvW7BPCwwGH6lB8EI10rZGfI1purvQxE8156FBsPa9bKT
	6uad0R
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468795ad.55.1796701617569;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468645ad.55.1796701617122;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:57 +0530
Subject: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On during
 host mode bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/hB95MR6sr/o
 wmhDYRYBJgHF4S5e0yad/QZBHwBsaBAFo4LswDQr/PElc909sgXMSDFdfJt7Pk2RezTOPmibuXG
 /kqaeRnwFaskseEKfblK4DEzCHOoZh0=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b177db2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=g78jQFkTSXp5-VZghQ0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: e18rj3AXCfFwSrcfiJK6Q6kg3sD3v_V5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX0GtXmxJFK+af
 1Dt3K9+1st/vWY0Bhx3FpCp4ng1/MYwm3+Fz2xZh5KiIhjb+ZODZWT+mEr47cMjuTlOEwYK/GSP
 PPrAHwXJpvfeetimUHB1VLZLiixgR33XslpNwFePzJxg9K1BSPWpgt9RNWawDdiIfc63PhPmLhS
 DYa7ynhDw2MNsqAMqboPTcai1ldihj8ZwiODwT8kUWXZRUJwDFJrMKYMEdFmnT274Y1BqLjn9en
 MkUjjY5c+P3Oaqw6m22iM+NlXBRd0NrbV/BnmnbKbx+wmf83oOVcG3kp7+aik+8i5GhAEunQDq/
 fa6X5FofYsLn9KZgWajp43aOf6TC6cfPgC3SEt6LZrPIGSLeO2BLr8gkKnwSn48bPkP2TBuNY8m
 KmCEpotw2z35WyFh4sPSnrb4drRJbLgxFVZjBhp/G+Ty6bCoZ40IQEpsYcHdM6ELWUxtPh56lgE
 6aXO06PkveZUsrywKOw==
X-Proofpoint-GUID: e18rj3AXCfFwSrcfiJK6Q6kg3sD3v_V5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

When we perform suspend in host mode, there is a xHCI crash seen on
resume. During bus suspend use case if the device is wakeup capable,
the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
it to false to ensure GDSC is turned OFF during cable disconnect or
non-wakeup scenarios.

Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
+		dev_pm_genpd_set_hwmode(qcom->dev, true);
 	}
 
 	qcom->is_suspended = true;
@@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	dev_pm_genpd_set_hwmode(qcom->dev, false);
+
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 

-- 
2.56.1

