Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994213;
	b=wQl67A6Lpcejr9O9kjucbuFcclEE39ESlv1xj/rq3SPJIdRn7Rm0r/gHqLoDvGEQbXKr
	 rTIJ6LeXlyFUqEseo+zCCKM5mz4UOWi1Sxud7R2YxgpFG3uVHfJUz4bdvxwqyDIvk7Cbq
	 K/Wa37WX8ryP0spPOixxdSVUaHHpmTn3zDJ7MzW3NGphjuod6Ypx+fUXP2xK5kMJKJH1r
	 tGQTL8z/qkQsgje6cxjzQsF8Gl3hD7bJJrixmRI1/vmqt6l0VncS6fR9Xt8mFrA7lCfJq
	 uJSEZaKM4XNX7Li5h1g7zIT/tmtuXYnXKJq8uJjEsCOuzGH1oTvMmZESndQOxMnWtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
	b=mnTAvyiOMK1XfMD+Kj0Q/DeIo7CJnFaX3UO4xrj1bHTuhb1IeWY2O2O2vq0PCUtTJcPd
	 ySNmPUgH57E0huw5GB4nEqFbaA1dKqOJ8IIZkHvpqwMG0rlN/I/R9tcbL+MqWfKydrYSi
	 hh0ELTA1OS82NhxkAozxN4qNhkKvkXJuSCBpyqIWYA+AJq0U7nZo/N3KeGg4zNbCQlhyY
	 31KjxERfKqAwAb4R7uPJbFn27jnIdUAxOP+TV4zO2ZH9jKTeW/dn3UhRjl7KCbDfKU5qw
	 9aA97YSnWDx7tcgpvIPtPTmes6M0SiA/wRTMdfVfJgJfo9m0veDCE5X32KzvHWtn/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959D2606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFaAo0oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TwiHSZUa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGie2380588
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=; b=AFaAo0oTFDaOgn1e
	dLe+tC1pGyMH1jAkLvHY9yrs0xfoMf1plfZKDpcfz7Ne8jnkarFx7t7q8yEd7be7
	IeTa86NtaIPNHEkujkQrNNQdRABOKN7/IroCezT9DHzxTEgHBv1DRJUSMy+0o9Tk
	KLPQqBTUS0xteCdycos9Yswq7GmubK30+bsVNUL0Dz+PxKBiSu7jimqlV8hMfZHY
	vdy2RYKlVwCh87oRr+Z3KG4+dMmEoUALZzyEqpGUhaUjRub5qEDCTy+JozGRollg
	T20kjODih7xiRqF9ERq7uBcVkcUbRuqCtxCvZm/WwQUedkUlCaudfK50gcsKeK5X
	xDq8QA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbaf8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:03:31 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so18681137.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994211; x=1797599011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=TwiHSZUa8wjJCQq1cVQtm3f01dUOn8EEg7g2i+8S/DA11EV1uPDiHHSIGu+yo0ofgo
         qAcT+hpbDcq9eB8TMXwsD6cms+QDpW538MfQ0opMzWfgBFmHZPBXqXAk+fHCQD3c/RCk
         yGCzuNLpjD6BveAk3p2nN/0ggsF8Z/HmiNd9mJ6jzp4kl56g2JmGH7d0bLvfuUJEG1YA
         b/e8fXs3JksX3tfL5Kli18Ko1Qj6pTgjewmQptvscSAE4g3Vz2WNPtZhS0KVaAPtAprw
         1TbtKyuGe1FnHFZtxxXRcHMG5cTlprdh3PxeF9enUO7ImsGWcWYu1ILbM5i25k21UG4t
         rZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994211; x=1797599011;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qxWLCDUbo2MMfWuK2SIi+vzl/q32EnqCUK391jiA+84=;
        b=nH2vWjDguSwzHO/OP86lgStj8a/ZeypzvwqoPE/nGSInWPkTxBguBuFBt8YyDLjnEM
         68OFuZ/AYGWPXfKEbxRlPBUCp6+9QZ/atsHEBu1o7w5Go+vS1ZTmqZfYcMXHv3FTQqES
         tL5KkgE8pOW/Hq4JPlpFOLMgK2hIXZthrvoU73vPwDnU2SCo1xo2Au6c/x4Nvj4xmL4m
         98ezZoGmo2MmnP+s7yQqy3iFtH3dcfYZzLICdPmI/TUnwlHesoCqxhW0HN3nV5RaBJTa
         izJjn1FJntNzE0U8lm1TXZ96rNaS/bm4qv+j1ryfCFxWB2HFkPVPyCKgboW1A/SqduyL
         a5tw==
X-Forwarded-Encrypted: i=1; AL+hErEXT8gSuaSSHUTtpvDtwN9UrpzfzMj/BMD1o0ux+ywneeglCcQaILTLPNXHFrLcumIrKd9UdZwbR08=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZy5VEdCyrffdpANwtuBaFTI7fNNK5jIs20aly9bP8+OiPGPxQ
	Psza6I11yy7eu83KFyRwnKVAIHN2IIhT08gVYafACb//2v+D9/XiUx2L59vOaotX9cni9VGrgUr
	qK5khJMboGD8v8Zk5bSZ+hW5TOf3Tz7uqJyGGfEjOTALgS27RrmcFJtufXOEApfs=
X-Gm-Gg: AZFdTZeGEhlCGR+hJkeentZ5bvqNt1Ogq1+W3lWqZkwUr9S8Rb1ju0oxhvD7QpNFH8Z
	HrMsHl6nWxnB0tk4qJod8TkRDUj8n+Zm9YDyKT8BH39h9DHl7lZK8rmfReEWxsmbUPly8fJYEig
	idIthRalXEOMc8XStZr4mUJjMw0jCFr20tGz8O4BsG0UMWRQc2w7ewu+O0QUqofC3p0WEhHTUo1
	zlZxA4oJJBCQeyediXLRKngzLxjtCVDXMKhI48W/3FN64/Hl1RCXz+V0QtRChjcscRf5gRGCMVy
	VyZfWn3v8qyAGOv5zkBLmzAxFMIkfEjjcMHywlojBZW4GuhAYS9chuVOrlLPnu/Sh/DAU3c3OHT
	TzO3bLPeqc43gLtVToNesWrezqOJYRuJvKGWpxrH0BmdzHwgPkL8cjymObVufwaDMZsDuQ10=
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229698137.3.1796994210698;
        Fri, 11 Dec 2026 05:03:30 -0800 (PST)
X-Received: by 2002:a05:6102:6417:b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db7345caa1mr1229600137.3.1796994209890;
        Fri, 11 Dec 2026 05:03:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160a381d9sm677849a12.24.2026.12.11.05.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:03:28 -0800 (PST)
Message-ID: <30ade22d-d642-4235-921e-5a83c221f765@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:03:24 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6pGKwfBHL2n+
 cXvb9K8xSfggK5fezdp47TTQGVJZeSJgEZRD5uVSGHBSCQ2GqMo1VibG07lotjpnvI1ydbhEBVr
 GJP4TJK1xVB8FXa14U0gi0qjrzaAR4Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9v1I5Vhk9goZ
 9eYIsi4xDOK7CgePCNiT8yekAOv2BiKAnkDUeS6sVjWK1KFBxti4mW/RwT0Zf01L5v8dseIZank
 z66rnLJ4EUt9y0foG/4J3u8E/KdtP05R7sxBv4fPAZGjB4Zq8305/bTMJ3naR5cEUl3rbLuEMZW
 P9odYCXOYv3jPBf31uDL1PEJ5kyKIOAYotrStqti6Mcge4j9rN0vEJeeLBsTxVB0QwEHy4VTW+0
 dQKcdj4K5X6UbPFS8zLmLUCa0K8mfNjw1uG0KgjrBnd7Q3IAd0+v3+9b/ayxoM3BVMugrdiB0e6
 JylSKjs02B+kSv/kos14+fq+Lj7tPoOC5mXp1UNnLuCS72pYWDWSRzSAG7XAGkHMb+5Ey0L8dGg
 rLI6IjnRufyTw2DY51LCwywAALfSmWPw849r3U7tQm/pWGaoBYleDyeqIXGhpjg70fBrRsJE6Tw
 Gqb2gjJuYmf5TTIywRQ==
X-Proofpoint-ORIG-GUID: tdMaZIjJTsi79A4iYFBcHZxUhS-DJAOG
X-Proofpoint-GUID: tdMaZIjJTsi79A4iYFBcHZxUhS-DJAOG
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bf4a3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9W9U_xOxHLDOchfZAFIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> From: Prashanth K <prashanth.k@oss.qualcomm.com>
> 
> Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
> so that PHY can resume without losing PHY state.  Allow it to turn off
> when init_count is zero, or when set_hwmode_dev() isn't supported.
> This allows PHY to consume lesser power when nothing is connected.
> 
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> @@ -16,6 +16,7 @@
>  #include <linux/of_graph.h>
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/reset.h>
>  #include <linux/slab.h>
> @@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
>  	unsigned int pcs_usb_offset;
>  
>  	bool invert_cc_polarity;
> +
> +	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
> +	bool toggle_gdsc;
>  };
>  
>  struct qmp_combo {
> @@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
>  	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
>  	.vreg_list		= qmp_phy_vreg_refgen,
>  	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
> +	.toggle_gdsc		= true,
>  };

I believe this probably covers all PHYs supported by this driver?

Konrad
