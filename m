Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701644;
	b=1WcxNW3FDKWv9FpTpIoAbGnghbDkcLXgVzhMUIqqq04xtuQOWknltJLeKr+We3ZWB0Pc
	 3jDFmmXftRWoiXLM2AUS4d5itmKHFe3LxM/uFeWvNOEwZEL2y4LCmUjrRiOs3zl2rpTYo
	 2lQvpIvivus0Ue2eMqsyFWlGR3Y4hK4fcCSVTMJWSVxN4+ZpydBTl603XM05y/Gv1pkpc
	 8+MzHj42NRLn4Qiue3iiJSTi+BxNG1aA67/QZIJ6lwaHQA05GT7oyD3ClZcPSxE2emtA3
	 Zf1hALq8zIP8SJz92Ro+mCSUDSfVmOMRgFXevCRAEreEiG7fFmLMQCmDjJ4nQZuUmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
	b=ZoufmFTl3XgTVGrWisUTMUtZdVs9g7vxkiuNgdPyk//DAomjWKo09dr0dLU0KWVJIa8A
	 9GNAs3pZyf5rRMl8YshjIwvHuGJWVstdwb20WsN+a3NIpIjFIGs96GS+9xuZ4AgjOgi8E
	 MB7J3nGEenrXkY/arHHD4jn18EFWKAVzh5d6EEcCIYGhHOG26ab53XYds/e3KX73wm4KZ
	 JYR/kNGFrvWkDDPB50bJkSUArQO+6Z0VnpNo1HaCWtGhfkpwPt5paBlsQvwoMQTjOupib
	 hZcggDrMV37nIZmDaS/1KNgdz/xGA1BxkzL9IseVrfIpX8g6OErw62xB+KZsKUGdbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA2F606A333
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 03:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWLw2547762
	for <linux-clk@vger.kernel.org>; Tue, 8 Dec 2026 03:47:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=; b=OmbbOFrEGQcB19N7
	mQzcJt25/NUYDrRrwUROMn8O82yerD6z1bessthvGJrnykuhxA5bSfJjEdDldm1c
	Cb9zpTvlUvQA+3+qNNiJVd1dPocHUk8Y9Zz62FVKjEiG7M93eAULsm12FOf1bkXx
	gHJSWbL9ud6pkDbVSKgfh5FlxJYWfV3FZ3k+V6oUa5t0fuJFjpQMJdVqLd3zIfyt
	vRlJLkKCcq75SY7W3znYFFnD/KDEB0rMNS9HHOvzmxBT2dDNE4YPgvP4zA1TCgub
	qGGmW9ZcOWZguTTK0W/eVcholJJIxO5y8h3USVht+4DUnTvUOB1mPJtkY2CxEWkr
	zE78bQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39qjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 03:47:22 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso39721555ad.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 19:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701641; x=1797306441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=SnnU2FxSpqz6Ej+m+NFQ2Fa4A6m4NQhEdRKgPXeXkQKSR3TEFt/zR4l+7pSny4pIK+
         O3paVblbuY5zkHZvrs7cvfBPhRV4k6bjBk4lwG9ld/mbUdrKRS58O6Icoke97bmZTl6a
         K0GGgXOTiyFJG5qamOestDzarFQ1C/9G30SmRbRmyyDVipw0aMEE30/pjAP88eGVfly/
         OyLvKzlfAHX5dxNhVws/GG3Sc8EUgPtC1KjgXTEL39vD/EA0Mzw029iyNk2E7hxQ5XqX
         yNUk26SUAD8dOpgdP0jp495rS14hknZWwPjFoIJAF8KdJTxWp+uKugl15VH2MlAjO2c5
         iIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701641; x=1797306441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=Xn0qjBGXZaUcCYcHaWe/bRL+ZSvCqR3HfqtYlTAfogoV2y+RWo9mV3dkfBZPGuNBRr
         W7bQroXvloZx9FggFpzvB4AD9yt6B7lRyc1KzmQ4UpMoTnE3LbMOpasutZf2eiIrq9wi
         M5qznzgiHxwCxDR+srToVzsgmV503i5UQjl7lqZHL2CQwG36PeUAhibQraJgvR12GnEr
         SRAKQWiOtQDjDiWSvaI0KJCpD/rBJxcU3JKcsX+8R+gDbxAXH1JchpYKZ2WZ09c9Iban
         KK/Kf383k1Z/GIPVcrDDFNTzx5I+eMmW+U86OzPt61FOQKLCeBlgru+AiYQvscpasjoe
         BOQQ==
X-Forwarded-Encrypted: i=1; AL+hErGvkgI05nsrcCUCbhr7mM4sOIATO+qjRqZVDt5jcNVeds7rrAIsH16XlV7VVjxTZvEbPx29ruvY3lg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFU3hZDz5cPPR9NpbtuUQgvTOQJsw1RHmo54QTdjSdiUEke7HN
	7MwVtxse87wK2AwF+P2FRBEOyF0x2DQaNd5TFWGSsNzt4M1lNZbr/jIdBfvX+IqRbYmtRGMc0X3
	lUGyPnSBRdccyjRxNI/8OYvvSF+cWHXh3nkRHbvH86JXpxk/mijRoy2nsloFqMgw=
X-Gm-Gg: AZFdTZemI11szjpHkHTU2YYPOtx/1g5iitacKJGDgUSZ3AItEmR9o3yAawPdnBa/0Zk
	3mXXYSSWnvsV5NmblSKUQ7k+OnAKJUY2wwp6llNDl+PULht+y9/KDJvx8h62HjEVYlsCagTPoxA
	ftjm9aBo4RZhyX9GUeLiTh4b1lQ/7IzPdsNNoZN/NER63HTxhAD6XftBQ5fdY0Q6VvfvHZgaeqU
	+p62qeo7sVKeRpGdzLMx+KkkfBDylu0ptHHOnRsR/lCfQ1m3dXLZClKVhiOeEmPdX/NGnqP3Cpk
	eaGfu/4+O1MsbwS1ZUtT7/s97ar6xzJh1Eh/zRP/kC5A65UMssj/KVMbCt4sgsKFfctH1h+N2iW
	kcZr4rGp8l5RHLGP3rhiTfGaeQaZuMwxRvxSZxlqxSMQn8FfALjVRDE22IOI8UWqeleDI0SHnUg
	AXT8m0
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117151225ad.46.1796701641452;
        Mon, 07 Dec 2026 19:47:21 -0800 (PST)
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117150935ad.46.1796701640962;
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:16:00 +0530
Subject: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXxSVFiUIkfqQ+
 1cN8qC+MmIVhQ70bUQH6Uvs8sE0oh8neWDHUMgIqMhC6djBao0HGnVMgcMhtCNLoKnKgpGV5y14
 1btoIflcSTjJGSSiThlknOSEOinZKRAPBrXDuwO+I9c3BC+ixX1j1TsSgF0jMkdbKUYmGNzKG0N
 1oqRvkJH1m/NP/fp5NwkSoaWTIDecjHND0rgtEpxSxTj+I3CSB+vmwakF5LfjQXky2knQicE6Gi
 pnUfXLr5cd73hlrqMqbK7LNKhQ1KqptFhxr8x1uJly5xBL8FZ8uLP4sfAdqN1Ld/oxQgBxpgGKe
 ZcnS3kroDifXwC5oXBWAdMhDMVFk4nXjLImYuMNBeEaFABLsH9cFGN9ejKguEokGUu/B7tveK1y
 8tR/YZ7QAA+F5sgVKM8BheklaASFi4XJzyFrzoEPlTtDfVhAcQ8syyQZ6Jwu5kh+VojMd/PNu74
 QQN33FmRvSO/8WDgbAw==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b177dcb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qWrkvF7FP1bAQ4F7tlgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: gAnUuk36I-nxTGSPEovRMSzSdVWMPEbi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX4Gi4/VS7sT07
 Grd53prUAh4IWhDoFGVdiKr7eGL0bFbzCtvqtEvdbsS5DDblMfv+tbzcOjECuHi4naMFm66h/ji
 jctWo95pHcK9d7xvdL7g8rYyZrbrNQQ=
X-Proofpoint-GUID: gAnUuk36I-nxTGSPEovRMSzSdVWMPEbi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

The PCIe controller powers down the link during D3cold suspend but the
GDSC is required to be kept ON for non-D3 cold usecases.

Set the GDSC hwmode to true for non-D3cold suspend paths to keep the
GDSC ON during suspend since the link remains operational and the
controller resources are still required and set it to false for the D3cold
link shutdown sequence to disable the GDSC.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb19cca47d2233d5be24db7adf69572..8fba93c91ba6559a9a6c80a8adada749c23730d4 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -26,6 +26,7 @@
 #include <linux/pci.h>
 #include <linux/pci-ecam.h>
 #include <linux/pci-pwrctrl.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/platform_device.h>
@@ -2527,7 +2528,12 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
 
 		if (pcie->use_pm_opp)
 			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
+
+		dev_pm_genpd_set_hwmode(dev, false);
 	} else {
+		/* Keep the GDSC ON in non-D3 cold usecase. */
+		dev_pm_genpd_set_hwmode(dev, true);
+
 		/*
 		 * Set minimum bandwidth required to keep data path
 		 * functional during suspend.

-- 
2.56.1

