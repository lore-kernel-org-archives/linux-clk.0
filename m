Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360712;
	b=hjMbOMrLoRcGG4LbUC3Yo7/OojKj9TMVN1cJGfYWtA5jfF+jPEE7DZj5NW4LQXt4E/0T
	 Bvw0X4Qrk5CrHxw2wdTr99PqsQicH3E7NEbU5aw42IzTwYdDWN1ZCyOjRYfd2baQ6Vmkm
	 29YPpRhteLKFlN3zCIvCY0CQffH9I9eUfW5UydBaL4dV41HJQlhei00lm/IuZP7Cm4IYo
	 i9HD70BMYqftlWToMYT8kNVEnAvxY4TLcBo8My/rcRal1mUfLTfa8/cPaCPj7vUZE/QiY
	 jUyr9+D0/gR5F2NMajXlU3XoeZJeDHhPjxED5N/DIxZTQhecJ9CeAJPrq9+b9f+wH8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
	b=Cs1FTwg4scvGAOxgn16a8+xdHU630YBuOy9jrMTicZOiuz2Z/nFC2rXScPa4FKwdGsbj
	 hgKl5dyc5gZzoJV7fJG9otXNT1flozAFxqJqByBhNfhYU6xiBYyBaEX3kqJy6Ixg6VMpT
	 U5SY0iGWVPIqOGbZNJDMxnFTj1eUJ2WzljpJ0xaSCe5iYqQZLgNqwChVbIq5NsS1fTXHB
	 MGERkRMwKll36UTpPik2TxiM7WYVL8G/gCKILkpXC6VZ5c/zB7gfXIrhB0Ye33cVgLXRQ
	 9KStmuTNi4xTL/FNV55atm/9sznLb7ooZHwAl+ioBFOGaVgzo+e9Mjn+z2iOSNdiXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0B5606A684
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdHH3730670
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=; b=b3vCsuJEmI2+aajC
	ljVNjAC2GWM5vs0wC0urx6UTdyIjbkpuhzMxRTk8tMpHGB24uh0Ec1pJdLwgbLkA
	Cr7ARo3WqoMYR56DG5Pp1B91X9CsS+pinojgdF3AG4BrM3iylbuKucJHh3IczZUj
	jjdDB5ghx0cBzPYAYjqsvXP5G0D31UiNgslgek9sVnVGerIiSuPEg0jWI4RQ27Ru
	OEnc8GqWOucBDFPjHiW/MEBRJDr7rLHGfMIcj5OCT0ShNnth2HWjrQxlv1LgBvR9
	QucIr3KscbkNY8drQU5LqS24BLKd7rWj7mJCc2vpJhvMDtHMG5LEdBdZqyefUYqa
	N9SghQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d44e2cebso14370616d6.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360710; x=1797965510; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=EprRfkk3uC41Fn4HPS+ZBzvvrW9LzV+JaKJE8RPJIjMRCQBTloxe9NPHBeaPYIKcox
         X01/SWtn7FiR3MK8N2h59YK89jGukrrFaRdnljze/DmV/Dc3b6mvaQNbBX3l5KsKXF+z
         DhCRz/3Sdy6pMb4e8IRKx91LMXkq1rghvrhN5q0odekJmq9N1wDNsiUezuzAgo1cN51c
         EN2zlMw2A+4JEp5ulFBYoboOrDtEB/Qa4ziFAM407euWH410NmOmGhAoWWLwoXfRDKCv
         iQv1Cmyhvk/K4m6yMWoMrINkaykA5yPLzHjUtx62edIonrTsN96vbvpCUfNDBYRKflzE
         QvEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360710; x=1797965510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=AxMfx1e0rUY1xGWwrs2VPwPKux7Vh6qoD1YSEu6oqG48bV2lN2Qw1Cv/yKi6ttGXYn
         P91SNGymAOWgF84ld4+w0HeADhlxi9Ig29ImfaPBsKziPA0UDsG8ZZqYb2Oy2Cikftr1
         dSdzsNpOT9oaXIXRWPZg+E2PFHrq71Dey1ffZKbFO9wCrOxqW3mRBsSs9qea8ElKV8gM
         RQcIR+6/YQ8OKwjKVGPC2J2MqoYxGvR0A+DJzPXcNyGVmMOTv+NYN0HZC+X0srY1E0Wk
         lW4kf/aZlvAdIKoFuvF4S/Q/Uie2pNH7MbRdb7HQIADuAk/Caf9s+8gVw7T7Pe5RYgoV
         gutg==
X-Forwarded-Encrypted: i=1; AL+hErFabT0NBCDyCle2PW/kwyht24q8k/EMzf4AR4sQjqL2uckF7MqOcpxXAqlcEOfncX2kBFb1VZdkDdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAhx1qJEwxu69ykehhLxbYWXkC8k1TjlofQbQw3h58OM11raYr
	gZ4ZWPSrn7BB/bA2jR57XDUenHtY5/eAcOLhjEv8O7BsGK4bBQoVWVNVBS49DBxmMJLYVThb+k3
	JIMiGSP6PzMzlZDQ37qHFXz7vD7N0bEO8qIIe1SmCnK14P8t7oz+XygT/W+qpgmE=
X-Gm-Gg: AZFdTZe1gLOsukK/mp66syeLlzCo+9TzBtCx6O/Zg74qMauh0/mu0hdsnsHqGy0of+k
	7y8by8hXVe+9yrdvTIAPCwZApf7JE4tDEVbBZ+1eTBtBHLj2SFsDFwujpQAzaBFV0pqLnxuoxoc
	/JTbLIIFES6aMBMSdRUdFJsQ+wimG+JJ6D8w33jXRqBAP5D6Fu833M0MtCejzpxzhtl7dS0kiKf
	fS+L4mHDhcvFCRgNYMkzs7+a+CYE3YVpqT2dUy2zLXxVHbWwEhouD7U8tHJajquiOkIWxuduk+u
	ORBGJWNTJWRPf3DC/1D6EU5REMVNd4JDJI54d96nMBA6TeBINXmeaVwREWQXtZD35r4uRMAtdDt
	ubaxtkMk9Dog5OijAgryvH5r60y/TJ0lGMHqr5SUoowD4CFGaKAU5jStreJsv7VYoRda36zyk8W
	wgSCHLpGw53/cNzEzuzo1AeykpRyGCBF7yRKXuXSn2jXZNYTT9tFhj5zeMQVt9wc+4p3seV9y6
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5797211cf.61.1797360709966;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5796621cf.61.1797360709449;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:39 +0200
Subject: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T3Q4UzrBWATEwGqI/fNhi7I7WbtxK2ZrYcEfdqEhk6M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8KdsVewaJncqGXSx/ZPegOhPH9uGCFEmOF
 +Kz6B/QI1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1T2aB/43sB0U/KcSkV5VtvrhNjX+KO71WpzTFWUayI8FVgWJwhPNwl8TDLT/WV/697FMP+yXgbm
 kqYiVbje8PqfIoY5gPkNFKrnJe7Pbt8HEnaUAg0OkYt9sQ7pjZgVnTRhzTyAoYDNSTr8QRZA/8M
 0wa1NGcsLYE+3KjjSCUz6nkAQFQ1SOaluJc1W3joqLeyMdOYYfcUFYuOdMKPA1+kw6W7QSXqpN1
 7L3DNS4eo953nTQGj2P9OL1ddTQqyLzZdxDyEqcz1uP6PaM8IOFJ0sPCRodVZ1kEuw849jasydz
 y45227Epzch8TbJ340ta1J5q8WyV5MQlIC7a75DeM2NH1AFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX6wkh4OAOYBtA
 qgE9fk5zf/D6hFDaxtUcB0Fm14vaevoVE05/6x4l4szOn6I5qWO6/2vrefLLK+KireRGxplMFuB
 T3MxeRvsvnRPsXaVz4mtRUPPiM9YoPk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c47 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: IlHKnxWJPByj5BYUtVis7ApS_YihjE1p
X-Proofpoint-GUID: IlHKnxWJPByj5BYUtVis7ApS_YihjE1p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0JtmlfVigitA
 GBhuNqTuLsqfSTKanZTLgmxqhqKwpqJ7ISSJRxoa9XHXMmVtd/GX3rruMjWjfGQPRHGKbxWHuvI
 jy+aMtUGGLZRDCRFU2myYU/mQmySujQ6QHcvuP4YoR/kewQx8Fq+5eAKkU13CcbgWUBCydxtoiM
 CiPleqeH00uQPFG3t3l2LzW4RD7y1ogm21IuA0lpFxyYgOHdOKo3BO+CydvzI4A+rUcG1ResUOG
 E9C2K3pp1lWcihHWsg5VkSfTCX6bE/S9ygJdCNVpOEiHFi6SgJZMLuW0Slq0/wrqLA+mWcHqXKX
 xKWG/ZeRt32Ixg9KTqPlhSQQenOxWeLwM1csZhmnwOUW851p3qao/yhCPBZZWGwHFYRCCYoh8Y6
 5jCIAy/GvQdUn7E1MH+qeJNwGaU8z6HrBFyqLouCCOdeTZTsRh5H5vJybBv27el0KxORcizQpJq
 UVkdRbS9BqR3tuuUydw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

