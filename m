Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635278;
	b=lrnnmTErt35tLLgFOOMr5NCd8H2rJyyv2JDrElGz6SF+BQ+7GayGGHCQ4mqlZvJjYNDn
	 KqDGYFluP6niFTZpfFytIL2GyWtCRXUeQZtV3LlrfChnWEWDbz+tI4YBmHLNkkwAO4uzE
	 fiYbgATxiuOahEtvfxXAaa3l/rye/GurS4d6JiKxmkf71fhw7GOBNS15s7K0t8lhMH/ha
	 qxhnMnpDrcX/xORO/BDxaMWRLHMURSR6GjCa6CHmqPmEltvLxPkpEdlQarPjSZ8c6RxZX
	 fujtvon+H5/Nsn6VwRBfW3cIqPY+jt0ug/PahN66SB8Bwg78m1BgNoOKOGe5HgRpyyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=;
	b=Y0SDwa1o4dcEgTfx2W8gaOJ5zEIMhNe36uluQVO6mIaaaHv7fNbUs2HHYP7Pntagu6Nm
	 BRH6EDz50nJmgag/m5XPdmbraEVup5QI/5QPmH2bXeogw0nAEyUGaKfImC1iQhR5wBtUF
	 CQ1Bsz/1/l7T4xNY9Wwmnd3VdTI1iOPb+CkBlshv82OWnuWK0ZELyidJanVehKPVeF1p4
	 BMJY6lEmMgRokbFQkdZToiIjyZ2UEpUMAwSveM8uTHeRl2+/eEqI/lI2yoY8ctlIfXZyI
	 i1TYxH/4VY/VT5WULOXunwBrz2foyJ0VyZn/vU5r6QBUpnlWlNrNxEX3awI1oxDd99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kd+/0O4j";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kvd7jEcH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BBF60A6F53
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BBF60A6F53
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd+/0O4j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kvd7jEcH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQgg1332115
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=; b=kd+/0O4jBMdq4ApC
	UD1h3reoegfFmB5ZPBMdC9fMu9wpRitcJABhUgOIc4QSPUg/HYqjJ0TcRrcbNTpa
	jawJ12FOL4BGd6GE+R2tPk55vLfLJ0FBqo31W8OoWqPzou1m6e+R3mFW6iViX0cJ
	rOQoDye+KniK5AS28eKZBLJJumUDRk6jqJjKbaXrE9LTaBI2Di+qsedfQYTAGD7K
	u42KN9qxYqUjGwQm4Dmc4QrRklcCgEvHVRywKVQyKh9Et2nqIaCRzq3rtt8/D4l8
	tTQc121F0JemQEA3KNIgMXctVYmlnWHaAh3OhuhXbJcbo2/0G8UoMJl06KBhAF7s
	4bAj4Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:07:56 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9493e89d4f9so420372085a.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635276; x=1798240076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=;
        b=Kvd7jEcH9OxE2Zl+ATZlouNpgnMo7oPrOCsJhpNnJ7/YPrtzlVcTe7AoRmMquH1Uh+
         rro5EbWOGBGpVpfo6bu0CUl5Lvtbj6P6tiG+8BdkttvnUIhNudx8DubLwx2zhMU0NWSp
         hrcdaONQoncP4mNChvwE9p1/tr/4oEBYlVIlBLd53Q77x9xn6vid6u1TtpgRxncGHCBJ
         DGkpQ9ljSCv82YS8j5Pt95Viw1M5xH37k5jH4ANn62tFWAS9xznvYA33ti8Mb+564llu
         Hk9J7lUvkgVT+m1XOlc+BqoQ/nQ+/S85jh6rjqGh2WEWancbevzoFDQ2zI0G+KzwSI6K
         Binw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635276; x=1798240076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Q5CSvxon5IBiW74iMMAgJam4hFEr75U2ZKvGgxhUwA=;
        b=cf68jCwP49gbWzOvkUgnBpR7Wh/wfhBSELP1XwC57zE4lXPAd4lLYZ877jO0TGlp/i
         oOQcUKTJZPTDTThtTp4KEBxFKQ1Ofb0fc6aN1qRYM82u/fJqh06AT4Eq42/dkC4NEoWg
         p2TcwrJ/2DSgfmWdlsjJZdlRZhNvqNNsK7UNbV7PC5hFqOBwpjYRM07yVFFt/CmQpr3e
         HTLDh4rxI31cG4tx02jAhIYSYqGIxMPh05xW/mRQJj7hII2T9XxBn+ZqHAfdDxLa3+hp
         aBoeQb9iIG/aZh6IwKgpyN25EBVTlzvTx28p+JXel0Xym0Fnjk9v97zu15AK2iTin2Lx
         qXgg==
X-Forwarded-Encrypted: i=1; AL+hErHFB8v7fRcJB1vz+rhPxB/LRyxLBODiviNZoEg2ndtUsIDXlfK1ndMmh7fMDEy98vtvlMDrh9mN3SI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmjtTTmJlYGv/+Pjr3IwoB271zM08FwAavaVFsNb8QbrNBdGVm
	6tcxRp7TZ7a/lt/f9mdefvg5xYNaIThwnQSAQekVS1jiy9O3M+uVjNEqWq6MdFuE4rkLnZByY1C
	WDa8w10h6BNycNbjvsI+FT8hlvSxAoCup/gSPm4jdK3oxrTBLpDE8zcXB2j2OTOo=
X-Gm-Gg: AZFdTZdU1+pGSJyKG+cqFmgfUdngWQ4vWvlXtIYrEMPY8dAeIHY64xEaIGo3gLaAyp7
	FQb9zjsPlpTmYF7lRrRSXERPL8f8ajloKEHA1FULi2JOUafMQ9Tf8X1X4KVNBHv8WBrvFKGA2+h
	LtNNO0TW9KZijWVWz2wOt9nRtJU5nge6yG4sfpOfO1ZC76/F3H5MNYt+T8U0rsXqcAoVkSsxOhb
	kfnTildfgmDpnepEIL7hGIyMOchpbsbgFNkKG8TIkOGMJZ10CFhLY6f+/AxTifkAeRgpe+B1Bo4
	lqhga2TnTH7lanEOJ5UhuqHCVED2WZ7QDSxlIUYxPnTG/jJ5WavCprDFtagYNTdR+eEPqFG0Ktl
	T18N+FUDd/lksswnfgpkeYwsYe1TFRb1UubyVDBw9/pyXpuLBxS3ww3+OWDS6JZk6gfRrbYdaAW
	gCngGGBG+BxD8kz33vRo5TPPUWdiOmg+Q65Z9yqfn81spWzi6r8X3YEIQdGZqtJ+DDpnlQg5yA
X-Received: by 2002:a05:620a:410f:b0:949:70ec:7e9d with SMTP id af79cd13be357-951dd5b8471mr10460185a.14.1797635275977;
        Fri, 18 Dec 2026 15:07:55 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:949:70ec:7e9d with SMTP id af79cd13be357-951dd5b8471mr10449585a.14.1797635275225;
        Fri, 18 Dec 2026 15:07:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:28 +0200
Subject: [PATCH v16 44/70] pmdomain: qcom: cpr3-cpu: add MSM8996Pro support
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
Message-Id: <20261219-cpr3-gfx-v16-44-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15728;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PZgFvzPb7hHz7StzQeKmfgBenUiYXB9FcNnDQQhWSNc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw2gbyqcGf1lj2MyknBNMLfX2p0FhFzHsUxr
 JRJWTVkVjaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NgAKCRCLPIo+Aiko
 1fW2B/9+rCm+6GTt+10OBWBeJGWpYK7ojpAjIvGxzYNuFE+IZgGJsNnZ4nnDv5JCg3BkJbehEHg
 aCMgsFWk0XOA7JPOMR2jDz6xHOWY7LkwbzoHPhbkkq9gArqoS+BXb8UxPXCXa20pd4lZovTOSiE
 Bg3hdSRd1E+uI4kEm7carOs5fC6IguRuLHYtRCWooPkby52uGtAR2aY8NWhpCigafgZarU0SZqX
 f4xt7PtPRYWrTTGLFU+is4GITbT4P/HNILt9Vd1PeBuNMcNzW2rHO5G96gFIDUtD8Bp2eZSlYRy
 tvv8rOls9h/UzpwmDCHINfdHX77YWv1KjbDXAOt36oxDECOn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: t65Vk3i65F79nbv-ivjbpLLkxvPfbJ7l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4xDhHBq3fVC/
 h8bgiUHBiuDOUeKVrrgbjLawfaZ7MGyj1uibG1Gl2Q6D3UEWIMSD2T3ORsRBDZ0a3AIa4JIrcsG
 2wgSYrn/XGfOfjKNoyjgqxhvU9A0Ebc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4doH9yYBqt3/
 qhU4BWIitmAklk1r4VOn0RnbERVfVQwbVGPLZTE3ApIeZNG+EgFs/vFMrBIH8FyC6HqgjY1Uydl
 SOiQ0rLKKrg1NOAmQM/IUnMqM3JCVeDMY2NSVpijkRLe5C1qEJF0+q2M/Ej1ua2FE0BGQsTNtMj
 VNlH4DNwhVVzkUJGdDlw+L71HFa3DAp2n0ikljEfzTgWuyCx+Aw9H61LVkhyPiAC2mYTQ5aJXZ8
 gccGP02dMcqfbamdcQsrWWoYfKG+3eOjpWcHMaAxnqhPKa/QfuR77TgvPa7GcXBlExcG1777+MR
 jbbDJ2q0NGtKSaJ0bm3EkEyn4YRploUewjH/JmzZSKs67pWGvxXKueEr1z9aCRadYoyFOvw2XFi
 b7ZgXmD44XDGCUjV2SeqLcKTSIyNNW4OGuvb/blSPAMuaD5LRq9RmDIp4vysAq5NAXYGSXrR3df
 2MsXYOnxLw5NGeLigyQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bccc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=PSwq0UhAOTzPf2fhNRwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: t65Vk3i65F79nbv-ivjbpLLkxvPfbJ7l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The CPU rail of MSM8996Pro stays at the voltage the bootloader left, as
the CPU CPR3 driver only knows the MSM8996 tables.

Add the Pro ones, from the vendor driver. Apart from the tables, Pro
differs in a few ways:

 - the MinSVS fuse corner spans more corners from fusing revision 2 on;
 - the TURBO fmax corner of the power cluster is not an operating point,
   and the top corner runs above it at a speed bin specific rate;
 - the CPU bus fabric has fused voltage offsets, from fusing revision 1
   on, which move both its open-loop voltages and its target quotients;
 - each cluster needs its own LDO headroom;
 - the TZ does not park and recalibrate the CPU clocks, the hardware
   recalibrates them after voltage changes once given the settling
   delays.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-cpu.c | 314 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 312 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-cpu.c b/drivers/pmdomain/qcom/cpr3-cpu.c
index af7799d58047..f27b66e925e4 100644
--- a/drivers/pmdomain/qcom/cpr3-cpu.c
+++ b/drivers/pmdomain/qcom/cpr3-cpu.c
@@ -43,6 +43,10 @@
 #define APCC_APM_SWITCH_TIMEOUT_US		10
 
 #define APCC_MEM_ACC				0xc0
+#define APCC_RECAL_CPR_DLY			0xc8
+#define APCC_RECAL_CPR_DLY_SETTING		0x00000000
+#define APCC_RECAL_VCTL_DLY			0xd0
+#define APCC_RECAL_VCTL_DLY_SETTING		0x800003ff
 
 #define QCOM_APCC_CLK_SMC			0xc4000020
 #define QCOM_APCC_CLK_ASSERT			0
@@ -52,6 +56,7 @@
 #define CPR3_CPU_NUM_FUSE_CORNERS		5
 #define CPR3_CPU_NUM_FUSE_REVS			8
 #define CPR3_CPU_NUM_SPEED_BINS			4
+#define CPR3_CPU_MAX_OFFSET_SEGMENTS		3
 
 #define CPR3_CPU_LIMITATION_UNSUPPORTED		2
 #define CPR3_CPU_LIMITATION_NO_CPR		3
@@ -121,6 +126,7 @@ struct cpr3_cpu_vadj {
  * @cluster:           index of the cluster in the APCC
  * @mem_acc_mask:      accelerator selector bits of the cluster memories
  * @mem_acc_low:       their value below the threshold
+ * @voltage_offset:    the fused voltage offsets apply to the domain
  */
 struct cpr3_cpu_domain_desc {
 	unsigned int thread;
@@ -142,6 +148,7 @@ struct cpr3_cpu_domain_desc {
 	unsigned int cluster;
 	u32 mem_acc_mask;
 	u32 mem_acc_low;
+	bool voltage_offset;
 };
 
 /**
@@ -184,6 +191,14 @@ struct cpr3_cpu_ldo_desc {
  * @mem_acc_low:        accelerator selector value below the threshold
  * @tz_clk_ctrl:        the CPU clocks must be parked by the TZ across APM
  *                      switches and recalibrated after voltage changes
+ * @hw_recal:           the hardware recalibrates the CPU clocks after voltage
+ *                      changes once given the settling delays
+ * @voltage_offset_bits: per fuse corner bit-widths of the segments of the
+ *                      fused voltage offset, least significant first, NULL
+ *                      for none
+ * @voltage_offset_min_rev: lowest fusing revision with voltage offsets
+ * @voltage_offset_step: voltage in uV per step of the fused voltage offsets
+ * @voltage_offset_width: bit-width of the fused voltage offsets
  * @ldo:                CPU cluster LDO parameters
  */
 struct cpr3_cpu_desc {
@@ -213,6 +228,11 @@ struct cpr3_cpu_desc {
 	u32 mem_acc_mask;
 	u32 mem_acc_low;
 	bool tz_clk_ctrl;
+	bool hw_recal;
+	const u8 (*voltage_offset_bits)[CPR3_CPU_MAX_OFFSET_SEGMENTS];
+	u32 voltage_offset_min_rev;
+	int voltage_offset_step;
+	int voltage_offset_width;
 	struct cpr3_cpu_ldo_desc ldo;
 };
 
@@ -275,6 +295,7 @@ struct cpr3_cpu_drv {
 	u32 fusing_rev;
 	u32 limitation;
 	u32 partial_binning;
+	int voltage_offset_uV[CPR3_CPU_NUM_FUSE_CORNERS];
 
 	struct cpr3_cpu_thread *threads;
 	struct cpr3_cpu_domain *domains;
@@ -762,6 +783,10 @@ static void cpr3_cpu_corner_voltages(struct cpr3_cpu_domain *dom,
 					  cpr3_cpu_ref_uV(drv, i)) +
 			     ddesc->oloop_fuse_adjust[drv->fusing_rev][i];
 
+	if (ddesc->voltage_offset)
+		for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
+			fuse_uV[i] += drv->voltage_offset_uV[i];
+
 	fuse_uV[CPR3_CPU_FC_LOWSVS] = fuse_uV[CPR3_CPU_FC_SVS];
 	for (i = 1; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
 		fuse_uV[i] = max(fuse_uV[i], fuse_uV[i - 1]);
@@ -828,15 +853,19 @@ static void cpr3_cpu_corner_quots(struct cpr3_cpu_domain *dom, const int *fmax,
 	const struct cpr3_cpu_desc *desc = drv->desc;
 	const struct cpr3_cpu_domain_desc *ddesc = dom->desc;
 	const struct cpr3_cpu_fuses *f = &drv->threads[ddesc->thread].fuses;
-	const int *adj = ddesc->cloop_fuse_adjust[drv->fusing_rev];
+	int adj[CPR3_CPU_NUM_FUSE_CORNERS];
 	int quot_low[CPR3_CPU_NUM_FUSE_CORNERS], quot_high[CPR3_CPU_NUM_FUSE_CORNERS];
 	int scale[CPR3_CPU_NUM_FUSE_CORNERS];
 	struct cpr3_cpu_corner *c = dom->corners;
 	unsigned int i, j, n = dom->num_corners;
 	int quot;
 
-	for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++)
+	for (i = 0; i < CPR3_CPU_NUM_FUSE_CORNERS; i++) {
 		scale[i] = desc->ro_scale[i][f->ro_sel[i]];
+		adj[i] = ddesc->cloop_fuse_adjust[drv->fusing_rev][i];
+		if (ddesc->voltage_offset)
+			adj[i] += drv->voltage_offset_uV[i];
+	}
 
 	quot_high[CPR3_CPU_FC_MINSVS] = f->quot[CPR3_CPU_FC_MINSVS] +
 		cpr_quot_adjustment(scale[CPR3_CPU_FC_MINSVS],
@@ -1395,6 +1424,52 @@ static int cpr3_cpu_read_fuses(struct cpr3_cpu_drv *drv, unsigned int tid,
 	return 0;
 }
 
+/*
+ * The voltage offsets are sign-magnitude numbers whose bits are scattered
+ * over several fuse rows.
+ */
+static int cpr3_cpu_read_voltage_offsets(struct cpr3_cpu_drv *drv)
+{
+	const struct cpr3_cpu_desc *desc = drv->desc;
+	unsigned int fc, i;
+	int ret;
+
+	if (!desc->voltage_offset_bits ||
+	    drv->fusing_rev < desc->voltage_offset_min_rev)
+		return 0;
+
+	for (fc = 0; fc < CPR3_CPU_NUM_FUSE_CORNERS; fc++) {
+		unsigned int shift = 0;
+		u32 val = 0;
+
+		for (i = 0; i < CPR3_CPU_MAX_OFFSET_SEGMENTS; i++) {
+			unsigned int bits = desc->voltage_offset_bits[fc][i];
+			char name[32];
+			u32 seg;
+
+			if (!bits)
+				break;
+
+			snprintf(name, sizeof(name), "cpr_voltage_offset%u_%u",
+				 fc + 1, i);
+			ret = nvmem_cell_read_variable_le_u32(drv->dev, name, &seg);
+			if (ret)
+				return ret;
+
+			val |= (seg & GENMASK(bits - 1, 0)) << shift;
+			shift += bits;
+		}
+
+		drv->voltage_offset_uV[fc] = cpr_fused_uV(val,
+							  desc->voltage_offset_width,
+							  desc->voltage_offset_step, 0);
+		dev_dbg(drv->dev, "fuse corner %u voltage offset %d uV\n", fc,
+			drv->voltage_offset_uV[fc]);
+	}
+
+	return 0;
+}
+
 static int cpr3_cpu_read_hw_state(struct cpr3_cpu_drv *drv)
 {
 	const struct cpr3_cpu_desc *desc = drv->desc;
@@ -1468,6 +1543,11 @@ static int cpr3_cpu_debug_state_show(struct seq_file *s, void *unused)
 	seq_printf(s, "speed bin %u, fusing rev %u, limitation %u, partial binning %u\n",
 		   drv->speed_bin, drv->fusing_rev, drv->limitation,
 		   drv->partial_binning);
+	if (drv->desc->voltage_offset_bits)
+		seq_printf(s, "voltage offsets %d %d %d %d %d uV\n",
+			   drv->voltage_offset_uV[0], drv->voltage_offset_uV[1],
+			   drv->voltage_offset_uV[2], drv->voltage_offset_uV[3],
+			   drv->voltage_offset_uV[4]);
 
 	for (t = 0; t < drv->desc->loop.num_threads; t++) {
 		const struct cpr3_cpu_fuses *f = &drv->threads[t].fuses;
@@ -1671,10 +1751,21 @@ static int cpr3_cpu_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	ret = cpr3_cpu_read_voltage_offsets(drv);
+	if (ret)
+		return ret;
+
 	ret = cpr3_cpu_read_hw_state(drv);
 	if (ret)
 		return ret;
 
+	if (desc->hw_recal) {
+		regmap_write(drv->apcc, APCC_RECAL_CPR_DLY,
+			     APCC_RECAL_CPR_DLY_SETTING);
+		regmap_write(drv->apcc, APCC_RECAL_VCTL_DLY,
+			     APCC_RECAL_VCTL_DLY_SETTING);
+	}
+
 	if (drv->limitation != CPR3_CPU_LIMITATION_NO_CPR) {
 		ret = cpr3_cpu_cl_init(pdev, drv, base);
 		if (ret)
@@ -1979,8 +2070,227 @@ static const struct cpr3_cpu_desc msm8996_cpu_desc = {
 	},
 };
 
+static const int msm8996pro_pwrcl_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, 0, 0, -25000, 0 },
+	{ }, { }, { }, { }, { }, { }, { },
+};
+
+static const int msm8996pro_pwrcl_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -55000, -25000,  -5000, -20000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+	{      0, -15000, -15000, -15000, -15000 },
+};
+
+static const int msm8996pro_perfcl_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, 0, 15000, -20000, 0 },
+	{ }, { }, { }, { }, { }, { }, { },
+};
+
+static const int msm8996pro_perfcl_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -55000, -20000,  15000, -15000, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+	{      0, -10000, -15000,      0, -10000 },
+};
+
+static const int msm8996pro_cbf_oloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -40000, 0, 0, -10000, -50000 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+	{      0, 0, 0,  15000,      0 },
+};
+
+static const int msm8996pro_cbf_cloop_fuse_adjust[][CPR3_CPU_NUM_FUSE_CORNERS] = {
+	{ -45000, -25000, 10000, -10000, -40000 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+	{ -15000, -10000,  5000,  20000,      0 },
+};
+
+/* The MinSVS fuse corner spans several corners from fusing revision 2 on */
+static const struct cpr3_cpu_fmax_map msm8996pro_pwrcl_fmax_maps[] = {
+	{
+		.bins = BIT(0) | BIT(1) | BIT(2),
+		.fmax = { 1, 6, 9, 14, 19 },
+		.turbo_hz = 1785600000,
+	}, {
+		.bins = BIT(0) | BIT(1) | BIT(2),
+		.min_rev = 2,
+		.fmax = { 3, 6, 9, 14, 19 },
+		.turbo_hz = 1785600000,
+	},
+};
+
+static const struct cpr3_cpu_fmax_map msm8996pro_perfcl_fmax_maps[] = {
+	{ .bins = BIT(0), .fmax = { 1, 7, 10, 15, 27 } },
+	{ .bins = BIT(0), .min_rev = 2, .fmax = { 4, 7, 10, 15, 27 } },
+	{
+		.bins = BIT(1) | BIT(2),
+		.fmax = { 1, 7, 10, 15, 25 },
+		.turbo_hz = 2150400000,
+	}, {
+		.bins = BIT(1) | BIT(2),
+		.min_rev = 2,
+		.fmax = { 4, 7, 10, 15, 25 },
+		.turbo_hz = 2150400000,
+	},
+};
+
+static const struct cpr3_cpu_fmax_map msm8996pro_cbf_fmax_maps[] = {
+	{ .bins = BIT(0) | BIT(1) | BIT(2), .fmax = { 1, 4, 7, 14, 19 } },
+};
+
+static const int msm8996pro_pwrcl_vadj[] = {
+	-15000, -15000, -15000, -15000, -15000, -15000, -15000, -15000,
+	-15000, -17000, -19000, -21000, -23000, -25000, -26000, -27000,
+	-27000, -28000, -30000,
+};
+
+/* The top corner is above the TURBO fmax, at a speed bin specific rate */
+static const struct cpr3_cpu_vadj msm8996pro_pwrcl_bin_vadj[] = {
+	{ .bins = BIT(0), .level = 20, .oloop = 120000, .cloop = 110000 },
+	{ .bins = BIT(1), .level = 20, .oloop = 70000, .cloop = 60000 },
+};
+
+static const int msm8996pro_perfcl_vadj[] = {
+	-15000, -15000, -15000, -15000, -15000, -15000, -15000, -15000,
+	-15000, -15000, -17000, -19000, -21000, -23000, -25000, -25000,
+	-26000, -26000, -27000, -27000, -28000, -28000, -29000, -29000,
+	-30000, -30000, -30000,
+};
+
+static const struct cpr3_cpu_domain_desc msm8996pro_cpu_domains[] = {
+	/* Power cluster */
+	{
+		.thread = 0,
+		.pd_bypass_mask = 0x07,
+		.max_corners = { 20, 20, 19 },
+		.fmax_maps = msm8996pro_pwrcl_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_pwrcl_fmax_maps),
+		.vadj = msm8996pro_pwrcl_vadj,
+		.num_vadj = ARRAY_SIZE(msm8996pro_pwrcl_vadj),
+		.bin_vadj = msm8996pro_pwrcl_bin_vadj,
+		.num_bin_vadj = ARRAY_SIZE(msm8996pro_pwrcl_bin_vadj),
+		.oloop_fuse_adjust = msm8996pro_pwrcl_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_pwrcl_cloop_fuse_adjust,
+		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
+		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
+		.ldo_supply = "pwrcl-ldo",
+		.ldo_min_headroom_uV = 80000,
+		.cluster = 0,
+		.mem_acc_mask = GENMASK(1, 0),
+		.mem_acc_low = 2,
+	},
+	/* Performance cluster */
+	{
+		.thread = 1,
+		.pd_bypass_mask = 0xe0,
+		.max_corners = { 27, 25, 25 },
+		.fmax_maps = msm8996pro_perfcl_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_perfcl_fmax_maps),
+		.vadj = msm8996pro_perfcl_vadj,
+		.num_vadj = ARRAY_SIZE(msm8996pro_perfcl_vadj),
+		.oloop_fuse_adjust = msm8996pro_perfcl_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_perfcl_cloop_fuse_adjust,
+		.oloop_min_diff = msm8996_cpu_oloop_min_diff,
+		.num_oloop_min_diff = ARRAY_SIZE(msm8996_cpu_oloop_min_diff),
+		.dynamic_floor_level = 1,
+		.ldo_supply = "perfcl-ldo",
+		.ldo_min_headroom_uV = 130000,
+		.cluster = 1,
+		.mem_acc_mask = GENMASK(3, 2),
+		.mem_acc_low = 2 << 2,
+	},
+	/* CPU bus fabric */
+	{
+		.thread = 0,
+		.pd_bypass_mask = 0x18,
+		.max_corners = { 19, 19, 19 },
+		.fmax_maps = msm8996pro_cbf_fmax_maps,
+		.num_fmax_maps = ARRAY_SIZE(msm8996pro_cbf_fmax_maps),
+		.oloop_fuse_adjust = msm8996pro_cbf_oloop_fuse_adjust,
+		.cloop_fuse_adjust = msm8996pro_cbf_cloop_fuse_adjust,
+		.voltage_offset = true,
+	},
+};
+
+static const u8 msm8996pro_voltage_offset_bits[][CPR3_CPU_MAX_OFFSET_SEGMENTS] = {
+	{ 3, 1 },
+	{ 2, 1, 1 },
+	{ 2, 2 },
+	{ 1, 3 },
+	{ 4 },
+};
+
+static const struct cpr3_cpu_desc msm8996pro_cpu_desc = {
+	.num_domains = ARRAY_SIZE(msm8996pro_cpu_domains),
+	.domains = msm8996pro_cpu_domains,
+	.num_speed_bins = 3,
+
+	.loop = {
+		.clock_rate = 19200000,
+		.sensor_time = 1000,
+		.loop_time = 5000000,
+		.up_down_delay = 3000,
+		.idle_clocks = 15,
+		.step_quot_min = 11,
+		.step_quot_max = 13,
+		.count_mode = CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN,
+		.count_repeat = 25,
+		.num_threads = ARRAY_SIZE(msm8996_cpu_threads),
+		.threads = msm8996_cpu_threads,
+	},
+	.clock_throttle = 0x20,
+
+	.init_voltage_step = 10000,
+	.init_voltage_width = 6,
+	.quot_offset_scale = 5,
+	.ref_uV = { 605000, 745000, 745000, 905000, 1140000 },
+	.ceiling_uV = { 670000, 670000, 745000, 905000, 1140000 },
+	.floor_uV = {
+		470000, 470000, 470000, 470000,
+		470000, 470000, 470000, 470000,
+	},
+	.range_uV = { 80000, 80000, 80000, 80000, 80000 },
+	.ro_scale = msm8996_cpu_ro_scale,
+
+	.vreg_step = 5000,
+	.apm_threshold_uV = 850000,
+	.mem_acc_threshold_uV = 700000,
+	.mem_acc_mask = GENMASK(4, 0),
+	.mem_acc_low = BIT(4) | (2 << 2) | 2,
+	.hw_recal = true,
+	.voltage_offset_bits = msm8996pro_voltage_offset_bits,
+	.voltage_offset_min_rev = 1,
+	.voltage_offset_step = 10000,
+	.voltage_offset_width = 4,
+	.ldo = {
+		.max_headroom_uV = 470000,
+		.min_uV = 545000,
+		.max_uV = 890000,
+	},
+};
+
 static const struct of_device_id cpr3_cpu_match_table[] = {
 	{ .compatible = "qcom,msm8996-cpr3-cpu", .data = &msm8996_cpu_desc },
+	{ .compatible = "qcom,msm8996pro-cpr3-cpu", .data = &msm8996pro_cpu_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cpr3_cpu_match_table);

-- 
2.47.3

