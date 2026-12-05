Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449018;
	b=yJdvKs0lCAvIFmu3wqilXwOYe/Uj3bANcPeEyqQP9sIAerLETIaNVFKvPce9DIfjg1PW
	 oHXQoUDOOZDnSalotQCa3LxcXRBUHcNeDZrSPI46IwzNTgzPqpjiyxcf+KjSKb1XVL4nc
	 LUtKKeqmOc49bGFOQdZ41VC5+LlFrVbWOHww1mWxD8HL9dEyhTQ86kGMInnKETotKnQKt
	 V1hBykVtpCweWg/7GqfqNLOlkkO61yuKjmyxImTJed7wDijwAKAfHMRfuy4ppqlcm5eQn
	 fIqYLEyMhV9h8KgvO3O1xWMglITJHcuE4fMMu/GKreG47Jv8i3fAP7z2WDGYfusyJ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
	b=HnQZbXmXZrhr61ipZPIFuEk0LcAzRABKR7NSJ4zFR7gWURKNvcVFFcm05Q0AU4Xtln1V
	 ixjca1OZkKptev3EPvviZae7iK3D2I/xrSB7qBlsveDm5M5iaMbsumclIrBm2kSv+0IsS
	 ZWUpqrjnhkqug2GxtTcUXDS7r9akkT12PPXfOHTIqBHHJptOGvNpZ3S6+UdMf4BW8FnJI
	 kYmBlqSnIW5mnS3H6d8+ZygiDP+YUn7gu7bluaYpMM39Prq55Xo8b1QIJ+U5bjR/cipqi
	 IbrPbpFiVJyGQ92tcL0FRfFS1xDJ5lrTwMS4C5YOFiajg/2BRX9QT8s7XpwZE/2rFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EB1606A32D
	for <linux-clk@vger.kernel.org>; Sat,  5 Dec 2026 05:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gu4Jzb3U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXot3iOP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55GB9N3114623
	for <linux-clk@vger.kernel.org>; Sat, 5 Dec 2026 05:36:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=; b=Gu4Jzb3UX/0jStvm
	2r4BnlhZlWjv/Sqp+lcKJbYXUu6+lsNPDxzGH/h05aaIn9F3q/PO+8W6nbPJjbkX
	/pzr8HxHK4LBm8CDAFRrVme+HVog/fERWpiZDxKVZsXwIxKpNGqbr4Ozl26+eUvv
	rsHZsnQych8W9NuQYTz6txnK10I0jn/7vaY/Iipr+EOtAWV1xI5EcLTgR0g174bE
	39hTKlSteOtISrJxDvBfVrku4i+9czkR5hmhQZrvSlRek9Tx99yZkGRnyEfutA3K
	ICDS6Z+FCrfaod3fcOYKoTOym5QPJw/PbLqDOMUscAOzMU2C227DCeEVPJ3hNZ0s
	CV6GDA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvr3q6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 05:36:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so808354a12.2
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 21:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796449015; x=1797053815; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=jXot3iOPArzYMY0fQEfou3F70EUCx9gX6yb5O/vomLFm8ft1Y8HUI1l470SoGEW+NM
         RmxKYFszNghMIjPLcfPUAOTIOOCpp8X42PmCWHBLzSooXizljRLQII70JSP5wICqxzFt
         julu5txSCGQP3CNWeWCk3fCmayssuCEKBH+ub27pH9RGOJ9aONLLETN3aZZXnGZj6fw8
         chb7wr9iGAjcPe3zmDtP+zSn0mx7Bfr7dhTHfA8FtFK1q33nBAWIFD7NCzO2W4N4CstA
         9E0j6ewEa2XMcUSJo1Y3GgIyGqu0RFSw4mpNaCAlUUy/a2g7uABQH0dTDF4nmQ4qOoQh
         HxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449015; x=1797053815;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkyWf4kqZj6nJJXMnusguaf7foRd2ZXVV5ePTbtQ5Gg=;
        b=11trmIdNAuTArqL6eJNqxs1yH/CmVMQgzpa/bNXXEp9iviklF5KzqhMuQ70j9Gty1O
         pkBzmM2AhFwcZP19yr4Ca+zlODawJHQXaNQly7VMRRKG9FuncMLgGA1ozZT1Z132GjXV
         1wZi/8N6MeccrqZb9xdFDucCl7ROQPMvis6ji3Ej/TCxcmfASEYLhamvdzYqqndJolxb
         76Q69nTIStO5Dqkx1kAAFo1JvXvcMeXJ+EoxPShGVf3CNTQpFOsAVrMUFn6NydT3pPF5
         /z5greV+2NPosEaQiTj7fSAq3zRibxjkjC56Clh7SR5JLGduax9lxo2SWVvCVvFdCVc3
         dGMg==
X-Forwarded-Encrypted: i=1; AL+hErG3gQX0S4LJH9bWjzcyYa6OiKngqygZTvVsnP2AuzyI9U+ICNGA597mxRtr4b9tyZKetIHyf0dmwxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/O1zfhXxF7TtJlxT2DUqgenAcAPcqZtTGRf6xisfbT2BYcWci
	8IvmhPEwEBATMvNdEf7X2aIIUXOJZCz1B+6HA6/cA1cueRKm3tXLq/aqIgJkHNw+jZ9psajdaKN
	K6N5mBtreMXYDQWfoM1L1FjE0gNDFvPllOC4aPTS3L24vaDkR38l6a2LQbS64FP4=
X-Gm-Gg: AZFdTZem99NsFpiVu5ZnfmisSAwbWQ+N46ZZBVrr/nfW74dS3IvSpyUUd1xrSa3i7Tn
	lCbVDtbgVCCvXBR+RT6BhKi9dDjZZrMjgYBQZQVTGVa6E0ZlI8fOFbLGx/HUbsjKVibsEDBbojW
	hYrI7PgnOjrbFFpZDEKj80JvSpQ6vAAMzHtAG/0mQ3qh+ck/iUOvYPf/wONoKD+Xhp3NRwYwAj2
	Zflno+bH9YU+PgwgWY1TU12KV8JHkndBJZ3KQzWVd9nVZeICCk8ZObw2gZ7B02IAFW+oWZbrdd4
	eZJ87nsDJa3lihavsG1lxoZicbUxsNY0b1TMD9jch/ZtOPAyUIZp9k4DER6zhtQHmQUgbz5GLAN
	qd/GsV0QRfA9rjbRDLIPZhU/Bay3W2+yoQoo3UYJQ3/zll//tyz9TVNWCkHiSHn07a5q7KJwUmS
	g7e3wV+yTztQ==
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010805ad.39.1796449015278;
        Fri, 04 Dec 2026 21:36:55 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2e9:a090:dd69 with SMTP id d9443c01a7336-2f1ba1b4b9dmr37010475ad.39.1796449014619;
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm22713765ad.60.2026.12.04.21.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:36:54 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:49 -0500
Message-ID: <0631148803151ec032f09542477758ec.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        James Morris <jmorris@namei.org>, dri-devel@lists.freedesktop.org,
        linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 05/16] phy: spacemit: add Innosilicon DP TX PHY driver
In-Reply-To: <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-5-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: ILkzn6y3zkXOi6j_08c4bO0ktr8h5gN_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX8O2z/9dODt0P
 Cv1NqsblZamHQvxxuOxe1yJzHHmsR8MqlOsOGkVrEu+LAOUxRTT5w2IMpmtBLWofkevFMIH2osG
 pwZm1N4B3fAmVPDKf7gjAV2BzlbVf9IA772ONkkpyBdZHm9Pz8v8nwCnJkKwPFsVYue4hjdu+pk
 Y2khMuTXF11TcD/ysm6x+dpCXYaG9XWJAZxvigBc2B4Rh8yGs8jyWzHv9o9qXDhqS370IJ+x7CR
 ijx2WrQZc5uYpE1BRzxxX5tzlwouzOMjPUZp4NCeclLq3jOU3W6sNu8ubN93137kY8WUJLQqHVk
 UZKhjZ9ZZ0kTvQVDFxMcJe7dH6zqmsQu1nin2y2Ayx12MGUshfLScU4E6DwzVqXVdDkSFR35SsT
 olKowejJQZjNcfOWaVUHGKtT9r6aDnlMzDq+bVPYAo4JB86nDgtlwxd9sa1TsU2iiNH9X0t/AaJ
 m+iK4yuayR3qsG19tVA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b13a2f8 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=5S3CA2cioSLLhwxDJU8A:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: ILkzn6y3zkXOi6j_08c4bO0ktr8h5gN_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyMiBTYWx0ZWRfX/Jp7b0Vg6Fvj
 md2li/f7j6YLmof4SuM0CTsmoA9UyXBXDrAajTuJsjb44oz0V3Zag6e0NrWgMOrK2dRg7SNjXC8
 V5/dtJs63Ih7FwyS14n63A/VtiifDQU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050022

Hi Cody,

On Sun, 29 Nov 2026 20:32:17 +0800, Cody Kang wrote:
[...]
> +static int k3_inno_dp_phy_power_on(struct phy *phy)
[...]
> +	/* The pixel PLL may only be started once the MPLL has locked. */
> +	ret = k3_inno_dp_phy_wait_mpll_lock(p);
> +	if (ret) {
> +		dev_err(p->dev,
> +			"DP PHY core PLL not locked, pixel PLL not started\n");
> +		goto err_power_down;
> +	}
> +
> +	ret = regmap_write_bits(p->regmap, DPTX_ANA_PREPLL,
> +				DPTX_ANA_PREPLL_PD, 0);
> +	if (ret)
> +		return ret;

The error path above goes to err_power_down. I see no good reason why
this one returns directly.

[...]
> +static int k3_inno_dp_phy_exit(struct phy *phy)
> +{
> +	struct k3_inno_dp_phy *p = phy_get_drvdata(phy);
> +	struct regmap *rm = p->regmap;
> +
> +	regmap_write_bits(rm, DPTX_PHY_CTRL, DPTX_PHY_CTRL_XMIT_EN, 0);
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_LDO_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_LDO_D3, 0));
> +
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D0,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D0, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D1,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D1, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D2,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D2, 0));
> +	regmap_write_bits(rm, DPTX_ANA_TX_ENABLE, DPTX_ANA_TX_EN_DRV_D3,
> +			  FIELD_PREP(DPTX_ANA_TX_EN_DRV_D3, 0));

Why not take the same approach as when you init these lanes? Instead
of turning them off one by one, turn them off in a batch, e.g.:

	regmap_clear_bits(rm, DPTX_ANA_TX_ENABLE,
			  DPTX_ANA_TX_EN_LDO_D3 | DPTX_ANA_TX_EN_LDO_D2 |
			  DPTX_ANA_TX_EN_LDO_D1 | DPTX_ANA_TX_EN_LDO_D0 |
			  DPTX_ANA_TX_EN_DRV_D3 | DPTX_ANA_TX_EN_DRV_D2 |
			  DPTX_ANA_TX_EN_DRV_D1 | DPTX_ANA_TX_EN_DRV_D0);

Guodong
