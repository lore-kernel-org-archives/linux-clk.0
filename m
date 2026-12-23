Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985038;
	b=Id/AezoXckTlPDKVY9F3kMOQ9PgIHKRtZPosCC6KLjftZXlRZgz8jQy53tHR9rwcBX8z
	 pByOoiBR1/BZQOxJFFyhWXACc6+nZS8p+JExI9IfQJzlCqloPMOWWTRabg7L9d0CdOk8U
	 EjF/RPet6vmTbrWR4iYPG2BQ55w5AWLTdipQvR/XaUYub5qXcG05ASlj9+giq5dMDyCgB
	 RWFbXKsckzMlljfFxq5d15UecQoNP4nz57m4hJPxytUJVjyZN0xT9PZxApr7fh936fPTn
	 WL9Ttf6aZkpPvsu/guoX+116PlSeti4MFxGKkikshGXCtVHcXElj4chanj11rWuiCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
	b=Y9uMogmkwyAD2ZEx4PsFT0kFvCY12UdCauyfD48CAk/pBe5L1K1ihYa4NuQ38QGwTwmT
	 BAkfEW3yeTst96aWHod8q+wNjhW6XSVik5HhkS/VS/zIq/GsYGZftuvPNyuOx5ho9+dhE
	 hBFnKm4cDXfXNkgWvkL572yHE42q9baNQr2k+qwHSwL1IhE61vPC5FXnwwMz5TWrOPgte
	 YekaTY+aRZGXcB3NMxEFcGqpOdJWsn74c5ViUY4R4JhP0FqXYF/SpIjy6jTPxsNq6D0hT
	 RHfSVOhmZQlWysoIjX8Mb5GRNW9AqThcalpGiCyJIztSmZrOICB1sWoRTOhtjq4cqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V0FVeOV8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5596C606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5596C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V0FVeOV8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaBWE665964
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ns+yb5wg2Q673t93utKyME
	DSoChx8rn2t/Nd4FuX478=; b=h4xEOksoVQO2SXvaO02B8O7l6MWomYGYK/Pk3R
	1CB9wKoDJfA9bkPHTCiq/B4nEcJwui7NPyMU+yxKEDWo/+Qm1wpUWuCiRZ0QCY9V
	+tBVG1X1xe6qSnL6asUwlLTrgRcJPmC4g4q1fVTWbn68/Qhu0/FW/EzfXh4/fRSw
	M+08fHjE26NBtLT3un3DRDE+tX2ZJvpbRZvkIt/d522sJ1enFrZUsdLpHR8rmVWr
	lG+lOxBo3EH/1znmBXeO98nblUj67/hwEVYwL3IPYUG2Ba4Rilag0MGdoHTfPchw
	CGLYkPmHjCQttIGVjMs75EjgeE02RQ15qUCRkkt6REr+u5Hw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2r8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:17:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso287730785a.1
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985035; x=1798589835; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=V0FVeOV8nvzb8Msrol31tU497KTKxfIIBLTvkg9wr4Q//V+Rw9gm/E1LSd0/yxYlgb
         Z8ICblZpy4wgXuEU8JExgwrklaMU1//ufTnMZbRVNRsst99SmpESzvKcIX53oW6qvvL6
         ni2VeZkCR3hL8Uj3Oxi9xSUesj2BoD5SUCWp6ksgytanKxWbaiQk4ee8esyyICGPv7zQ
         ZCw+kBFoU9YwtGXYWYX7O9oKjY/nRs5gK1EzIs5n6LwIodz/s6XzsRk9HYxmPA3kNSpC
         W2bHrFMMBDSulTVgYl5vlD++K29sauCcdMbLGyp+bLg+So2p9IUFhcKIuDSLDh+DPLJa
         uTzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985035; x=1798589835;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=1WHiwePT5v8pW2oPfG5lzHe3/y6u2VXtKD9OotCPnZGjmslgx8jJjGS+0zw5XVyFg2
         G1SdEOhcLBu8NbNVZhWp+f4RdO046iZolw0RX1K/Yr5nwUJPWPFrobU06bgZV2yCg9Ha
         7yv7tK8X2GhtEVWaSeGD7LYFowLan48kFz/DxQFU4pwRkKjTwO+AXB6DsZ1ujTGXx9Ux
         iOdvqcjIp8l7pRWcgTnbuECpQkveC1TSgtXdV64uFH0ikR7jzfQOJ5TOdWExytexZCn9
         RWjG8AHrmekMYfvkFGLoTwKXZiZI/ws7SLfayp+9GqJoFiSpUnANFWChANwUthbSMpcH
         A7zg==
X-Forwarded-Encrypted: i=1; AL+hErEqhdOv3JuV3o0+iYPGF9ujQi2Witwo81lW9qGe4dRpS6KUJDRWnIh+5RgmMMrnlgWgfQq4XKG/YOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsUDQiAPjYB/FFMaw1LoZZPodfrSdU81u4uuNnbpgmdbznkJQZ
	X+IBWmySAnWpjZeIIuMp3xtvUhZOqwRIXh4v8Pd7kOxrhg04rlK3j/dtlDp7quL8sb+jqow+ejv
	ZiPH5yzf9Ta3AYSzIS+AgwEzFj+jFdnYG1wiIHiWM0pmvfQXQDDCmt+1oOK46NTQ=
X-Gm-Gg: AZFdTZcFB1mViTUV5qPWjXg83aYYz/FrHT1mXKIxPGWlfR1hFYiQCJ3R079LsZc4kxR
	WhC0VdXLsvOOTJLf5VAvxg5T2lio0rJkNot42Khj6pJQEndszHhxHH/RK6oyj+ViOW/XFIBgXN4
	v5dJp7b95DvFwks1gTrxYGZsJgM7oIEisqxQry5jR6f6dL0qWeFsjIr8YwdLhEu4TELYW+tQJwM
	pI/M6ckyRG/3nVDKhnNSpKt7ORgZtqlVgsyU7LyLZDhHhsWuIm0+3z8eWQdji7IOwwUmIHTtEfe
	b+zBgrM0S+E/2njyrKKeUAHYxAhfIBrpcV4ungOyw9nDE/O5Ds+wyvfJV27N1BsDk9cU5Jmm8ld
	J/CwZPIWkvcWE5kKrIj51UkvnYRKOlgnkF0EDOUTP4aRcFf4iY3NzTCc/NImZUi7mz0XuMFZaYG
	sYgnH0xxn3TroyTEWqR6k5qXzNdJNms4XMDqyu+xroLoy7B3+ZUeyXnNnR4d0gA1us494vTKwO
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019471785a.14.1797985035091;
        Tue, 22 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019465485a.14.1797985034545;
        Tue, 22 Dec 2026 16:17:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/19] iommu/qcom: implement support for instances on
 MSM8974
Date: Wed, 23 Dec 2026 02:16:54 +0200
Message-Id: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPYSK2sC/4WQQW7DIBBFr2KxLhEzgMFZ9R5VFxiGhqqOE7CtV
 lHuXoilrlp1M9KXHu/PcGOFcqLCjt2NZdpSSfO5BvnUMX9y5zfiKdTMUGAvrBj4VCY7GMXTPE0
 rXy9lyeQmDkqNQOhAR8Hq40ummD4f4pfXPZd1fCe/NFsjTqksc/56NG/QuH9LNuCCWxO1D2pA3
 YvnuZTDdXUfvoKHOljr2vDHBgh/27DaAK1FITB4YX6x3ffVM13X+jXLfg8bXSHeoLQcO6Nw9Hq
 M4AGD8s72gWRQOnoplTEWpMQQtKqy+zfqLgG4bwEAAA==
X-Change-ID: 20260809-msm8974-iommu-upstream-144b1e2a15f0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5802;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xteOnBljlK+oLC3dPZBqZOM43gPbRLZvXchGzzdDshk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL5UhwQ7lzpO1hEe+KQBC2gN8Logg7R+gtSe
 2GX2K0m7uaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS+QAKCRCLPIo+Aiko
 1Vr8B/9ZBy4y/nx7oemWqwVJGN1jQkYaUVNUXRaeVYaLm6E8ak1S04Ax0zojgWIrKEcAsIc0auB
 4suglzyyaW8Kc+SfcJyWs7t1m84zdS1OITB+ZkbEhDB3FuMW37UaTgUtE+XDTaVAHW5lO0IbOBB
 K5Ev5wORGO2p5xxWgiKgi67bUh5iQuZaXlX9vqX38JoNBj1giAtuiI26rgWovFEUenYBvAJDe9c
 OarMxlI+8jkwXvPhebV7tc2Kcsad2MaE2jLdSuPvmSTqDJGNBvhrK/yByjHe/lqCJRcbxlvGlra
 OP7jTDM049U5qrmRYC3ddZDCaoQEUVQ1ObNCUF8WyVoR1HSG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b130b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=0OC5EoSKZ6TBP7jt4jEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: UTmApPXZvNgpOSz7ctePdgRUO7peP51a
X-Proofpoint-ORIG-GUID: UTmApPXZvNgpOSz7ctePdgRUO7peP51a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7ysOS5wP685R
 9cO8IInTEleUo9buecy158BvYGXE8t1pcTqNFT5gCVLAY4fjXO33DDOx39RUzeAuQvoNJOZDKlA
 MiXmRN+mmE/gNBFTRWFUtdXxuvRYEEE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX17rE98gZ/uCL
 vk0dp7LJWthDx+b44KXtLZgzqYK/srCkIA2IhZeCFQIChKMwmOMUU+4c8v0QTFNXbOlQs5WRIDm
 T6eicn0lTSxDZ/pmjSVVaxePo5qBWRNp2LDrzKkTh17jP5Bt+MC88dsB+xCxtxvvyK1KQiaNcTX
 D3U1zUDP6HdEirWVRyDQXMzNpzm+J/ETjQZKeK3RXAk8Gve7cTxbjVzkpUqGEU1zMuTyMyUZYp4
 +rNcV7OhjlNS8bv18Xie3WupdAFD4G0Jli+JXX/nbpXjv0F7azX8vDT40+L3acp/ACNCkPJDg75
 9L55qEt0MrnoOJSP8HzQvAHzDewbLGmq0mrPs3JSKCSHa94SNaM2OhTs+R/HvAd0LHJsuxuWmvq
 q4UsJa16UaqagnH8xBCiqKL5xXDOJio0zFFsADa63QwW92vN0VBKknLDWKarWwNGaTX+zm0GUOU
 bAj7OB4zeSrkutQ4XVA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
spec, however they differ from other Qualcomm platforms in the
implementation-specific registers and also in interaction with TZ.
Venus, MDP and VFE SMMUs are secured and require programming only of
CBs, while GPU and JPEG require full programming.

This series skips IOMMUs which can't be tested right now (VFE and JPEG).
The secured MDP and Venus (although untested, it is required for display
to work) instances are added to qcom_iommu. The GPU SMMU is not managed
by TZ at all, so it is driven by arm-smmu, with a small implementation
for its quirks.

Five pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Unbinding a context bank device through sysfs while its IOMMU resumes
can still use the freed context bank. That predates this series and is
left for a follow-up (suppress_bind_attrs for the context bank driver).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261221
- New patch: detach the context banks when a device is released, so
  ctx->domain does not dangle (Sashiko)
- Did the secure init before programming any context bank instead of
  unwinding the programmed ones on failure (Sashiko)
- Read ctx->domain once in the fault handler and waited for it on detach
  (Sashiko)
- Replaced pm_runtime_get_if_active() in the fault handler with a powered
  flag under a spinlock, so that the handler cannot race runtime suspend
  (Sashiko)
- Wrote TCR before the TTBRs and used 32-bit TTBR writes for v7s (Sashiko)
- Serialised context bank programming, detach and the resume replay with
  a mutex, also taken around the micro-MMU halt; halted on detach too
  (Sashiko)
- Invalidated the context bank TLB before enabling translation on resume
  and ordered the SCTLR write; dropped Tested-by from that patch (Sashiko)
- Fixed the FSR clearing description in the global space patch (Sashiko)
- arm-smmu: hid the LPAE format from the core and selected ARMv7s page
  tables on ARM (Sashiko)
- mmcc: skipped GX if OXILICX fails to collapse, cleared the HW control
  and SW override bits, fixed the Fixes tag (Sashiko)
- Bindings: scoped the qcom,iommu description, fixed #global-interrupts
  to 2, listed the interrupts and required the clocks for the GPU SMMU
  (Sashiko); dropped Tested-by from the bindings patch (Krzysztof)
- Link to v2: https://patch.msgid.link/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261215
- Added fixes for the domain init error path, faults without a domain,
  the shared IRQ on a suspended IOMMU and unbinding the IOMMU
- Required reg for the MSM8974 instances in the binding and reworded its description
- Split the AFE quirk out of the short-descriptor patch
- Fixed hardware access with clocks off on the resume error path
- Serialised the micro-MMU halt and slept while polling for it
- Wrote CB_RESUME only for stalled transactions
- Fixed the instances commit message
- Added the Oxili GX GDSC power cycle at mmcc probe
- Moved the GPU SMMU to arm-smmu, dropped the non-secure qcom_iommu mode (Konrad)
- Switched to the iommu/qcom and iommu/arm-smmu subject prefixes
- Dropped the note about the MSM8974 MDSS fix, replaced by the MDSS reset
- Link to v1: https://patch.msgid.link/20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com

---
Dmitry Baryshkov (19):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: do the secure init before enabling any context bank
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
      iommu/qcom: detach the context banks when a device is released
      iommu/qcom: extract context bank programming into a helper
      iommu/qcom: support the short-descriptor pagetable format
      iommu/qcom: allow disabling the access flag check
      iommu/qcom: handle the SMMU global register space
      iommu/qcom: restore context bank state after power collapse
      iommu/qcom: halt the micro-MMU while programming context banks
      iommu/qcom: allow faulting transactions to terminate
      iommu/qcom: program BFP (prefetch) settings
      iommu/qcom: add the MSM8974 instances
      iommu/arm-smmu: add support for the MSM8974 GPU SMMU
      clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
      ARM: dts: qcom: msm8974: add the IOMMUs

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  40 ++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  29 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 +++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  26 ++
 drivers/iommu/arm/Kconfig                          |   2 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 147 +++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 424 ++++++++++++++++++---
 10 files changed, 683 insertions(+), 68 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry

