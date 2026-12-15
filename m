Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341591;
	b=JRtChI118e19hqPqi4Ru4HffGr2i8snO5XMvnc4FEQ7ouFXITrgq+R0vnNNlbEdmKvhr
	 pf4u6BmC/qCBUvl7bVC5bzpZZtusi6HSdXk+68Y9Kt9KxCCI2X2l+UG972fACCQslNdT6
	 fm3T/Xi58x5Vly+jG9/eu8AkwQ/V50jUyPxlqESuzg1Y7DnhMzH8sdnAl5/ax+w9FxUzh
	 p/7SWz7BUBAvzVQqTKP2PpExVxa4OhAzxXuP61pCpI44zLguhAVXBlLsioRj00EC73h8s
	 tAkRaA6JH50Y0NGR+ydwanNay52PcldZF+e4vx7V5ByI3sxwYPG2MbdxsmRcHOUOoGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
	b=OiVuAvF49kifhk5qdsNDeW6AGCyTisju3ASxYMkKDLvvdRJ3764fZJqdD697DxJvZgWN
	 0SAABiKgxKdgufvlqxiOzwDWN4GgNHLISirS4ZJccwFreerHVZBvJow2qp6n0TRiL12IE
	 L2Tk06zmIvPYAJmI9krhl1ySzpROSTA3TUPmpl2UxGLPwo/H4nbS0hK5QkPbOYInYtgGL
	 dJ0qkjgCwk6Mav38LYPVFkc7rQpFeS6xc0MDRLRIZkCiuGPzfRd4J697FAfHUCuyobr8R
	 ZwZH8GIq5pYuYgCPflXNRjSvUEMahXjUuZbSh2O519q/pkK+vHW7VZmcxw/JSjlFcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4AF606A326
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4AF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1FSf2602930
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=; b=ef0l1v4GDq1Ieta/
	CVmMl96kAV4gsjcN9wCT/gIdA8C10Cxr4FZ35IYzOM6W8osBnlNb7gffsQeupINI
	uDPg9ZfxGrVen2F5UnFKqgzMuN0Xw93rW00DYCgRTF0yFRB3EBPocdv5tqclGMWh
	SPIbPsLFew9rNdwCYt2xblbAjSOgg3q2Jb8XzeGNn7ULsbwe2Uj+s71DVXlq8NWj
	/ejSMhcyklRMG8rkf3IpDElxNJZ/3l0fsQcXlbIIC3Or/nl4j5AYO95P+++rml3E
	w7WCJ+DFnJNllxrl+IMXK1YeOzkyukvnsBkFhaBtE5VG3E59CLAXLZGIVG9yVJuv
	oyRlvw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1sam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e798e36558so589043b3a.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341589; x=1797946389; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=jol6HKTVe9mVBBfA7TZpbdfwmmSCrPlwvH1i0xAkSHFOU9hlPUuQPWj5Xb/D80YC5y
         wocXV1hGC338oLtUvt6wZ6+c77wQ34ijf0JaV/gLFV4xIXMyV+zgBsv5zay637TgCBMm
         badn1jIFswux1m6XqO6NwAAFTtR4TAuJL8pQg2rD/8EcCqyATLVkO6GdqzAfUA/PxYWn
         ohoMwbvM+sGw7090I4L3ftY11u44V6KNKPQLyaUND5FByWLXxfmkrTRPhn0hWsYqsfwM
         DDWCVCkzogJiGfYPcQ94cRXvqbIAD0tdpPDszJdHHoYTSYoQAr4fIwNXqbtZTQ5R4IRy
         DLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341589; x=1797946389;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=aP53q3P0Ehu8C97s3UR0Dps14NJaqHF/yT5b/O4GRsk0bUdMNyRjZSyGuh/8E8hrJF
         +63bwSWKEMn0drKfmpJTM2AVhJEjhhgfUMEwJaWk/YcjgjhwIWL7tpMg5aR3wWPzuNeQ
         4AjALWyzqUhH1hA9CSXDTH5gzW0sQtwzrumpCdTY6wDzBChE+ZNrpP5yu/2Mzp5CIsDR
         2FUtQXf87yzYc2lHEz6pt0DnbsMUemGXiAVCBYwTccjRCEcyg9qAwPcldOTlBZ50B/kA
         WI4EZjAQ2OCh0pBZTw4A5y8Fj+fa2qNIkxSJG4kKyca0BFVUhUrs2Bq9xHjbV3JI5R4N
         fEsQ==
X-Forwarded-Encrypted: i=1; AL+hErFlga8qMrCyx8aSyM9hznLRz36ctj/nwTdAYVmTs+SMRratM8Q8UCRqp5WCje5+xFFhyqlT6lT/1BM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuICfYM4w14mIJqhhTGJsfFE7foQxDMQeDRQBFcWODnxC6SiNZ
	e5rjFKLBhgRwVyi9ayyvolmTH+60wdgT3CKeALMA4q6sUMkc2nXND9qqN0NcidndBV79p5grPvL
	6j1mXIaibhCBQfxk8HoeUhBKHWrCCXL1F8/E/oT5V4C9XV8a9dzOo+lUnbY8dvdI=
X-Gm-Gg: AZFdTZe96AGyr08JnCvIYQERRH3aJ2P3fzRcHycf/Gi6csapotUY+lUh6O0zvALLiba
	HchNlfEc+oinXXiYm459oJ/TtViNIIdTMzb1OU7BBNM0hTZ4cLaJmKUlYFakeu+O77NNwmudRi4
	AfjydgJYL+FffFgBphfgX7I0R93+OpH8q0WrPieVDyao/B5W/nW9SuooVXLZ4iFFcR7YDndq31C
	pYRll8u3nm/EDdbNqhD6++Gz6+Wj6qIudWAhraZ09WpiooHIM7ggD2wKauoUdlH/LIEAAsQ6ShU
	+bcFmmgTzUbZCT+nf+28IqUFd/tEMWJp6kCcwK8i+MhKNZ/wO88k9T6LDXFYAOfypeDCGsa2p8s
	V3e5ORBCcx7o+tCyNDYqsIwL899w7sxvuL74EuvTt047rng0GGWZDF1ts4RXcJ+5Wnio5C4IgSQ
	==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1431026b3a.14.1797341589146;
        Tue, 15 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1430990b3a.14.1797341588577;
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:29 +0530
Subject: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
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
Message-Id: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1132;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JqXdjts41U3Uy+o8n1gMWUnuurat7xiBwqAmR+nhGNI=;
 b=AM1OJsKvkCPVnw5WPhXowl1arFDlDW8N3GdmQ8hWnpp/lej1OWUrg5sMa987SR4fSEXnNhACe
 SHSzzp/eESmCAnkOtRjIEIq1GQ0QWy7qAd5/Wh4SfIhluD5TAInHr2n
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b214196 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=yqKxnA4B9vU82hv16OoA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1WeArKyLpVCo
 h5vupyQ+XOqtiqxOZRbfCZXWyqRhvWeEFwf9Rlbq2gNEzZ9gInOlkaCGE2Q1MZMP/8t90+qG5yP
 NsSLXgAipAI75W/GK2/b5qelsEN9cE5VPM58OG6diIuF4xd8MVAhDSEr3+B5Cmlxgj0b5HPvflK
 omm/dfNtN8DOdxedtlpta1YEyLH7714k0/sGt2xh0LWMjykgJKYb0JusF0ziDI8FlIcfL2kb2ev
 N4aYMTIF+RTBfAlbehiWlzW2/zZQxMLofSZZBm3cSI/EUQLiSLCw442g9i2h/KNizayVjwS2Wgo
 0rfJAZaM4B4EkVsDFm1QGOpuond6rl2hkl7WK/G/rcQRizznhl2QIIZ7YKZeBiDj+QZf2OSc+r1
 Wp7rNb0DVhC1wIrDRX97vBpX5Osmiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzm3pD1prOyrL
 /vAZnsssnG5fAwgo5/leEL+mTWzTr4D9VHSxNRRGmt4MVl24GviD1iNLNCsSXjYFIAqefngvlzM
 shR8OC3L+N56otIM2ga97vmwIue4kYI=
X-Proofpoint-GUID: IonSDD6yxafCPgShhfT_A9Zsy7JVJrvj
X-Proofpoint-ORIG-GUID: IonSDD6yxafCPgShhfT_A9Zsy7JVJrvj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

An error reading gbx.lvl currently disables BX voting silently which can
lead to hard to root cause issues. So, skip BX voting only in case of
-ENODEV. Log and propagate all other errors.

Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..868026558112 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * are needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
-	if (IS_ERR(gbx)) {
+	if (gbx == ERR_PTR(-ENODEV)) {
 		gbx = NULL;
+	} else if (IS_ERR(gbx)) {
+		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
+		return PTR_ERR(gbx);
 	} else {
 		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
 		if (IS_ERR(gx))

-- 
2.55.0

