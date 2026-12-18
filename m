Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635160;
	b=hH2BjKWFOEal4fw3jNS32gY0CDUjxcP8P6ZkJr8yRFa/+5fICHhzuKEfBQqxArVHgMNb
	 ECgNIVyhxveNopy8174oUyl2J+Ny+0sHUmL0N4nIrpOpwjybpmLcYhpCKs2g2akzvcbpd
	 cgv9mlSEO4MJp54Wy9XCRlNFWFm8o3bnhdyZdYzy5z9crxEPPGlGJJCwqUBflpk1PqGUp
	 7WL8uqKW20ZBZbEtNiiFfxbK9Bvn0NthmRbwUbcuk6Or2p0Vn3GSJ1ig6mVldbG8FbenC
	 ua9seFs3iLFBz3EvTu43GC2osr82TpAIECkOGspQak5KBIxMF3EfrPzIJcHh7qs4WwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
	b=5ks7WECmw7axXR0B+6EW5TcHdNu8amTPkWIDzjL7yNYwWsv8DSxm/iJ32jO7Wp2drEjF
	 A4IAINal6MMln1ZoENXDrfM25iMMzmVJxaMTjHlRvsnSHHJ8rCcbgQbFY2pBM3VeoQDuP
	 bID3P3zBg0pOHrw3VgorAePPGupUsVoIn3JfXqqqCuOmY47TWETcUi/5pbQHCJejlgH57
	 zZ0P+ue9FPzhCS1k9x+6XbxJae3MPa12c859bc782dhmfu2q7ZzN0THgVVO43RW4QAKvx
	 Yei54Bk+FTv6rM5txwo2bOIvfRAuYD1DAdTqzXmiWJ+wePIN41EoQiawtU6Kk2s47LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6659F606A6A8
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6659F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa55b3540936
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
	/SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
	J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
	kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
	hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
	szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
	bQnM2w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9907de400a6so341565241.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635158; x=1798239958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=cZRrPyAj9UrTigaHAw+sJzDydRcY/ezy/CUkbq4OCGYsWUT/h0985tT7bcoT1kdhBK
         vSlD4tVZcSMq06jqU6WKfYwIkoC4Rb8PTiBQztc/JZoWO//D0zOsnqstyGcDWfimizlg
         lKHKjxhwgMlId5suIyirGCT4zxc4MwUcRpuxM617YQevG9dVvvy9ZlwmdOaIBEJKxaZE
         uHbxWuKYvpzi96YL5egsoRrTWYNtSX6d6tyZ5XxWgmuVeTU+VT8xXPPZ09o200Rso8N6
         HH6FFRpPrkxgsPRhVrKBaULyPeyg4rZUa52G4oIrhiSeTk68wnBCmcoeJkKVWVVa32N+
         JwNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635158; x=1798239958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=uo3lfTvWHV+S2717UjbCXarSzduircbpb166aarH3N5NQdO24kKlPjEVRJW8/uGkyO
         CNG4GMx9RIxuKSeIeZdRhEg9sCil+bVsESLHlTLANUo9/Tw+850EkHTbVk+o8KxKV6vY
         HQDDJW8tDTf0hwfIpmAppyeowJQSB2cXCXMBHv4Zy+a+yo9nZqEzyAoD3rSLk/yWibMR
         +sQBRQ2QkdMBcMVEusTBh5qRPn04+AR+I0NhBo08f0oPAmg9V+nvzewXHuBhS8Na/wuD
         YmlyRN6qh8ZJNqlSRltt0fjbJAYfC6vFUiuqjdwyZDDJg8a4rkQ4qjxJEiWYsoNpkr3Y
         KfMw==
X-Forwarded-Encrypted: i=1; AL+hErHHjG2nwF557zoREXlCOayGp55dR+9uQXHaKvDSpupyrGxWCBjEH5PcZnSTIyyoHdYFu6w7qr/78wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0RCnsQKk733yEe5krjmSq2X8vDB3bmCC+/nEmerXMStTYwyyz
	kharvXD7tsABhu1FMOUiczPzgtMqjhEXuEBMb7urLf5sFzGA2tUs7O56I8wW/rLb+2KmTy79aFI
	BObc6dtiJSJwm1usdxtu9yUtbGI0RqRJ6hhPG/U/i66oe0gs8wskc/1+8/M38Ad8=
X-Gm-Gg: AZFdTZfsr7E8+D+EWXrSfPZPpbcMmrza969bm6o3IvTDCL4kI0DAd2PPRQD8H+szRFX
	9x8gouh/g/+tm+3GH5VRMBzqtwBjXY4GNzH2ulJa2PbQgScYovFFnglbBy/ykZpnGuKsZdvJ9Ly
	8rj8h8qvN9MV/libDbrERF7njDzintvRuIDCP0/QPUtxvnLYZEjbfcnWR/NFZgyk7WdgP1yw5iB
	npek/OSGekW4RZzcSsEodviIc2ZePff52xvW4ef0sGoez1pruja17c+U7DZOulpli0kcTRWuNi2
	hNXf6ifnn8kuDbqzBVeN8+ww3aXNYdWibexXn9DpVyoM3CYplmolFTGkbK5W839ZuhELXnNEF6j
	oMHnmQr8stFNNiuKxLFCd3ExQaYYpKbWNWKQaWXeNlzp20a8k7UAwGQZagQQjLpvcvjUqgGbMCB
	aU5xJZhL5Jak+02r5VyS69LfqPIdmvK46gycs9kWFvYzODObmO2siN6cyvn8EjKdLsM84pDy1u
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56413137.13.1797635158420;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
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
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: hTmrq0loY28qHPSsdLm58LCAuWRpy2t8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+y55++GZYajd
 LdJarpxNMtWBSEuae1TukNjq10V/1VttRdVybUPLlRgqpG8r3cYrAhCNIeGc14X+UvfmNWxurrA
 AnYqcpr4TyJnZ13wUUe0XE1fzIHT/uxTdSDO7MJTqbTLO1VXbrLaj/wdxw55fcfpOs/qd5v4XSA
 kI9/+IMkwjid72IQ53lr9H2gc7rRuwOmrm96d2BFaCfjzkPY2WeuvVTjw0pZA/XhXW+zWGxaaBz
 rTphiffnyTIomrgDmcGGVCTw3zIIkmcpbn0UGMz4jYwAyPTRzxkcxpAdQCz3R5x7z01AuVgRsQZ
 YESq6NgQY00aB+fSfElZnXr8M1SGwIuLHJlGlYzto/OPP3JsHIA/bjUU7k3pwm+mS+jf7L3NvYh
 JWaqa87CA3IfUmnVcCxzr2c8yAEqg4rv+UJtotuz52TKBzHdgO3m4x4ThIZOZXOtlnAFnUwZowS
 Nr7Bp2kosp2rByAiy4g==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: hTmrq0loY28qHPSsdLm58LCAuWRpy2t8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/ChPgmQDqkTM
 NdP01obfPTj/+YRyy8oROpo7el97dsp/Y4AnmKyxFz448KQhlZJV7jQ5xDZlxO432wyuviOnXP+
 PXnyJEcSwp7UqQYGjEGR2BKKW0AY6FQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

