Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324435;
	b=Ul5Hw+Yy6WYfx2+PndKeOub+ukTAyEw6G7Rppw941MaBqxqQsUITowenpV+5kgwgLSLk
	 3AB42vd5K3IECXSlzM+DAgub9ouh03964P29mX6sFE8PG3feycWv/hjJLLi2xqJa8z7zH
	 NjMyS5LCK8h/dMlVd4aUzvqlsWSF7oY4U7wSFniFt7HMJAxwOhlO1D3xfonvy0lHLR/kb
	 gzpjYj7unOWuOykP3oyFGyprVpQbJqXun+MgI7QzCVTSbeT8CDGdS40Iu1R1C8NjEfrg5
	 3+TwLkQh3OHUsR8X357v/mk/uuwLlzSrc0MUqz9jMzr5rlZdgVpddKfLDnAJE0FCWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
	b=nreZsClzW586/yRWD1eUHx5A4C0hEdjpszLY8vVEGxmGFmnzGZeq0mGFRKVyKOzdsbQr
	 VV/SuDPrGFUoJfNQGmp5IZ/30+S78RbO+Q9bSYMksDj6xmYcgDCvDgfHRCboLTjs0K0r9
	 ygZGA+k79jy3Ad4mBlQgnWhwxsOX9md8mujuSa0qkMklD6Zy6W5MfC/irWy/p3bZWPNmR
	 LL5q+pwrgVaytjRT0tykP7EADxjMtIWsmAx25umv3HWz0wmpP55wwg2UarGAE4lg93HXE
	 yaXq28+YIMxNWcJpeSloR6z/9TLVyTaAA5Xf4eWZDE1vpPFXzxiG7PUFD6hpA2HIATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F64606A681
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F64606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckNV3917485
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=; b=aC7pK7H2Toy9xR4o
	TzMn6e0IidrfFIkw0LdslcNjYJmwU0mblimrvURwTpvXInxsrf/WC+LtgRH0Ovzc
	vjPUHRSp4nnyB6pQLNGNqw6UEANMgrReS7vLhL6iU4jfxujZOO/tlts6fjYBUiE0
	u2DyWM4Uu6DGZdSdHlgo5lg0iA8yei0EQFKvDj5Dr9cUq302lVy1UGUPkWFRPVr/
	Wt39HtsiPKR2myczHGGtgL2dqW/Yb7QoqqAXM7P3fLLHwXy9Ot7ReJ2jyv6XgjC9
	zi0NW5J8490n0VZ41FXqnzYHq+mtX4uPVsuQ15zR7znyk8O88mybWUlGrWDr4wpt
	poXHJQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr979-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 08:47:12 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921db6a9009so7742316d6.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 00:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324432; x=1797929232; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=H2rQ3eZxhiUZor8L0zMsM+zWGJkKiWV1RAXICIbToR2Hck2ffxrcT5lQtqDRg7nMEF
         WMq7SMeiHm2OnRjngFnXpeLE1mJ5ifJjwIswynLCv/0rwwslqgNBb4YAeXq4nxfOpEsh
         K4YPqDuBb9pTdu4/ufrKinRfvKjtCHHaTbMAromAAEjLU4XsnxkxVy1duVg5StdkflCB
         1KSNtX2qWgfrvyTZLu1L4Tb1+cvTUnJFT03a2X950pHem1M2o3pddN1V2Z/bEYY7RjpB
         3UXKC/0d+lH6EAfi65KGL8xWlVxWfrRBG2osj0Ykxxj1S8RuhJ3WUM322JSb1jd3VESd
         Qz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324432; x=1797929232;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=vT+572A33fEUwdWyVg7VM39uSvg3zTV4ebZFZ64Yr4XK2eSp+gZsdHRCKfnH7r9huv
         UA/Mp3QZSXuUGoDMpmZGkxcQh15qYnfMDc0NNSu/r8DRXOErCxxRTnb5sVdRLJi6k1/3
         T9MSfjCNVz88BQeS4dhCB5PEVKP6OHkHiMQ8xJnjzdWFGW1CGfPfY8spm5rP7LAm3yDp
         i/sRqftzi6v17am2mLc5ShfvWWWTsSAsYy5qkXW9wvMeGgppym1+mbgo60XX+rs4/mPE
         044044G84gDZkkziCtXvU1cpFM59qCYzPc4OmRSA5BMrotMk7vzcLJ8/h5tid9Afolam
         LlKw==
X-Forwarded-Encrypted: i=1; AL+hErFThFv0o/a5Xm1tAFanfQFNRmhogXB4YMezjmKMpdfCzwXCHIgFbFA4N0xBNMJasvR5Cqhlzi2/ln8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UW1+diZF/BJIcT0fJH21zKAZ0vaNkK4PS1iXisj4UfFBiKPxM
	Dn4KflfkxTA1S6v/29k4epvQdqk2bV9i2iTSkqp3m4jU2r71DGnBl2P9AeDzPTWV6pglE5fD/sp
	skqMl8QHLH8CBHA2TRuztHvV2bcdR/O/yuK1vmDrKUUWjLlFLbZyI7f6KrD4MiOkGX53p5h0=
X-Gm-Gg: AZFdTZfe3sV7GyPOhVBNX1PMUedbFruYy1qS/tqMWyy0oxKu5TqyTMnGPRaxXy+GwXw
	Nsja52kwH8IMCO4BPbd8A6HnxSJ9FFXi2dvQ323+49uxBKWx2+ExhDdKgaCSGOcwBbmovdXC5yG
	41GGHJsjenWxLNXE0JLsHfHW7bTa4qoHAAe2JCs5QuI2+/X2ptUT9r+7Fanzo746IEUKCIVB46o
	yFJcI5JkovwrI7vyq/92nYTGnX1UGvncqPKjdXORQTVW/PYOfZcy2o16qp8F8onTmhO6gNKgc6j
	MVj7t+29m1q4yyRh5NafhNburh43m+9FyQF4YR0ezdT6JNmsJM96Siw2PhhJK8rJMiD1GJeAV9C
	LwOYf9yQ8LrqqKRDoIkQ1JnX/gk8PAbqehZY5kmc95cg4BZjqtahmUi6IW2ZOoJZW0xA/lydFaL
	H38vBReVFTBk8qJ4JHrkfjSmp4ia04XyI2P6CXliUJJ+Gca66hNqrOjPUJhAwzv5LfmZ0Vqm2vu
	Q==
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521641cf.49.1797324431961;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521461cf.49.1797324431512;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:47:00 +0100
Subject: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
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
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=965;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AaiapD5Jjsqg7fz0hY8qT/2anP5xSs4Hb2q5Zy1XiWA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6KIUpqYTvMmxxrfFculGffcEQ59ReBT0Ns2
 YhrqIamm0CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+igAKCRAFnS7L/zaE
 w3agD/9cTOjiCHbpl2fxxuW5qYN6bDi0ZMB7zZ1fnapVUJhPlnRC+mB/S4ppXif5Iz0wUcX5Osj
 ecULEG14eKaMC7kl4KAaofPYbbmizA1t1IwI56MbldXxdHRpI/C7HCbGeRi6t9v8Q0Et3j/chNq
 u/d68/FGAbRQPmrm3S1EL36Okmzg3LOXgUOlbPD9DNDrFQytQQajnLjbArqItcx0dnQs1+YGaRT
 oZAkRTRbUoFYdSYGVVLq+Wro3kNB6tqa2RvCH8VjaCepESuMRvE5+T/wtWKkhVE2KOk61vN2mNN
 1WaX+QS/pNTH9w7zAOuCCBEZRubliRWoU9nfNaZiQhbpmM5XyUgn29+dbrQ5n6qA/OFF5zBtroE
 XjcPV+hzaKo33WrT9U1pZ+HSrR2jAGBN7FpHWZM50sirO2HAg7/Jq+U4rGIyPST73jKUMHexFoH
 UQQzuEgcHEyln0L4daW3NOyxrnPav4a8fWq8RcKx+8wLweNhzQkQk+CcIDZMvV6sk5ykbZ7C4Nf
 DGocl8u3Mj8Bu4u4VpvWvnBPAwt3s/V8P4owEbeMdPoD+vSMSEHPizf1GX9VSiL9sD7XUJFDTRm
 jfIniCo/sxMwV9JgC3SUHm0ME/degf1SpYehcSQpnD42ft4SJGBg2U8DuXqIlI8DDUCqeY7XRmG
 3hgug3p8vr2WBfg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: ntkSGyFgi7BZDfnjBCa-Lfmhn_HHEhLD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7ZaOPreasgzU
 phcDkUnewRw/og9jrDzJuLlEDhlSwZ1Wzfo05Zdk7YyTvDURF/5GVPiKVxrt1i3jwEQC1LlCtSp
 BbG4vd9gbGFDEGpfEubRENKMyikL1BA=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20fe90 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6QoJnI3ZdfIe3QQvswwA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX+c7TXXYU6G90
 HMYK1ihYGGd/10arEkmA1uemgVgpk7RWzWsRdyx7OYmdyiSou8sablO5GpQZNUNLAzM1/2BdCaM
 ro6x4cdWH2j3W7aiZHYE5vF5FpFvmBcPrcpbCcz48XRsU+beSyv9FjihkmAyWb8UPcu1lOqTs+/
 bPtG4oFGu7uTfO16hGTAFATo+ymNJGSmN22KlUn1D8ClQzN/PKunUFal6/xC9eSwWCNJZ30T2QG
 RwksB/TUG0Fm0wW7NO79UCt8Z2F6t4r8PyZB8st8FVpb5yt4QOsWZ3sDNVg7iSZi2PRjhQJExp/
 IUd2iEktFGb9uGL8aYgg4nAc950mWcDqCstxTr2RYWAKVpF+F+rNLkvay4SSxD4LXFVB84kBgci
 RYMnD3wGKA7hzS95I6iGSq93aq3G+8pa0zSEfP+vztCf7M8KxR5j8Gwt/duVQ/TCHD2fv8JQWYu
 jpt1KPj3FKNK7uSFb8Q==
X-Proofpoint-ORIG-GUID: ntkSGyFgi7BZDfnjBCa-Lfmhn_HHEhLD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
the same as qcom,nord-tcsrcc on Nord. Update the driver to match.

Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/tcsrcc-seca.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
--- a/drivers/clk/qcom/tcsrcc-seca.c
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
 };
 
 static const struct of_device_id tcsr_cc_seca_match_table[] = {
-	{ .compatible = "qcom,seca-tcsr" },
+	{ .compatible = "qcom,seca-tcsrcc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);

-- 
2.47.3

