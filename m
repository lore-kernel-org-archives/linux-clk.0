Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680983;
	b=1GBsOoaoiyWfF7OXJanWbpwVdMmzzBTWCJXkZ8k8c93yaYwpZ2V4DxltqKzrITh5Rhz2
	 G2NXK2t2JQVqUkexPvH9oL+UFhq2168e96zo0dixTD+PBfvdf4Vl9q4kyHcwmaUE+M43i
	 GtdlKSyQq4cnJD7/OXcE65H1K2lEf2DCXo801kgFGer6LRx5x8xXmil4Ac8Jl1unKlqBL
	 wJ7+ktsxOzP/j1gOm0vtffPcL+ONBkBNx1wdSEXXi4vFkwlQsFXOKh2rrOdm3ZZjIWz4n
	 DZQiRjgG/fPKJ1mAujuUzs0yFGmIzaIS1kIlYYbuZQtxp0d7Ba62D/1Zg637314FdfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=;
	b=EqM/NoTAR69/rqEclD240t90N/Uh3M5SU90b+hMo+isW+bIK/02Io96BOSL7KLaysvC0
	 ofBNEgIRlQvJaseEdizlsLVmLkAsxjBnAew6UjXFPGqHWlkw6kxQsyzi8UG3nTXlmxXHK
	 u0a7cnMwujnfLtiMmMVTSn2gsnDRq/eTgGgjEdXdMVIfPWbbHe6W6b6Dh9srUqbdl31Kb
	 gK+1Oy5PCCZroJOi/bs3Uvx2jOdYJfgS0j0fgAWSU1C8BlN0R8bNHoOJTdLL0Fje2OspP
	 YwXWC3KwOk++YmeQWO5ChckMc66o62Y5wf7cmMQ+ZIqraqLOLjmLxxxXpWBGkXgYDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFngQ2YJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqZ0Y+cr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749B5606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749B5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFngQ2YJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqZ0Y+cr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vr1M1811078
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=; b=FFngQ2YJAe/ERE50
	OhThEXMzxcUlPUNLzprsuwST7XeYB4Ylq0MIQ0q1yL9sdHzvXdKPKbNREZCFDtrY
	3x3WHnZkEvKIXeKD+dkh1O6k3VCeRRJJy9UXlCMT5htJlhobSEL59cckohJL77D4
	/e8xhundTTjhW0zjgeCve8rAz8FdnVVKTVsQbS2LfNrNaG+PWUdYv5e+cWz3IcVc
	EXT6XDEh/RRIZWIHGVd7LRzctNaPpxZKZoWWPRktZ/E+JxZdRPG1RjcxqwtaFjeM
	gNAqKRROqDuJIsuj9NowvrgRyhGsoMk7J2LOh0k1BobiqjpXoSJ+Cxy4sw6Kp3YZ
	NTXcDg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uguhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:49:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso419694585a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680982; x=1798285782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=;
        b=KqZ0Y+crV6t0nJAFxn3cBx43wNTkJ+/IVxSqHrQPWMcRjIuQWu6tawGx4ahkE88aqF
         JHiOc79TFlEtGPv+0dCh96rCWv0OD6Hzqb0wrsQpSsARH0jVKXVsDvlET+5r1ePUhTOd
         KLnjGHl8NzTKSkAv7ph8xd1Dj/Z8ghe9rSCUUK6cu3vxragHBHrF6J0AWiRrndfmz5ip
         usNwHTzvlRRy59C56uQWpKgDnhhx2QbTGgD2p1KaVF5A+USDMGyPWnrYNdI9cKQNfdBA
         TzvXUQe8fh+EztvhHALFP/m9YMNxK8vNrtxktIoTzg+MmNd17aXEQ3mzGMtEdNy1lAuO
         fZhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680982; x=1798285782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=;
        b=N3HSH6wC8nnriUUMPoCA7G7prPh2h8q5K5NrrNuiDlR20u8BGLiAEQJ8MJqUvlkqaz
         nN4vHw9QWFCsvnKs2AwS16zZ50H3KV5h1S7UmcmnijXMUWH7Kir2CBW5bRhMrqStM23s
         IVZHxLX+QmjQEUKSw63DElvljrY3TXPvIDqaiTQbPCez/E/CbwyMCX9NQKSp/PHMOXu+
         oMpDzOENAEwdMM6FKyk1XXDIJQtfqoqz7DbHrwpr+GEuL00zmA6eZkUcXV0fz9NcS1H/
         clH5bEvNewNrUuTw6Wxy4k5FvHZkQa4Me5oE99OenpP7vuMOZlDjE2QNtJ8Q6vdde4Qc
         Xm8w==
X-Forwarded-Encrypted: i=1; AL+hErFGbYaBMYLECZ+3uVk3Z5cYr8ZE53yeJM1xhMZe4jNw9Tucye+PJnE5s9Hs6wfU1kpjmp+P44N5+K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg50mFa6/twBMYLZKwbnU7HMLdKdfsz2NPh2SYcCLozCmG3rZw
	mZm8jvAYQg0QeU3CvXgCr25avCHA9XJ5J8HZ5cZhkzmeCuLuQCPNlbv5Y06ZYXEie1/z1D0licb
	qD9uxo4kcw1efeNNYPQeyNq/+ywn0N/0yeAakXFmg0QmuSeviSiyS6BtT9Z0gheM=
X-Gm-Gg: AZFdTZdqnztkhOIJfABY9hCJG+AwOJOajLc428Fl54VzCOOOdiqE/YzoxHC6wzScqw+
	mTBQXab/khy2QKuacszqI0coSf/auF49inPoBxoQwB2NGWZntP5ehh6Mi0uyQLMoz9ZxigRhoQ0
	9sSFmcpi8qufZ0YIFiEVHNtzj4kaY1IceTfdcgNLl+WRn1fBxy7wfXSwaYa7/opxWXTrHa1zdun
	L1beqmy+bsFIm7pSYyOBp3LoJXr69ZRdeCSi86MrmVvRoaAKNNaqowX91QgAu6Y+HvLQPrPqEjH
	bNQBwxOpAhEOhqFAchRSCJi6ApU3iyJTJPHB41T73zK3CZ9l9LbFSwHNbN9AjFTpxGph49jv2sl
	bcHWerv95rjvwg/uOazw1cs3b+L3nVpswb3zDdn6dFTu+dd4g2ZX25PJiRZQ2ffUhJ639Dc7PFJ
	rF/9xe+zngworTtvZi6uZ4Ge99rW2gsmJ3BhJHf8JDX3qWebZpGBYBOBJNUWffmlfV4Y4pnwzo
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr538753485a.33.1797680981818;
        Sat, 19 Dec 2026 03:49:41 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr538750785a.33.1797680981368;
        Sat, 19 Dec 2026 03:49:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:02 +0200
Subject: [PATCH v2 15/18] iommu/qcom: add the MSM8974 instances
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-15-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/annKnJFgDEXOlScb410h0NsUbMqmDbWhVRYDZtc8G8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8uXjuNcJx5As9bDUUHdHB0YpTbvgd/mN9KY
 ElKvX3gUXSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1Q35B/sEIHPRxJX8iFr3ofmvjFCT5gFdTqSP9qK64bdHVflJElRd4hQF7bBNB0zob5dHBLDPbuQ
 42Rmupk0qBc3aPFVUNnuqkibfccQ4VA1Uk9GP8Me30HEnHCq7IB3lgZEOdGWoz/EHyEdIjG1Woh
 00/kgROnenOYoNCbBtrMSNNZjbB1/HE7CWQpEXIpqwljZplO9rZ7ipovPnNsVHuI6VRSxqFlhJ7
 qBU9rq+Mxx39YLLfLN17lObqre8OAaq56xXoFoIK0IHUyBm1qw9aljlJpI07B21BZQbl0a+L6wj
 vgWJTpr7tLzH4IwWtvr5cCKtcjt90zkxn5JNIzrA9FWN+eYI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX90MjDNm/x1Ly
 YGSDdTX4VAahRpbappUVU/iMNuesj3yOgEGfV+MSfygFl6Tq6QwcoFG4cS9aNswRlvF+gzdsGVn
 UAZGCUstQ4yNGF1HqifKDIrQrm+MpnZb1cP3Y+DKZPkBGLIxY3wUB4zirQmrTVJhmp40iV2+nyW
 5AO8OU3OYFL1zX0/c4zg5AkrWPLkZboEyk1eqYilo7vsYlQ0KwwesejJIVJAfNkJToID+Wb++r/
 1Fa2JKBgJ3+kwNAbFCiXXotc6WXA+RbtS33ULemDPq++E/vDA3ssdjCvtoR9BFpWyV5J7TMZP4U
 YFMErBfgIYq+b7tB0EFYQ71KhW9HcUBg/h2bSAZUgx/fegU0wGiRuj+ieGhguxbcSP/MeLvbWHP
 eJ+EKdp7paDhGrVvVie0qc5RsdMmDSp6MA9KIQjty63Jr3YGo38/ON2dylXDJhFKg51QTXgEEhT
 57/HLHziUqYFSwl12ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1pcgn3jhTzCR
 qJxJ31VYlS9ctMcS3laYTHrrhavbMgVZ/o3JlLmaN13h0IC0Bjoqd2UystFk62D0mvAkyb0HfEF
 3xiypq23cxNR1yX57HB97syQL8S/53c=
X-Proofpoint-ORIG-GUID: ShN9d1okblD3rHN_v_RvUeSJ3kbdn-Uz
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266f56 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: ShN9d1okblD3rHN_v_RvUeSJ3kbdn-Uz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190046

All the infrastructure for driving the MSM8974 IOMMUs is in place, but
no instance uses it yet, so the display and video codec blocks still
cannot be put behind their IOMMUs.

Add the per-instance configurations for the display and Venus IOMMUs.
The camera (VFE) and JPEG instances are left out until their users can
be tested. MDP and Venus are TZ-secured (SCM secure IDs 1 and 0), so
only their context banks are programmed, like on MSM8916. Both use the
short-descriptor pagetable format with the AFE quirk, terminate faulting
transactions rather than stalling them and halt the micro-MMU while
their context banks are programmed, as downstream does on MSM8974 v2.

Verified on the APQ8074 dragonboard: MDP5 scanout works through the MDP
IOMMU.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 640e8d4e3952..811704f728d7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1127,9 +1127,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
 				pm_runtime_force_resume)
 };
 
+static const struct qcom_iommu_bfb_reg msm8974_mdp_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00006800 },
+	{ 0x15c, 0x00006221 },
+	{ 0x20c, 0x00016231 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000034 },
+	{ 0x414, 0x00000074 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_mdp_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_mdp_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_mdp_bfb),
+};
+
+static const struct qcom_iommu_bfb_reg msm8974_venus_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0xffffffff },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000008 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00013205 },
+	{ 0x15c, 0x00004000 },
+	{ 0x20c, 0x00014020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000094 },
+	{ 0x414, 0x00000114 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+	{ 0x024, 0x00000000 },
+	{ 0x028, 0x00000000 },
+	{ 0x02c, 0x00000000 },
+	{ 0x030, 0x00000000 },
+	{ 0x034, 0x00000000 },
+	{ 0x038, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_venus_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_venus_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_venus_bfb),
+};
+
 static const struct of_device_id qcom_iommu_of_match[] = {
 	{ .compatible = "qcom,msm-iommu-v1" },
 	{ .compatible = "qcom,msm-iommu-v2" },
+	{ .compatible = "qcom,msm8974-mdp-iommu", .data = &msm8974_mdp_cfg },
+	{ .compatible = "qcom,msm8974-venus-iommu", .data = &msm8974_venus_cfg },
 	{ /* sentinel */ }
 };
 

-- 
2.47.3

