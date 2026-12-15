Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341618;
	b=4QfAc7v1rYtRAWh/KgMWRdkI0mj1iDVXn/ocBhvw0Q8qtIYaDsjKpmC56DHP/OcpLkqg
	 Fe50fPG+6OKU0F5RqGcwFX1eFgtNkgCPUr2j0HVvrOczWYqpWg0fgvKLCrqnBiESlLNwB
	 rG9TYIbTNiugv/lU30AT7LjJFquHa/y8i4LabfoLvfx8hoRCzzv4iP4iFfXZNcD67mnnV
	 Mvk8EC9iM/KCF4Z4l3aMc3LUci5BdIunNKoAy66coKU8nsXi/SAQXaKjoa8EdGY5XmD5A
	 kJ5ARnJAuxZTWCShtRGSIn3Om3c9V5wbItJeprCiwYJhYYGQ49LdXGTNFpr70NzD+Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
	b=4D137FQbYO4WgHUBPfFBw4Rge8ffCp3bUo9qqKw+fYnzQMHDdK/K2PleafJCLNWYdB6o
	 0gKbESPjBbKawSlZu/DKoIr+7HaQSqjVXd03iNAOQEVE4fYMBjR+9l/prywjPHLcTn+2P
	 CwSfK7asQi6pPvhkyv3A4bFsD4qC7tF6AtXHlx23UiiorxXry1WBct98Z7eHUSSTH71Xr
	 QBrLeEK5ciiMiyypn/HqhIFgVqoUpNt22/EHRfcJRrayiNiz2CPDQER7sdjKR/4yptqhm
	 mWRzC0ZQ3+n+C4hMB+F5Z8mWyZOc4qh+AKIlhcjNYCwutl7epkMAjxRtaS14rjqH5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058C7606A322
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14gp3191542
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=; b=S7fLHc+SJdm2w8d4
	Hy/Q1BoA9d//XU90vOop/AnYg50HqA7GOT9fG3sQs8QGNIcO0uWGF60dV8NysaVq
	tYX+kBHgCxVC3NtGzOZg3djZNaIKAaFwaNpHrPDvwYLMXkdUmNtR6mpfb4r2r1Sb
	EQKWjZQb21mIwf350SWusiahsZtk5MY5NDK15exP4hX5EJQd0gA3w7yWQ7bMXhpY
	6/hTNUAQ3O8dZyjTgtaBB6EKvnuJ7X01rRenjkkNJAlxlBxOLxum+m4hRcKOeO25
	F27Cl6WDnukhZulKKiyXN3hFXQLrlYmAjiouU0ojFSR2S8UzTcb795yN8efRbTCq
	DVX4KA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1kqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1102645b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341616; x=1797946416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=kps+CWRsHp0Nzq4cU/hmzT+K5iVYViRGbQAJfuSr+NwxS+oygJ2asbdP8N2+csr/t9
         9AsUw0sKinRZow/dcSzpK/J5iBmDqHlm1RCE9LhV9QA7dkp95oIxHeQOyu1EGr/PiQpj
         kkSiiPM6o/tz0iemUUqW7CEJM6/rElK5cWAcv/dok4jd077cYN4aziZhJlK6BjbBSp5G
         13xVT4fT5G1dTm/Zos7kJh4ZbXaGs7ORy6TTSMe1a5I+VbX2X0T9Y9MheT2DTrzd8XSL
         5wfQEKe/GhVJNPJcPgX2HXiKJEYbQOfCQDbo8II7J229Gd4OC2BNhrACaIcEfOI6+9DE
         k+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341616; x=1797946416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=Pflq325y63djap7jYjLrW51VjYb/N+/JpilaaSLhvcD3UohXyrg+J7v70s6eFUNg9O
         OTz/XVWt5WKbzHK01eaPVy3uy7EbZGuwTUCn4IdeO+GPj5xFZKDAYdyZNAYUgABBavXI
         ohCA37zkbIcKHIWGxUJXKTPkCEmLSbwTdXf0EATb/FqSQBZzcUIU2pbROWsiHA3hNiS5
         GkRxUOpTVYHgVaQLhdxMFEH2U7G6mZQa87ahYIMa9i2POo2qWSQSCLIgT4hFLQ918DzD
         zuXACco0+q2BXOUuiZjVgTpNQN9qbzldl7hqCKBOvmXKD/bjyKzEh4ngo/GMut8XbUj+
         EXcg==
X-Forwarded-Encrypted: i=1; AL+hErF3t/tTEPxjInwGd4+ZXc4fUrhXPu947VE3QbkuamokCL0iWyKvuc8Oet4cYVgfyd61+es40ifXtpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWGb/T9Nt7DB8wAFUN/N1+Sustb2qj8jG4L0mFvE+M170el/wO
	0qsh1kqUp2LVtUqnQLHW0GSq5vZ4zzuAD7RpLHfnkb4C5B7ervMzLk5LB7tZEz+F9pWKHyyAMpb
	ETbQbTOg654Hcfu0Qf+1g+R5Bx/SEgOzQPbDOrUNqm1DU0n1b59da+FhByYoYrUs=
X-Gm-Gg: AZFdTZf1CgPcJacyRHV42arKuCy8cX++eJUMWLWaSKLk+2K/7VSTCE7bt/KP9lQQZHc
	r38IK8vKfOI62WrscCPtQijFi/seGFiBnBO7ECFZ0ysaFir2iR7Z3TvZk7yNbxKG1tL5OdR/Q37
	wBmv3VjUQIIQ/HAeE3AJw/ExbxZT5jU/SCiNZFt9WnvrVmy0UAFLdQSnO0KDrU7IAEPZqEy5wln
	IqNuxBQG8v4XyAVamvjICwsF17Qen7Zt/3uolhacUDvpYFORx7xi8xQxl4YupnFzMEqiU7CN+6J
	ZJCfc3MOCozLdU1UGPLVwF19X5Tyx6dZtvHI1Vbp3sa1ofuvZ6GMTtMVoCbk/yEDw8I0fwTx4sy
	kpFtLdJQALDzT/ruW7x0mUG6bCz3G0QYDQEPR7OXYscBd4VTHZ0R7hHtUksAG+2/aOeC/Z3XCNA
	==
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989347a91.32.1797341616163;
        Tue, 15 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989318a91.32.1797341615732;
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:32 +0530
Subject: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
Message-Id: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2844;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=GYUoBSNWMtxc4Yzaz4HS0TLJJ07zvTth2s55ke5lT70=;
 b=G77IJqFLrrShWFyVQe83z6H7rDO38CQFW9IQLnMwRlNhdT47TaNdNID75xIL5U4NFO7WVwVJI
 G5MmkU3y7YXBtKtY/8TbC7vf8rY5+BvbSz1Fs9vUqRjh2EoD3DmMRWM
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX54uks4r6zA+E
 6DqsgwfpxPyTqBs+YCGsGOn+Y51rw8gHMWqNSz0A08ZYUUyEJVQxvvsAiG+xb2gQ9UeWdNI6CeE
 0xgLdIENlA3tGboEHV2UYHYi9B7pBK4=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2141b1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=f3gVV5N0Pm5UnAVODiYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: l85cZTqcAMp6b9Bnek8rCoXAmbCeFj8T
X-Proofpoint-GUID: l85cZTqcAMp6b9Bnek8rCoXAmbCeFj8T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9C3KkW7f5YfW
 mhwCFISNZptYY6QLqQ3w3AxEC8yj2K5ZuQ26eIQEKLzUBUSq/pHXpZNG4l8/6Iemgk00vIHGSii
 Lk7xGmp0aGCEomZU52A4wTUT8wAvvqK/KVbIDbmByc/WN9DZ5gkas/ly5NUuXZ+1oNor30KG1Ug
 hNp42pm0mlBjEk+OeXnRhmijCWZN4sgx1ZAAomCMaYxLaBQTaDdx7qtlFlD6HSltjeEopa93bie
 fIb2X3nSBdUP2+/6of1eneux9kdL0FrEr8jH2Hfvbk6Jgm5byTHfCFgn0RDmlqruCVoUfBoO9SZ
 egdD6t+Ni4yX6KNruAzPUglTeN5uBTXceBp8SAMF/zwF8UudV8wQOAV3MKAVAHzMsLF7ZfqVetJ
 D36YZX5bd5HBCLmp/hjp9RZXkxFgTgdCks0HM8SjKC76utDPKxvF2IoIUcdw4WzHtUW+kfXAQEr
 RhWRuYbHM6nIanhfwcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

Add the A850 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 850.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..12013311ef88 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1401,6 +1401,91 @@ static const struct adreno_reglist_pipe a850_dyn_pwrup_reglist_regs[] = {
 };
 DECLARE_ADRENO_REGLIST_PIPE_LIST(a850_dyn_pwrup_reglist);
 
+/* Gen8_11_1 (A850) CLX/PLX/IFF configuration, ported from KGSL */
+static const struct a6xx_hfi_clx_table_v2_cmd a850_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 5, 0, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(30, 1, 1, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0xC,
+			.mit_time = 5,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x12,
+			.mit_time = 2000,
+			.curr_limit = 5000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 0,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 5000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1732,6 +1817,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.gbif_cx = a850_gbif,
 			.max_slices = 3,
 			.gmu_chipid = 0x80b0100,
+			.clx_tbl = &a850_clx_tbl,
+			.limits_tbl = &a850_limits,
 			.thinmem_config = 14,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },

-- 
2.55.0

