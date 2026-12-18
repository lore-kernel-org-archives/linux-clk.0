Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589786;
	b=zbAi+D3IQBnErZnVe2TSl6F46ZV/ZG1zBWuUF0iVqUCPRw4AMf59tCF7BVugGZqSQFZp
	 pFUIFVn66gaLQa5zb02+PdwuWb4mm/81lTfWZHcKPea6tfXx5jVQ9VVXjIuIsLxFYnJWn
	 4qpNvNgStZtehJ96mcXPM5cbLwD4h8mwgIFjNNaWPX3rlfNHCqrrghWIhId8g7gpL+DrX
	 dEkMGx1NJ4mpIDkAYKgzU5/tr5U8i4cf/qu9A3AQPm+MgjWmWQ8Ljv2qIChtKjl/5aKyF
	 AXI1SarH/64liF0B6Lezd/VH0L+OEAnrSxjxE7b1DFKF2VAFEGrrH4XloZtS9ZbdmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
	b=Rz/NUvjBBLXxjmmJXEuaWVDy3NRTrri7MV7bNHKG1Mp5rJBzv6ZW0MEW5sxmmszUzlEc
	 1bf7bqMh53Hd9xnEzf/Adar7DSFrDo1rbPQ2pV8P28vGSkShvLrQ4O4R+K7NnSi7II7qv
	 vEktoWs3aQJcKCe3j8CZcbqFdJDm1cAK1u5GL9+YsJchE7RkYq820As66NI8pKxVSYnCZ
	 ngxbSF3Pk30FmsWInIorTvt28wwBulnXvGS2oGabDbqF6M82UBuZSImqPRxs5Zq5S8rqJ
	 Ce20Og6coAlYxrBMrSdoq+vXvpd72mboIDwiq2aXVMjg98ezihyOxyy3PfUIsziQKIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05300606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05300606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrPB2852069
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=; b=Pnoi2s68jYC19aj1
	uzhw52t4t2CdR/mJsKAs/N88g0IHMghl26oLg1AN4Va+9IxUqpQAoOm0jPGk6bqo
	DFs94HD7JsTy5iS9fVXmu3w9mXu984IQAAGQkZC3ENFLsyQFni1bpJRiaOcZadhS
	cT8f+ZpbKDQlQ6y37YFvGNMllkzsHDBavrXVuHSBjyBim6LH5xqoHHTQRsNOFq3k
	3o49UpK2yVgfLyVksm3lpLuq+g5Z6tZJnvMZGd+P1oAV447NGAa+hvvq4vPlDZZg
	fyGwJrnxEHfA276cnA7z2UVKxTEoxZeYxswDTa12RIggbnlhvPcIM6Q54H9CdoAI
	8DsPsw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8yst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:29:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so310398785a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589784; x=1798194584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=cut0qX+Xt7afw7qjV0XKgmDHQe2HTPgNw+IEfe5jzbRn+aoGYpZnynNoI3ufbyL/LJ
         mbet7DP8vgaSVMBhTjjBlQ02jpEfDnn1My0dm2EdqEnOsK27LMmT8WptfrFfBoHmZbOS
         JpBEj6fXuVzVcmPKDBhIAFrclOP1gl6PWL37j5yEPik/vdwJJZDvOGej33jD46BDcRSk
         eHhAlyZKGgpnzZK3vfS/8YIj/w9Nn7hChrc8X/M0DSRmA0hWqkM+eLB/tYF67KmH6jje
         n2vNYkl4UlH6S/MW9A9LSrzGYnY86HUdJRGLkixjGv7vvjiCfJeD6J4muMCFw/5AKDkx
         R37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589784; x=1798194584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=cfgawW89b084cPHHIIEPMqo/XoYQDx8QhsJZJDbH5TcmFgIuxsUvbUJTFfinyE/Nbg
         Asxk9rNP4Qu97ivOp8bEujx44b2gZNn0hymGEG9YJ2E/B3bpy+20dFV13qlAUMgCfEFK
         BA6TssxjBSTBC7b/SX0GKpfLgP5ziqDxty+8STLt2iEmlKAoUnoCN+8URLAJBpUehEji
         KGRkTCkCBgEDdRL1ibAgpPsR7xL/1CwWf7AbA+q5+kM5oa4qpMLj03VVPkNMCbR1T025
         dmo5kLNy8bWzrkMF5QK0Y6Y8M61tkOjTOnWl6fR+zZTBGHCmGxt9rSSnfYpEnpULcG7G
         eRVA==
X-Forwarded-Encrypted: i=1; AL+hErFMRsGvb5hdV6z1qJJ3x+DnF2v0lHPbJqVmqEngP2+8tGajvg9xWxxzzZ9/+wlLwCz3e+Ft54OLpdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9FbzmpojuZeW1cZ57MmdpOQhazQw0yVKWs2/K30mUfq3frNB/
	kYy/Ev94bvlPCv+NHb3MQmo7s6j08usiVsTJHyOQK8tgjcU+ilwxx+QK6DzQru1BV1BIw2Y66cP
	aAHBg+ulw09DHTkickR+YbJARKa0PHrVw6hmDdULQStuhcEHL47HfVY5s/FZ9wyU=
X-Gm-Gg: AZFdTZdRd6KNZnqhdazzXBJ+AJDy1EGvZTMcPvjhEzrDvCv4dZQEMPl5SaRd73WdbGA
	+Y0T5eLusd7XAknBnh8PlVwTZ7r8A5YSsiJUKl+ut6l4/SX1I5/8i3m1x7dZjUxpkMpx0blqbXY
	D2aWyOhbls07eHuLzZwnZZk5v7N/BIBh/yuA6d0+ESo7tdd5Sk37t+urrNIcbQ2Hecq8nSXSAvi
	3Y3iU76lk260RiiUvR2bCAtBxha+mAoL2HKKjV908U0vxeifykkG5FxojrW+3sPA2YVoQXJ9RDj
	Lo1syBSe5lTXX4VdvY0c2NqqKt1BH6uw+oOvuMk5sbPm64uut1mNVz5IbrvMmRLdlX4uEwwHwc5
	MjPXXqibKogigS7Ixb6RA21JXz+rgjTVXs9DjkvEIx2xxNcHoQ3iYh7mxOWD0lNAxzUvuz1bCVk
	XhKJCJMbyoj1x61LObBy78nCU+7L9vqu9ACe0noQUyVXANpNGCIJU1oI5wUC2gDWXchYQDeWVGh
	w==
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976161685a.64.1797589784168;
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976156285a.64.1797589783485;
        Fri, 18 Dec 2026 02:29:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:35 +0100
Subject: [PATCH v2 1/3] dt-bindings: clock: qcom: rename the Seca TCSR
 clock controller compatible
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2159;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZiCXxCTxRupwbtZY7y7c4Wa5EF5nCTpMFviuO3V56c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsR1JXWrO4j0Z0W0UAkRvVik756uOIWYaTX5
 1iYwHvjK7+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6AkD/4tyrRH9lSfR5XkmSqqZNHC/tU2UedMSIbcYWTPICWxAimwmWjV/HpjfL/RF6E7VPUoRNY
 I2Lj05heOUoWKqpljXO1uiD2Q7MlUqRLTtcYZ/kfN7sk+oXUVsUbmfg2MtFIbVdxQ0Z/J88LA6g
 hZUrJQheaIu0Kua5eE+nLuvlbLFtpcjF/HThXtJqSNLYWUTTPwp3xgg1PSgaGJjBawhDtuLio9J
 nGX68ocEFmmNjRXxONKjO4P2hMIfIXQEC8H1SAmXNCEvDtL2bpozcM3OfuGWx0fh5vmUOHdgQyU
 9ib1bnrkG9HXZNIengU/cSWRA1jSb9k9HOKH2G+Og8wN3dgFT9pOyqz7WotRJGNQ2ZlclotPvQg
 kCGoKvJ+zgqpGk15anKLjyB+CImkQ0NAmiSks9LUiQs/VDHitBpnpeUwweor5nGUeCuktMRWkUy
 CKCZJLUEz4po4ebT92UaCOsTAstZs72WuIukxzKLeaKYBd+vJ7NInn5miSL/7NnMFo+rXNt6jg3
 TVzKTzuEvUkFnjugWoKjw/YxjgAClWpSZmUXxopIxvSwUdUzDdhekpQADY/GcBtQ42qzpXdL1wa
 v7i0N3+9V03Ce62kOZeeHe+T2sO4qCzRfSFuK6fP2ErzlkL7h2Q4TaIkSGoE6Tsla0vocAIG1bJ
 TfazcBDUvNM7sgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: cfp3_liFeQ6JAdHzoO4lF2hWgQP6DR6V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7T3JJ/7rIbv2
 72NbAsRK6Bm2/BoE28kbfYpRVF4W2UDSKTTpMXuZOnSYZ9CyuHjzKHHLbEqsFtBVHXVLtYBDvUg
 f+gFJB/Y5/VtjT5MYD5akXcseD01LXg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX1Ot1EISAAWrh
 qTw5boHDYw/FYOzoYYitsgSdbbSvVityuASnUif3QyKt4z9GkxbIEhpSYrBIr3tgGu+MT5WkNxN
 brkI8/4ERwY+3tBjNnIns5Su4W2+m9oR5jGcYBtOkIdfykhYVNs1/aohk3Spmd8efVXO+U06cYr
 0nOdOzFdtjdsDsgu2WS15zWbzf0VKrsthxJY9Ul4Ke1fPDcd3AmWzz0G3e79hmAMhKqBu032DaU
 wYXpGHkJU2bb0fBZojSuxosbODAi5nnRmWtlqUYyv6T734tSLWPfBrDK40lJ/qH2wO4TORPTWMb
 Yjo8/f2kb5ta4AZhfVSvIGqUgNgq739xqxYOE8ITHWjrbdJtgsjXMnxv35vVAvtE1yv3Ee1CByP
 TdVDGSweJRRFMEDpGkVzaCMiKYiR/vZATQbgJu5HC6/uYrN983jC/FwjDGWvgTxPBpVjq39Dg3N
 YonnCnVCg/JWnwwRnlg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250b18 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=0T0GSI-QCUeNIzyyRBoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: cfp3_liFeQ6JAdHzoO4lF2hWgQP6DR6V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

In order to avoid confusion and free up "qcom,seca-tcsr" for the syscon
device on Seca, align the naming convention between Nord and Seca by
changing the compatible to "qcom,seca-tcsrcc".

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

