Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985048;
	b=KoILmmV+dbT6VRasYGaCrIcj82KOcNNG3jfwJ1xXJLpz31Ov9+fI5hWbrhq+aywbKKnb
	 qTdzVbeM4j/bZb9iv3qnwi3wVI2uRx1sv5hQpWdF6UUN7dZiYc7wDrl8sGAn15rzZ+qMC
	 GCL3ZbGeyA0X/EkDYK55Cz+IR+mgK0OFvO/HRCOV3O3P1iReV1FOSpquBLgfi6DHJ1Gny
	 SvumKh1ggA3u/2IpAM6CCw+ikE5wKW6elXZwq+BERg5dJxxMPLi4WqXyYjK+hPrE4DHY7
	 3NrDc/G2nYmt5XGIVpePRKDltuSSGWAYSrllx6qaCVvbmU3joNYJ/bxIr1UrLvtt27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
	b=lucv5fC9OWuyKdoRCnlvBMXhugQ82kO9l4j0nPYAiaerZpvA8fP1DGeUXii6BU/SiliW
	 5XPrYsGzJTDg2oSD0ySJCImPQ8OyFYFotYoJVfbovVI2RUHkajXHxuhIjsRS5aUtXcO3r
	 31paX5atNqkQgFKCxQd2KEzkkDJeItJbUXUE8Z31PMAK7hV1RDt/kGJX3vjKagnohNZcf
	 cjPGHN21p56xP9cuoMW8TLlu3rRDxuVJuQI0VE8oG5N/MtkAu2ps0KMO10lsS/14qr/jV
	 LTV6tA4StYWDjPsfoLAv/+VSZVcmKDhT1BeKacj2x7XvQNnub7il9pGqCIaEbcjo/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ga8LA74n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EFB606A333
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EFB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ga8LA74n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa6Bh367149
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=; b=mXhFECa0NByaEX5V
	sLQdTdjPcGgDnB0uUWTtEwAqiLz2FfQEc3ySdZYJ29YVzFBwJNt0AM4IWOHWiJTv
	CJ8N4ZqFzaBCkcbon6N+0fCVxefX5EmeBte7o76zZN25Mm0zYV7NJhmuyHgvn2bT
	62UCpmLec+1vt6DUIZxkmoY1ljH+vc3msl7lSMdtLTEHZG8p1MxVvGwoQ/Ribd1g
	jwfqvw2FeKBMPLlQiUL//ajYOPwWsb/KRx3k2gUJiPVKaLOyH66joFP2aSJ+3K3a
	BiaN5lpU1ISGxdENAVkJpAsVb6zGk9px/l76UcAtTd0rW0lpamPLTxkiHP1F5Rqy
	QvHBKQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9525571f5ccso318251185a.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985045; x=1798589845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=ga8LA74nJt4JMec63fgfLjFMwSOULTZ/x9weF8HNgc7jFihuKDc6NOcTcfBsvMXMsu
         GTAu9zccbKDNi7OxxTC+sIesfPlQwP0aelEnpPere+L4J8Xo5XjjlC59jjG3sGCxUPjA
         Q/HjpaFTdX9dk+3kXoWSP9n5bOara3WFc6HO/B/PfEJj+JDbkTYh8IBmRzipVZleS01A
         z9/boCdxyhPD+ugFPIAIpTWb41fw5xKrFKyWtrS3+BdiBxdT2u1WWK2lk5nc7cOATgxS
         fX46v8m+jvrpZ+diQHvR2CqbWyrchYpi4y+g2d2n9CyN8Tepeo+I995c3AY5WXwxMcLi
         oBSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985045; x=1798589845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=EmeZ3q2VkgzOPgAudFb6xB/LJjvncszwe3zIgK2TgAsuN2KtHnNbnSx5hP7RWz27Xb
         J26unqd4SZvNp/Sl6e00JujuPH5ZisFnAhNmnVbN32v65AhN+fkXhAi1Z85o7XBeNptd
         s4xtjJfOLP5yoD/aqYWUC8b5xXQ6BzkvkNVCv2Hmgwie9/xAO20S635xT4HkENQuoAl8
         qxUqpAxsT5jnRSmVhS4FdDmgMQYBD7VUTQusfJXS83ivyNOaB3YTxrdNmqoVKXKFAn4D
         lPcNo13gvLypGL98MX4h07O3sgDqPkrWLV2J8qle6ur2LCuTMKLw6bf+0FW5uhcwDzD7
         qu5w==
X-Forwarded-Encrypted: i=1; AL+hErHgsnYaU3kLMZpO06tXoEWhCZvt90tTmZIu5dxfeA3a5dnVQpP9xqiagfcVlXTkR1F6PET0lOZV7CA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWeC+zGRTwS+5CdqzwVSsQPrq4wDT89WuC/A/emeIeq06FNUdg
	rk/HTZrC46FqDPEb9IjDKU/laPjnzfCiPBTX37N3BJgpdaaN9k1yAtghJz+IpGHdL7F49yg50i2
	EeSv1FB8zptXguiHmvAFeZjFNJEZIwNQk9Uk5YZz2ZhGOgTVKFYuFVdEZgKGFNWY=
X-Gm-Gg: AZFdTZc6sptWHbZPEkw4hivfY225QmVtScusBmNhOspERK4ULa3jXhVzxuQ2GSt31n9
	+DRLaY1MV8mJrlJHWsn67KqV9RgSslADE8fxEWDVRbOx2hXMP1Zau+FYiSBmpzfR08JAG/ktUad
	KUukOgcC9xvFxtHTMaeJvhRC7npQtUAGUTorh8A/PlU151dz+//35VutgLEw1Av1ZZTBtohDzGF
	Fc0VSeMz+YEOaRwF8G+DyImLM2PCeN1lFW2yrQXhF1qrixbL72qmTjspqioQYu5EOzoLIFZo/g0
	YzvEV+qxFi0w0E2Q8dKOAyfSSn02UQzGo14dZ6cvZILxCUjrQzeXHHEkKkwslFOqc7+UHTaNjdK
	dHhN7b4P4BjGEhcOhDmZ7ToqHO3Jpzf5hM3AcEFP/L5unmQPN4fCv0/fophPDQZfXcbVZDLa4Me
	Dw3CphSNp62G//PxtMRqG9eJLdHHTs7ivNqphmBPKeLZP9goqyeIW3c6zs/OkLDkTyCWfvJDOM
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647608785a.25.1797985045272;
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647604385a.25.1797985044838;
        Tue, 22 Dec 2026 16:17:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:55 +0200
Subject: [PATCH v3 01/19] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-1-4a3c5e71e61f@oss.qualcomm.com>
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3078;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BvV3K9xdGP3rp5T1LPHf/KTbU6k+lfLry6noou0nzjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL8mY25mNJRgTlTjsGrfF+aJfWqwAWXC8n3S
 nO3QKCvTcWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/AAKCRCLPIo+Aiko
 1SVnCACG2tbfRk2xOj11cdKdAqeO76bBo5TjIFm69x7y2hIliU4bxiBsZdr+aDAIlQg3NuWgSdr
 Ix7y/VHl/TYHegaOsOy/T/vIbwHeCGa1RqzQpsB1esfj/toxBqOEiSp7Y2Adj+bC37vTVhRyXya
 lZ8UYQMlQHVsP7ZcY0goRA/l8Y7yZq2O654vvl9lnPmfyYIXTPhIhpe0z/4uvkdy021L3D3bxwu
 6Z95UDCy2UMuQ6M1u3WkcUd2FAhaNcGFP5zJjfykOc2GYEuezJm8n3czJTCkTrm7XFpnI7xu/ZD
 KOu48NQsjzDIMS7VoRUnsqJEXqqGmg8Jb3JNdcAmhX/cKnyQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: WvP40Th4N_cOnDEY0MpTlfp_YAfeg01h
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1315 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lSNQYDhmAAWO3Gl03_0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: WvP40Th4N_cOnDEY0MpTlfp_YAfeg01h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8oGYvXkGenza
 JzZuPLbTiZ26/zFQHGGz/YdBxvN9sdPR7PYIreg8xDbZQE47d8mzIh00qxk9QNACO61PpifAayp
 7L+yGAz2w8Tx0Zri0H0hwSyxbX9Z0ek=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyQrMpUhQfvPp
 oQnV3NQbqgHUyk9LhC+VvWuD0E7PVen96Xcmuph2ruMndV4qXNNSdIIKf/ZxoDn0q08Ob9jxop8
 z3VMTBMw6pcuRSbYZMeVWRfc05Q31cwm+9Zy376QPzFUNOFXoSEPgnbIwwFwlNCAOrKuMZ1w2D4
 5+5WD+gpstt5A0t9EfIarGxNLix/aveg4PLuNexUGt0GkgUgX6ZSGC+ZfGyt8qwEbrw4Bp53Q38
 q0JPAdNIWEhQtKV5KTM4lhX5RjS6og8qVor32xvihJpResKVZaH0i9xOQjYYjsHhFAQq3yONG7A
 6Fd4IKmo4gkpfh9/c22Lm87X/YeTRWoBEc1UQvrY2gFxWxFlohlY/4ZsSqmwR4ORhDwGilMnah3
 5aRjrKO1eAXSOramuMVXVA6gWWp6wK1eOuhddnS9qyKcqF0gpXrwi9emCdLIMJZYLEJVUTSbWiv
 ybCGuBbZI8n7FlNWZfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml      | 29 +++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..39bfdb5035dc 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -11,9 +11,11 @@ maintainers:
 
 description: |
   Qualcomm "B" family devices which are not compatible with arm-smmu have
-  a similar looking IOMMU, but without access to the global register space
-  and optionally requiring additional configuration to route context IRQs
-  to non-secure vs secure interrupt line.
+  a similar looking IOMMU. The qcom,msm-iommu-v1 and qcom,msm-iommu-v2
+  instances have no access to the global register space and optionally
+  require additional configuration to route context IRQs to non-secure vs
+  secure interrupt line. The MSM8974 instances give access to the
+  implementation-defined part of the global register space.
 
 properties:
   compatible:
@@ -31,6 +33,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +56,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +116,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

