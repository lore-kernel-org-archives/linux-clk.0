Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341563;
	b=uM/8yF2aILAyo5FQADnkkIVcCIGK3LG4XUPEboTcebUxxZzucHHJrRxhA+Iqq6nM9XT2
	 sRtE9MVZmqlD3SLp84jzuZP/yzTfTiuB5iEACS2ZcKHU8Jaj7cvJs8YaPgJv7Y73LJogV
	 Pkv0L+3NyjqZpCAstRfpd63k0ddXEMkyKb8TcqWx0o1SoG5AOqOdG9/vxJ+qd61xs9nih
	 5V4DxEhnkIthdFEVAmDoha6I6vmixJf+NgzEU0YE6a8QMHOMAeQZTjDM4ynzQel4m0ZqW
	 MbND/DasFjCDOE2EAEZDMpwt6rleMHge1THOv54R1DXz9/fZp8OAdXtrKBZwT5LAp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
	b=WSYOPL7npEhS67JhAi5KZszwaKt9WxQpVek+9o3838WfjZg7Mxkmk9MK4J68yXdhksXI
	 caxlmWUHUnsnQ+p1bu6pbZAz2qifMtSSy3wQkJakSwAkM02d6dDf0/j8Afb9RabYchsx/
	 jxWXWuqDoXOeRugjnQoK1n/4qBi8Tr4Gk7DXEwaPpD8Bqze24hgrQ/LWSPEXrPzGG+vCV
	 Yh1AkUI+TzzEEo0Htjkue6aRYENukzcxE3sy1HZ7I1xFsLvglZJ2Xlxu0ay6DgrQD8426
	 g9+n7lhP/88CBmV0uYHcbrtq89w5IW+NVwB5dK3vMVamd0uj/zSXhuwvTWK7uD46XGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E073606A332
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E073606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZrQ4KPzG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZCX1263495
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=; b=IvlQ4IMvuOu1OIdI
	zuTv0Qcuu+QELZH2VHKhbzpiYqnwrhC5uTeSILEd6Tru5GZGUqj89DaiOFVH5BHh
	0PnIDEUPcnqO7SYKyU14yLaT655bftFI6ZBtWAJyCn94G/wmWqca9ask0JU6C1+G
	6wQv1610knSs1Mk7LH5tNb4wfvohHtCWQJo/Zge3aqsMBPu2YfYOp2ZC8RgIhSE+
	B0Vdel/zUzOrubzfN426XzdMjapNEnYnSHoNTc8UfMMxC81bBPMKH84ZhGtRgWbT
	dsRRK/FZ09/4bPJP3iTjlFUR45eHDmsNXqsOhcVyH9v7mc303rSq6KCOeZ1hy3B4
	1L2eDQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:32:42 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1272916b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341562; x=1797946362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=ZrQ4KPzGbP8DdVS+nTIDGmIL9PcXRlnYuY/iZ1XiTQPAIdmnMcYHYRNy+WAWZ04Ecv
         zRgalmh48N6mMEMzAgZsXimqDq4N8cLXFLZP8+bkLg1e3lT7/qP+WeyPCnJv/oCRFcXs
         8ob2jKD4syPLgEME4ECOlYjJ4oDhu0pNilx1ZkJQ2BVzxQusPLNvA3DWC020Eb1vCDGJ
         kKtLcRpQOzgBVCGbHmLTHKzQ+XyQF+d2BPJg5uu/RW5mHdbOIjWnAk2ykn+ISa9PS8fe
         YM3NUSw5yZGTNpZ9zoMfLv8ZIWuPM5FswNnlnwrpFYj3jstzL4EL261C7ZOxXDF+G42U
         tfGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341562; x=1797946362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
        b=hn23W2wxBuYj7MnfeIV2enlKw1A81R+lolTjOv4jt1+ixZUybFj6D0/A/EBC+6o2Kz
         Oe/rj2U4tBga0OoAROry6vz6+VmWH6A5bah9L2Go1qTfVpzXerX3BlhKr/MPr+BWFi5i
         dbx5y8qID+r5TunsjTOoaFRgzTIjywRBswASpTNoiE5RUvoPm0KjiH4KDcFvvjbpLgwG
         FAPDicwWXiin/0XJRo7xTazE00NRGHPsOgwkpGsyjdozFuohRfwz6XIbJoZ8GOvmv5TI
         WkeqO7N44z566kqbHPOBd4SJ7IrEQHn1Lf84C0ZSu9VYen4PT3s3VgbJ63LQnMZI0Y+m
         +4Qg==
X-Forwarded-Encrypted: i=1; AL+hErEwLurfzdalWb0sZg/trbBwQIdf3ZpuwnZr7pVJYgLTshwAcG7hakgp+jqImvV/BTjZtEh0Au6yQ5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtPVTX+xX/bwcvI14gQeHY2eUPEx1avkpHjUtsxbV0ln/94FyR
	GuKJwgmBPJo75YV3sO1/XZ3grXL6MhIuTp2G7iTSRdvN+YOOKQN5veATTNdMkwVPddwW+2kaO9y
	Z8nwLx0u8HB61eYS5DWrHEDDvfBDoO4vDezL8qtpvPFXip+qM2DaUskaSVfzBuGo=
X-Gm-Gg: AZFdTZe+jSA+XH2yD9ieSFZPXemL1aXF+8DlGg2uqCbjI99py+IYPBkfytIC+cRYGC0
	YyYeSDnQEl131h2tUcchOlN4Jeg9JR8Iqp4z5rxQL7iVsnggwkFEvS2osM0IDc30/jc2wpI1T/B
	Q82x0VYClYySgWWEncM599ULCuj28wfw+tMWKfTmihnSTc/T/5gGaPXdLIRfV6r1L30labkpyME
	9vSeu1iixBbN9NjPsboZXBZo+RNgKOAuqJ7vNHrYpUHDKTRFoQ2VuolqE0HNMQGApZCgA4iYW0r
	TOt9+4pH9ar77NXvnemDTX8/UbpmGBdlNUbwusEiBkSkFihTQB05MiDfjA/LaH3QaOFU9CBrCsH
	eKYg4A34PAp3jDHLSgehAwZELdr5jrXOY0W2KR7NZ+yJNiPjTIjSPMRS20hhxmtE6YbAYi1no8w
	==
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395100b3a.20.1797341561860;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8e9e9047ae5mr7395080b3a.20.1797341561374;
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:41 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:26 +0530
Subject: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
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
Message-Id: <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1859;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=wTFwTcUK+IwvXfG8tyUXaWN+xRf88eq1CDO8Zyi/dUA=;
 b=s7Sb/3HZs5cnsU5uX0AL/hO0jbOy4Z1GDlP5fGCkTmid0vl5cYn/K5xo0KzReyTEHux43dTCj
 HFbXRCD7p56A9xj2Be74zduREMF6yNaOLyBCSFeB9YpyW95i3l9nBrL
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21417a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jUc4rl4s7cgFpAEksFcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 4NFYhfW13qdFVa7GlG8EPbZJePb8tjZA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+VEWTJpcVuHg
 F3QM7H99TwRJKH07/f9mu/lZQ6QIlIZXXU0Mauh6sP+SPkuRKu6ZvVhxJ8yEiIZlg4VaKqDpcIR
 YHveehNJCIdhLBI9mQIJX/LONWi5Qga5FKHOKSNRowSPiaAwpGau4Jjm/86L+6nOACxz+GdBL3h
 fnnk/NK1Tb2yLjDfj2R4OtkNPl6TzRaGOFEAV1eAO9MwCh+Lv7qvjRl4Wg4OZ5e731qTxMuNaKx
 Uo05olaAc+rxzrpIY4qFHkB4reHwjNQA3E9zUuPGjpBor+tG/Hnm/dHKysRGknZUwmr05GFMODT
 EITUyIceyoRefNsDYe9Tx+XUpQGH4qy11YYfICdkOP0JRyOW7443FgAjs3LgeY3F2yv0zgU9z+0
 1qgb3B2LMCMbUNIShlJcAEBZdRWZjMoeRziE8fHhlcjHIxhL7eXnoUCAy94IFBunT27TaT6ZXDy
 1fUbBnI/c/Wayx3tgfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzv40VYBZxTPw
 +HBn0enVPBwwVRqOwebmqz3w2DnwVuN5ek4ESgAaN658p3f1j99BfnaHRJbJj169FfLQ2jSJY/K
 wtPFA0t6ajDwiQhS6RKW3ZEf6WIumQM=
X-Proofpoint-ORIG-GUID: 4NFYhfW13qdFVa7GlG8EPbZJePb8tjZA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
compatible as standalone and add its GX Malu power-domain ID.

Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 5 ++---
 include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h                  | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6..31294e45dc8b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -23,12 +23,11 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-gxclkctl
+          - qcom,hawi-gxclkctl
           - qcom,kaanapali-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
-          - enum:
-              - qcom,hawi-gxclkctl
-              - qcom,maili-gxclkctl
+          - const: qcom,maili-gxclkctl
           - const: qcom,kaanapali-gxclkctl
 
   power-domains:
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
index f32dade67cf2..1d7de06fa0c5 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
@@ -9,5 +9,6 @@
 /* GX_CLKCTL power domains */
 #define GX_CLKCTL_GX_GDSC				0
 #define GX_CLKCTL_GX_SLICE_GDSC				1
+#define GX_CLKCTL_GX_MALU_GDSC				2
 
 #endif

-- 
2.55.0

