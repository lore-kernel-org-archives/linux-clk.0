Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635245;
	b=4gnKo3BFjnGLZUJc+3tbZsQBv35zPHv7hk17G3mPBXzoKx5Atv+3V6mjDhvp4zzyeNBq
	 IpxqN24Stc6MQI2X0+/AAKQrLerccVMpTzHU0XySToa1XwYpF1vwtw4IM4wewkEv7lq27
	 bXEZ4i2eyXNDyoId1AwxzoZ9mgmuyH0C7Qzdftp3qJLzNvaJGQqoNfWKz2b0Fhi73KAZR
	 WqA8NGB58j6R8De73+dTdH2MvVG5IpSkkKMbJwtuHj9zh0dG53ZLJftwv3np7H61vTeUc
	 lQ/UHfhCWeOffGFPwXlVnHNP313lTf6qw8ISaQFFAxGqfye+Hp7aqC6ORCS3DzYkSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
	b=BEV6lgw2qNCP7SJRLaTx4b9SziM9mswFpVf+DsfgTR+YnZfKW907WPvGDQywkxJ78i66
	 5On+vGK6WN3ci9fFyX7NqlZlf9+apKkkFUqC0ErsCURgPuQMqEKMcBy7VOX5MLgrByR/8
	 1YJbXB5VfhgbBREkzNlsP3LBpuWM4jM9JoR1fxlM95UnLXglhYrT9zwAlkWMcWCaqWvdY
	 RuhZGyXjQzT3LNM9spH4Yf7s0DRVPF0ceS2y1AbnGYrolIa+5nzM7x3to/yRyP3NgeL1S
	 jpZlKlepDOSMgS4eGQR/ihcvLwWVoLgXPi2iC/Qpqm9JsWM+iyK6/cGkPE+VpeOpN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3mS1Acu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGvNBI80;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF76606A6B7
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF76606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3mS1Acu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGvNBI80
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa7da1558196
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=; b=b3mS1Acu43Rya8os
	CVQhhxtRPB3GMT7LjOydIFlCeY2w0Vl3rx0S3LskIER+GMvGh+dVjbVGl4+OOOl/
	z/LRti86h0GlZXcZ96lxDpGRsXih8IkbMgcGTspJ7GJs7qiexlIkLd2diUfY/CBe
	2Kwc9SHkuE+QVPFT8SWPOtgaPkiN+qHiEAXyGCLCSkGWaCLQ+FpGbu9JyNAzJcOw
	czINiPqTSr+eZ3Wjz0milMesP8BTNLXCxd18Cg5rYjprRkizyUrhS+AbHAW8phOn
	sg8P6+ezyEDCACqtxASp6rhbHhbM0o7icsqhU72WhNTFnLHNGZ4peIJjlVMcLtyK
	o17yeQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so519527685a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635239; x=1798240039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
        b=WGvNBI800vWXA/JTnT+DYb3WSZ9qf0QXczVg/+uTxXpsEJlihnUbJT8UYIAxm8YAW0
         cLq48pffvef/Tzo+F3juWv4L8lnGh923sJ3uPMYTNmUQ34CAzsTH1Qz68JKz0VCJqe8+
         sgl8wjlMn6luI4ns/8kDomSPZk+8IBjqXWCr6iSfj6B1SZAZQfShm3GQBz2jBcwjM3c0
         OVoVOv7brArKd2XZOta9Ah5pJOFDDL3SHibxcsK+UfIfLUjAHZRIo9n2J9WhMSsNZ+xD
         AI6iGDufKztyXdt+6IcEHdznr6D8ZiNdOIYM9mlY0/jNVgJzU9feRz9CPVXRH5zI+iN9
         EAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635239; x=1798240039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zG5neR1rKPlrsrEZx/wpILqAmaJlEDeo2+9bD3bCRWY=;
        b=w0fcvqlUwlBPHoc6XFjkSc0HXbVkKVFMbBn4CEXfEqW6LEOM/QYd7XTpgkYj3+Upmu
         ZgBrIvRdps+OXivNUeje46Qy2T5MM6RqadqURkOxFMeL1SFtWlv0+JacrP9+EAQzV8iY
         fymBmeS9WlxnA4jCQpjXkGq/LxNUhTcH+nt1wRpdlM17U1wPiYGKT7eYbOFIOyDSId/G
         jrem+wkaCWHaG4ofPhq3NwxX6SHFiv4oxay/YSQNoqz1V/DuFKWN3qKgUUvqPS19EqYn
         71IHvcuIEjvtP0YebJezKa4fsk+shQ2cGAp+kGPa4fqw7eg+gqvJsxMq+3LbBt3orTeb
         IMIA==
X-Forwarded-Encrypted: i=1; AL+hErFPdjTYtNmXp0zzWwnQ2zgclbiM4Fjm9MQRe2JKpioGYKhH2/qUAy21Cc8YxKdYaXRYJ38uyzMnC2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8x/+yzYW0bpIRnRwSb3n+Gfy5/l9Ci5QmZolyEbYQ9+xfKo7m
	Q6qdBq0L9barR+Ujfq3TQuNcONYOTYf7iGBYyM6RMZip9JDzrvdNwP3D9BDPbJ82dUxH94jovc2
	EctQBMKmlwIASP2Ng1ZiRoGTQaa/N9c+La7OjyCfbBGeRoo6FKQd4k8sglRzeLyg=
X-Gm-Gg: AZFdTZe2WgD8oIUSjMQx+c3EqJxj3LFkBWpEdiFLdKd+XLnI5koXa12iP5UyTVnzpHi
	/dydca3ioUCF1FaaNAKHU/WLDaBMaEYKPLCYSWCveYVp66tRtuVhd9Qp9EwP0rVGuZpKt4BMbfv
	Z1+HyTqGbsm3MBDBOipfsdUqjFkHtQOieADPMpkrop/M/DIEm4UOPr2sBlbklrVC+1JecGY65cV
	nulAh94ktfnptQ1MXfDJX+8HZhRSrL9Yo7i0FvaLlIHJk5Cr3uxXjq3Qk7L2znXYAg5i61MdVNM
	QdX3PeNi2AmHxc60YJkUAY0wAGbwrzis4ldL962Igsq6l++XNTZOlLWOyaXAzMKFqYyi8+14wN1
	MzT4YkkXuCQyFWvSl3ist8VxttOA7gN4rJ29kk9MRap96FA2TURBY0RxuvEIyEOqzZJdQfvubOI
	NuijU2drTvtLmJrxXhGNzd4ZqrsncOk5zXNF2K5V+k4pY7OsIl3QDRzxksNjDSaEoHYlqAX3Gj
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id af79cd13be357-951df8ffc26mr6993185a.25.1797635238490;
        Fri, 18 Dec 2026 15:07:18 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:949:78c0:e186 with SMTP id af79cd13be357-951df8ffc26mr6981785a.25.1797635237754;
        Fri, 18 Dec 2026 15:07:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:12 +0200
Subject: [PATCH v16 28/70] pmdomain: qcom: cpr-common: add the corner
 arithmetic helpers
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
Message-Id: <20261219-cpr3-gfx-v16-28-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3326;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zticVpQGdJzst9ob275a3FywiSUhkFo+/vwFYmI/iJo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwsK7eIXSmn0sUVqBq5GWQS0yYIdF5/TJGVN
 zFHfmbjBA6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LAAKCRCLPIo+Aiko
 1Vd3B/9o8dOYqdFgfhyctaRCUxbMHcuq0hH/Heye6eGbZhI6Rd/Wf0Hm27OcSsahxueqaz6Bfvl
 s7uvQAX8imPHY++G5oY3lL+eUxp6T7nXSbW4s0gw14kfb7OOaAQF5LE53PPYPemj1SdrhRD7Ebr
 Rgu2n0cSaD0siG/wmBEnu9kBinxhhYdZDfW2+z7sW/LY1nCn7vEd6bdRblNQKputF+aXb0tNQwS
 ZOd5gDQBieHO1YA8KfHtyF5F7qOj9IUUJoAWSkREgjkWjIwLxu23up6m6kxAdkKqGCnLboLQ09T
 kEVwHQ8XKsmDLsWbuDhZ4tF6vKyBfSnb9LhYeL0yUnJ8tqH1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXw2Wo0c14QglQ
 bacswoxFa8qaZ9+yOUFdm55nKjA7WfcpOBc3/j7gWukIeCq63bDEnuyJ39fP/ckZHvNMlPDHP+1
 shfQfnim/44Q2xeRVnaLLt+jrFwXXjo=
X-Proofpoint-GUID: dRQkSGvzk8zR8RKcV4GcuUotE-RWdPvE
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bca7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=yo6mcdM96ceB36MrDvgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwQRrCdSgK7m4
 FeAsz75VMWq4VosGhtEaqxjgfU2t5e7HNuU2TwGKTNzo2410QpERceKYY8jOc/BlA13TITI81zU
 /KjYR3v/TJJuZxsb4D8pj1mJK1e5igVipBQ9tz7FQdqMMJzECseQIbUTFg7YblvLUxTlZrJg/Mu
 DWX1abVo6exkDWi0j6SI9OAu0ktqxFfHdyZAfQG5Ou4b01AFmNTnTHhevwUcQkNMflN7TuFYRzq
 pprH/4STuk5FecIHD9MtLPtg+wULyWMo67nbjtWWstz73p09EaunhcBHS3kCEFQzXhMa+R3ABvB
 oXEesujFMM+Gaq+ctPFRmLLUAu6pkQC2NeiTyTYGdAUVLSsLsXMgxZkf+MxCknzu/0eTkChKrV6
 tVzXtfJXDPZcvVewwtFPih7aUEBfXsKNSsj5T4MPXMt/MEXnkk4XoBH9o92vEcChfcEtR73IrZV
 WGrrPDc6pLNxVM/OxVw==
X-Proofpoint-ORIG-GUID: dRQkSGvzk8zR8RKcV4GcuUotE-RWdPvE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPRh, GFX CPR3 and CPU CPR3 drivers that follow all interpolate
linearly between fuse corners the way the vendor drivers do, adjust the
target quotients for a voltage change and decode the sign-magnitude
fused voltages, which cpr_read_fuse_uV() so far did inline.

Add these as inline helpers to the common header, and decode the fused
voltage in cpr_read_fuse_uV() with the helper.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +---------
 drivers/pmdomain/qcom/cpr-common.h | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index ab29aec1b1e1..7bb5457683dc 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -52,7 +52,6 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
-	int steps, uV;
 	u32 bits = 0;
 	int ret;
 
@@ -60,15 +59,8 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	if (ret)
 		return ret;
 
-	steps = bits & ~BIT(init_v_width - 1);
-	/* Not two's complement.. instead highest bit is sign bit */
-	if (bits & BIT(init_v_width - 1))
-		steps = -steps;
-
-	uV = ref_uV + steps * step_size_uV;
-
 	/* Apply open-loop fixed adjustments to fused values */
-	return uV + adj;
+	return cpr_fused_uV(bits, init_v_width, step_size_uV, ref_uV) + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 1f4268b8baf6..575d4409e89e 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -1,6 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
+#include <linux/math64.h>
 #include <linux/platform_device.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -111,3 +113,34 @@ int cpr_interpolate(const struct corner *corner, int step_volt,
 		    const struct fuse_corner_data *fdata);
 int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 			       struct fuse_corner *f);
+
+/*
+ * Voltage of a fuse holding a sign-magnitude number of steps from the
+ * reference voltage: the highest of its @width bits is the sign.
+ */
+static inline int cpr_fused_uV(u32 fuse, int width, int step_uV, int ref_uV)
+{
+	int steps = fuse & (BIT(width - 1) - 1);
+
+	if (fuse & BIT(width - 1))
+		steps = -steps;
+
+	return ref_uV + steps * step_uV;
+}
+
+/* Interpolate at @f between two set points, like the vendor drivers do */
+static inline int cpr_interpolate_linear(u64 f_low, int y_low, u64 f_high,
+					 int y_high, u64 f)
+{
+	if (f_low >= f_high || y_low > y_high || f < f_low || f > f_high)
+		return y_high;
+
+	return y_high - (int)div64_u64((u64)(y_high - y_low) * (f_high - f),
+				       f_high - f_low);
+}
+
+/* Quotient change resulting from @uV with an RO scaling @ro_scale per V */
+static inline int cpr_quot_adjustment(int ro_scale, int uV)
+{
+	return div_s64((s64)ro_scale * uV, 1000000);
+}

-- 
2.47.3

