Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635271;
	b=0BDW0htqU49sn2MMeogaGBY3k+Vv2j9buD9tqfnvny0IcTiJo3WPbAG0kOEApdVxKhzz
	 OhZgoqGNdUeoTQklRigG4e6YseYXC9XrzTqdLFtElyoLKWmyGTU2ggLd8tCI/NKmR2n38
	 JKQgj1tChmx8ped2VEMRg0Kq8rHQYGXbC7UHbL7mUbA8dVh55dNrJ3HOG3VIyPOjm9qI1
	 7pm9avhB1S94nqNUSM4vukEOaSpViTi/7I5oz45Wcz7ctwqAweM24X2DUIrB7lzvqBVMT
	 XeqrJAAPkEy8OQVmQ+MT+612SCVYTP/Pyaw7TtsdoCO3DBm+WFjxANX7ewLXZ2sLXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
	b=D9bQi7tC304eFKwQF80f5AvKSYEbrVnve83Rs7GDP/MCZiHZk0C6pAQZNIndtTSIjSmJ
	 qHWYQ7nq7m46blMhaprZhR2RQBwegQED0afl4+kqdk07jY01WuywqkDbLdei0WUqb8619
	 0V258XiLsP3jny6A/iL7lLAH/Sa7zaXvtpIqK1CCk4wuScCTcC0of28g+mxjQ/BRVYiV0
	 cy68j4KcXdmIYt8Xi8vWGDgo9CbIlyA0l1G7Omqj9SUPY9psep8kiVSrmfNgFkFsbrx6H
	 d3TCV2U4nYGprdOqtmArmTAauddzM39iMG4rCRhWJKo7uV52Lufn8PysQUD3ntAGItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmdorfHD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb7+tvA0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4691606A33B
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4691606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hmdorfHD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb7+tvA0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQUKi2588402
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=; b=hmdorfHDuahlzm/X
	2ZVng2U0MyflRriD4WDIMS5pnb2UGUjlfmkExMLeV/4hYPchixjg8nV7gVOazU4v
	QQcYUxgieWPjy7ZE4DL2hbbmYBQvoO3Btjqaay8PnzUzP3kauuJFetVwA0i76UOY
	nrJ/Syzkl5pD+N3iFt+F/NHWll+Jo4VlzDBBcKltPhgmsBbfBZke6Lfz/PWsugty
	RCsHaGs2PT3fyuL8xhmH8QKLR6Ll/98qMcI9ZiFAiLDnLQUKIuanRk/vEX4HWaFp
	YL3TE/P98TZL3kpJfD+dr4K4+yZO+Jk/6HVamzpckBzgLSReHTnad1nlY6wQalB6
	jPF9XQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3t90q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:50 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so43090161cf.3
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635269; x=1798240069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
        b=eb7+tvA0E5dVnHtSzp2J5hv+FirfwA71e5ZCUjnm+L0Hwbtun/TJmrfTFm08of52qO
         R6vtB1vBhgXu0cVmDD0lL6oWU+jL3qr9adN6W2yroDTf7PWXDmd1FUT3VaZczjZVGz/r
         huSI7OcoqTtWsjqPuTSHpEQFpDsw6SPF9r/OClr4NyrthEtyg9zPg0XocYXCQNIZ/l7S
         4ddDezY8hMDRH7jGT4tFpfc5Q/yGs6RtZ5JMqM7jKkwC8zqdvkBvv3P+V+WROpxrOXgD
         zqrHqy4GXKuTKQNCrg02rsYaBZHkjtxC2QTb59wInAtmTeI8j/uxuMPldqZd+RxnXrUa
         NFlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635269; x=1798240069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1Z1nPRjjSKr00BhsmQO43PEuzTgxCmwwilDy2jE9Gw=;
        b=yOZKuRpChvqqEuNm4dXVJt8Fzhd2rL/SrCSjE9We4SEY6kiCGBgU2v8RUqjr+zLNxu
         rQFJArMOTlEJL82S8lCykv79axDMIf2nhtW5ODtCy3mqgEbB2fQwKY6VmnQLlEjXoaoJ
         HSvWV01tRT3dANDwgEsjVpkvmBdjOTCeeacikWPvrD9UPxRTCnSOT7lsByP3e+Qe5MBa
         uVTOGEl85TA8LNRK3z8f2KYEvSbuz99iZ3VIM4e32zdXkyEDNDRPkkqjNofrOjLTqZcK
         28tfmDFvEua2LfCJ4c/aDCFwCFgBdhC8ZddhTzpkqfa7gM04wTfuKg+ccYq9kvvdFH3/
         6caw==
X-Forwarded-Encrypted: i=1; AL+hErEzSeC8yK2rSG1erZrBLVH7dob40ZFE814kliT0APgyWLffkj7Uv0aV0NcWujsO6fpBWuzPUyD5+gY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCNicMXupkZUhoeL14Rb7F4aFmx2/n7k+72awZnZaHHlTTE4Sp
	jKt/8k/Qhw2ZjNoqj8QvIHAlY5SzXeJgsMK5PY1P77WA3KcxpVKFZARpRFJJwGQHwkCJaOsnwKD
	ukwdBQuG5t0UgAorQV0jKnr/q4QxFpyMyRCMiYp6RIOS9O343uizs04zccDQU6ag=
X-Gm-Gg: AZFdTZfoGl9AfMFyg5DgPyf7lBTYO6r10tSZ6KeKIHQm9L7ARzM+MgwOQIB+scfOS/r
	pkSKNUWiR76MVjqmmezMqVI06vy2xjOpWmQmnw/n57HpqJ0yl963/NJy7WbEhGGWqJcRcNS0wqA
	hFvhU8ExZ+HUwMxlaCwTjBcIbwaogjH6BuGxAgRBEL1J7GBN8jaXA7n9hk81iB3Tai0v1EhI9zA
	AV9gmJwSTo6IiSHkpNLORE8mQzkjKgNynztOzN+oXa0WGolJmauscqYz++XQHOtqhCXkUDKRpWO
	l4ifvJxD0gOVW5Ez0bgy7YNFHDLC5FWcPDPB6PmbtEJznbJa66Ufq2RMa9vyk4Ucqa+GLjOuvPz
	d8yCxvpJJ0nPfHBG9Nk3adeifsK5D/nXJzx9RbFOCrb8N2zdYJaBzbYBYdOlBRbMPSq176wD9/0
	j44EewPYUzzIXUx0PhIIcnALeI5DWSRKdIqk5ieCORCn+u3tssI+Mkh2gDpyxG+Qjy0arbLFCA
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id d75a77b69052e-5606a51ad33mr745031cf.42.1797635269182;
        Fri, 18 Dec 2026 15:07:49 -0800 (PST)
X-Received: by 2002:ac8:46d2:0:b0:560:3093:d7b with SMTP id d75a77b69052e-5606a51ad33mr744261cf.42.1797635268496;
        Fri, 18 Dec 2026 15:07:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:25 +0200
Subject: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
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
Message-Id: <20261219-cpr3-gfx-v16-41-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6794;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QisbfguSU9okE8ptZpCvRjV4D0szoIqQRWMZNcADVto=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHpOHp96td9qeuGPzy71/ngTJ/E5wvXhv6yY5ndXn+
 yQ3rxfP62Q0ZmFg5GKQFVNk8SlomRqzKTnsw46p9TCDWJlApjBwcQrARBrOsP8zfpDpblJ8/bXO
 oaj+izs/SnXF+cYlql2ewDF7xptco9Nv9itObqn9G7vCw9G5669Kq9otlVhll8mRuae6V9g5/42
 pqa4PYwjhl7Q10zUQ+Jz/ZnkeT2X/8l07xaUKD3g2dqwq+Wg3b6N1SnOw3vX3gQW3OeZ+NHxaZf
 84iPVP2MWJjhrLS4QOTDJu8nrb8uNoG0NMnWxPTcN5Htf4rS8Sk5Y3v1aUrjTr6zJZmriGU7NyS
 WZ+h9WJFK4JvcGeSp69bWZeNhNWhKdVb3UJPTW3PUbs0CXT5/Iey15/VLKxsqhk8nw/e4/vN82V
 os01/O9X/9h1/+/ZqaX/xVfMtDd2n1izycB61s4znKovAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: sD2onIgN3k0loxLtSdnkMvbRvw4IJtfO
X-Proofpoint-GUID: sD2onIgN3k0loxLtSdnkMvbRvw4IJtfO
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25bcc6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Mujjh0LLWPmugvqZsaEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2vobEEaQd8q+
 kRsx1I0E9IktJaB3DmddAMDVBK5CA4hVqOyiDjsRjAuCY4mxpxm9dV/Pbsa2sHTefJhs3eZ9p9Q
 8G9tdpjc+v/BoUnN8cYV3vnFPMc/+z/2GpFn/HXBmSfz2KSwVxhFqVeHmqzBN0Es8jiRCH73B52
 8JgcnyrCT7upnJCjtPtrl5/MVyeMTMOMomM9tscGL6hNNXemDoEx9u5q2cPxjZ7OuCX+PA8YSB0
 VsZgcD1e785bUI0D+XeAne/0/DoxL0LnjK5C5TBri6QUc6hCvttJq63hkCh3lrL15LC2VnVp7RR
 uXr6iNROtr9w84O4KonTFiOxbh7wUk3pgBWsxDoY/xoIf77GPqiH05U4q2bu0hHEQ1Kg50eH/yo
 IQ3AbH7Iak4NOYFoArfNyvVH3oiZiRL9jk6AkyJiwgTIe7+xAkw4bZCaCSj7hqIf3EfN5Y16tKC
 JDL9NN/d88CfRDHjURA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwaJi3x6LjuGu
 wR89zpetweuQOII0ju9asgs0pOOO2GXUN4k83+Q6JvHhU/P4CI9zz5Kxaw6DKYvioOMylTdJa8+
 7DfyD3GMpn3PdxR+1sUJSZPCy0HqNf4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On SDM630 and SDM660 the GPU has no separate rail. It runs from
VDD_CX, and at the lowest GPU levels its memories need the low-voltage
accelerator setting. The vendor kernel switches this setting from the
GFX CPR driver around each voltage change. With the GPU voting CX
directly, nothing switches it.

Add a driver for the GFX CPR4 controller: a power domain whose parent
is CX. Its performance levels require CX levels through the OPP table,
and on the way it switches the selector bit in the TCSR. genpd raises
the parent before calling the child when the level goes up, and lowers
it after the child when the level goes down, which is the order the
setting needs. A dropped vote leaves the setting alone, since nothing
runs from the rail then. The controller itself is not touched, because
the vendor kernel runs it open loop while the GPU runs from the head
switch.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |  16 +++++
 drivers/pmdomain/qcom/Makefile   |   1 +
 drivers/pmdomain/qcom/cpr4-gfx.c | 136 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 153 insertions(+)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index a2b6d8ba24d5..da1669f05725 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -39,6 +39,22 @@ config QCOM_CPR3_GFX
 	  in step with it, and lowers it further in closed loop when the
 	  controller clocks and interrupt are described.
 
+config QCOM_CPR4_GFX
+	tristate "Qualcomm Core Power Reduction v4 (GFX) driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM
+	default SDM_GPUCC_660
+	select MFD_SYSCON
+	select PM_GENERIC_DOMAINS
+	select PM_GENERIC_DOMAINS_OF
+	select PM_OPP
+	help
+	  Say Y here to enable support for the CPR4 driver for the GPU power
+	  rail on SDM630/SDM660-family SoCs. There the GPU runs from VDD_CX
+	  and the GFX memories need a different accelerator setting at low
+	  and high voltage levels; the driver votes the level on VDD_CX and
+	  switches the setting around the voltage change.
+
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
 	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
diff --git a/drivers/pmdomain/qcom/Makefile b/drivers/pmdomain/qcom/Makefile
index 91a5576b1fde..7b0f5d38da09 100644
--- a/drivers/pmdomain/qcom/Makefile
+++ b/drivers/pmdomain/qcom/Makefile
@@ -3,5 +3,6 @@ obj-$(CONFIG_QCOM_CPR_COMMON)	+= cpr-common.o
 obj-$(CONFIG_QCOM_CPR)		+= cpr.o
 obj-$(CONFIG_QCOM_CPR3_GFX)	+= cpr3-gfx.o
 obj-$(CONFIG_QCOM_CPRH)		+= cprh.o
+obj-$(CONFIG_QCOM_CPR4_GFX)	+= cpr4-gfx.o
 obj-$(CONFIG_QCOM_RPMPD)	+= rpmpd.o
 obj-$(CONFIG_QCOM_RPMHPD)	+= rpmhpd.o
diff --git a/drivers/pmdomain/qcom/cpr4-gfx.c b/drivers/pmdomain/qcom/cpr4-gfx.c
new file mode 100644
index 000000000000..b88c6538c683
--- /dev/null
+++ b/drivers/pmdomain/qcom/cpr4-gfx.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/mfd/syscon.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+
+#define GFX_MEM_ACC_SEL_LOW_VOLTAGE	BIT(0)
+
+/**
+ * struct gfx_mem_acc_desc - SoC specific memory accelerator settings
+ * @reg:         offset of the selector in the TCSR
+ * @low_voltage: per performance state, starting from 1: whether the GFX
+ *               memories need the low voltage setting
+ * @num_levels:  number of entries in @low_voltage
+ */
+struct gfx_mem_acc_desc {
+	unsigned int reg;
+	const bool *low_voltage;
+	unsigned int num_levels;
+};
+
+struct gfx_mem_acc {
+	struct generic_pm_domain pd;
+	struct regmap *tcsr;
+	const struct gfx_mem_acc_desc *desc;
+};
+
+static int gfx_mem_acc_set_performance_state(struct generic_pm_domain *pd,
+					     unsigned int state)
+{
+	struct gfx_mem_acc *acc = container_of(pd, struct gfx_mem_acc, pd);
+
+	/* Nothing runs from the rail without a vote, keep the last setting */
+	if (!state)
+		return 0;
+
+	if (state > acc->desc->num_levels)
+		return -EINVAL;
+
+	return regmap_assign_bits(acc->tcsr, acc->desc->reg,
+				  GFX_MEM_ACC_SEL_LOW_VOLTAGE,
+				  acc->desc->low_voltage[state - 1]);
+}
+
+static int gfx_mem_acc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct gfx_mem_acc *acc;
+	int ret;
+
+	/* The rail is the parent domain, the levels are voted on it */
+	if (!dev->pm_domain)
+		return dev_err_probe(dev, -ENODEV, "no parent power domain\n");
+
+	acc = devm_kzalloc(dev, sizeof(*acc), GFP_KERNEL);
+	if (!acc)
+		return -ENOMEM;
+
+	acc->desc = of_device_get_match_data(dev);
+	if (!acc->desc)
+		return -EINVAL;
+
+	acc->tcsr = syscon_regmap_lookup_by_phandle(dev->of_node, "acc-syscon");
+	if (IS_ERR(acc->tcsr))
+		return dev_err_probe(dev, PTR_ERR(acc->tcsr),
+				     "failed to get the TCSR regmap\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	acc->pd.name = dev_name(dev);
+	acc->pd.set_performance_state = gfx_mem_acc_set_performance_state;
+
+	ret = pm_genpd_init(&acc->pd, NULL, true);
+	if (ret)
+		return ret;
+
+	ret = pm_genpd_add_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+	if (ret)
+		goto err_remove_genpd;
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &acc->pd);
+	if (ret)
+		goto err_remove_subdomain;
+
+	return 0;
+
+err_remove_subdomain:
+	pm_genpd_remove_subdomain(pd_to_genpd(dev->pm_domain), &acc->pd);
+err_remove_genpd:
+	pm_genpd_remove(&acc->pd);
+
+	return ret;
+}
+
+static const bool sdm630_gfx_mem_acc_low_voltage[] = {
+	true, true, true, false, false, false, false,
+};
+
+static const struct gfx_mem_acc_desc sdm630_gfx_mem_acc = {
+	.reg = 0xf004,
+	.low_voltage = sdm630_gfx_mem_acc_low_voltage,
+	.num_levels = ARRAY_SIZE(sdm630_gfx_mem_acc_low_voltage),
+};
+
+static const struct of_device_id gfx_mem_acc_match[] = {
+	{ .compatible = "qcom,sdm630-cpr4-gfx", .data = &sdm630_gfx_mem_acc },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, gfx_mem_acc_match);
+
+static struct platform_driver gfx_mem_acc_driver = {
+	.probe = gfx_mem_acc_probe,
+	.driver = {
+		.name = "qcom-cpr4-gfx",
+		.of_match_table = gfx_mem_acc_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init gfx_mem_acc_init(void)
+{
+	return platform_driver_register(&gfx_mem_acc_driver);
+}
+module_init(gfx_mem_acc_init);
+
+MODULE_DESCRIPTION("SDM630/SDM660 GFX Core Power Reduction (CPR4) driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

