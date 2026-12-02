Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195640;
	b=PF8FvhSI9AeJiINlZF2SoTf4xJttQUW0QbL5M0x6hEoMjrpQ10aiqSYQeUbDgg6Rd/EV
	 ZrnnlrTX4fmCsUZ09bxk3PLPm9K55DQnq4DKLm8WSk8NYuwOD0pP4Oj9FCSC6Hkgb+WUm
	 hbO/ZnuctsEsXx/Yczbqpm78oENVPIRx7DpNFMLmNBt1twJddCNfLZgzv0QCrIDtnt89W
	 MonXG9yPAhiWbo0yZn+Jij7IZdMnF/1MOD1Nz3ZSpBY/orukcXGA8mM3rTC+h3+Hb9uFX
	 hXSvloIpNhVcmno1IrAv27CGQ57zFJ2Rnr3t4Z2+GLTTi93SfRVZGuCIH4741KWFFqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
	b=DhXCF//eaZyyvQ+7ftHriYsi7kmgFyfntJv/lbDku0I5+RqktiRiG0pOS9UpyRDMrt72
	 C9LMfb1HAsEwH9XwCFud5PHK7lZXt841zeClSyR/QvlYORdid+w/i/ZnzClSDPXbEnKM8
	 Me/78NkCmp3YxRRQwkPkNP0pxMV4BRnnIZL5Q2PUAJLGr/kv5S9QX+ECfWYt7nu3ENt7z
	 cB9dkqnbUVnocuxf3403ZXuOKySA2n/nXs60McRHwRratOyZGh35k1hDxYzaR87bWJWQJ
	 V9vGlzt2a/e7LbFUk5xzxu3GiIdF+dQsHkO2IZQNslPIDaaX0f445wihjx47SRdZRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cNUzzcj/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90408606A325
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90408606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkpddyAU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNUzzcj/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMq2672594
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 07:13:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=; b=VkpddyAU8QJkr4o9
	rNjvYoFI379Ge7trgEIBI/CyFcILOch4sDGRDIWGlY5/p3TBJbEIFuFOYKqt6Qbg
	3zv4/JRaUdelmxRZ/CxvI5WQFlJyLG4tDpT3CuKnoADE1kplJ2T3/mM/D9HaVBIr
	C2zrJVRaKJAfE8Tk9GKJLJjQ68u0KXK7NvE+rHHVlmQCANS8NNuhYr0EohuQRZIR
	uNyBJwN5M2D3UUN4G491rZd4bbRYGvgPy2exZo13qwsKu9Ap7XurVKL1kqirGdC6
	E2ZszzllhThxzfwIfeQtrK6NZFZzFgfZ1p3pLVXoRm6IRhmRZxHe5OsEQuKy+m2c
	PkzajQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm28w5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 07:13:51 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92114c39cadso231582916d6.2
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 23:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796195631; x=1796800431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=cNUzzcj/+OEEdfLgreW05YPpISFL/1v4UfQn4oG36NogI5IZk9iIv3297iDn+C9+hK
         7LVQ5u10Jf5UlTezfDxdUwyhkAqxZiwgpgFIQnZ2OlvEXqfdHbyTlQdbsDfheX/2gT9t
         pq7CDZCjM4dFHEXtrtauTjj0W0MFU9/oooAH/XIC7FL36fvcqf3lUjfU5eq+lMD5wMCJ
         L0RVcshCR9NcdL+PAXmPvGamkywMSZwMjkXLOGRACNoCZE+cHy9WyaxP+5snnBMDtXBY
         rbwsWINQgaRwNURwUCA2yXmZOlve6+7gx8qvRXCyTedJ8fygcWloRutSurVxAQtmJTRL
         R3Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195631; x=1796800431;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jodT8uWb6FT30xVmP/LTiZD2BxS1N6uqrdSii5AFOhg=;
        b=p/AL5dyw/VI6nTp7kXFPzg/fzjOtF+r3tpCoBzsDEQS1ND1FhYTCKTQDF+ZFeG4uqG
         UxZ88wkkGgeoWhdW76vI8LtefNYYDyQ3K9Fi2Ln6J+mweLyxHxhXw8xUZrkP0GMeBF8D
         N26XV9grzH8XGvhesHmIjP9uRMHYtcpLTChDJfkfnsjFznf1Iwjc7VGIshjICHN5luKn
         C8u4oYeJbczaO4FaDXiMOz2ijdPgPghGKNXJmgEhlxkZ3YDm/IrzmdGGTxDXSZEaHY4i
         eCFNmunuo5csfDIp86jqdMh173xFA7DZ03qpzy7rGJJwRjxIaMR5huEkz26gFijIJmjf
         D4kA==
X-Forwarded-Encrypted: i=1; AL+hErF6waQSjuBJ6u+6fgjeqqcB3jmy6oeohNIjlnr5NLWz1pE6rjUle7h302IEdKY6YgoB4vecJx4YQbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SK4FblhCzol8+A/hjrUJqwR/uWe+5918XGRiDUHzkAOaTYHD4
	lEhcOO+D6jC/S2IYaP4MTc90VUkn/0QXTOoyGn/T+dl3H9aiC4eGkSsNWO/zzOzNuLnONDoBQYL
	cjhS2SA80fF8YT5zhyjy4+X/DlTNkbPePDfXLNF26Di0fbYL4QNAxQz6ic/KnBeY=
X-Gm-Gg: AZFdTZcMggJZLUhM4sz7oHcHN4/Pwkc+A1ngkshWOJN8qdgZZhgrb66HcQm5IPK/2M6
	9+clzENX9tHtM+15yn3KiCGbf9bOkZQ9j0yeecFcrQKIlv0W8zqdBDa/21oTeIFGWSws/w1wJVe
	91wm1zfZDT0dNCPWGacH4HGdGH42tLXbpATqIqynzA6+FX7Kis1xGYE+5d7zI6njbeTZU31hD28
	iv714ao1H0nnvtGN/46ApgByAeZzM+Z531Lw01xugMxOD+c+o4FXzbar/2j+fA8vBSBxTN33kRz
	aBCO17WXUKqLJ48MIhwHzSbSAbMmurpavYp0wuAsj0RUgEe/ywkoWanYT64T29BkjtM/LppodRJ
	Dj5Wn5Nt3PMp9DV7CSAQcaMr3SI+tb2NGMtMWc2sESh72XwXXwXnXIwWoAmaU4SLGUGUydlh0oe
	mO
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768664985a.65.1796195631211;
        Tue, 01 Dec 2026 23:13:51 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:93f:57c5:3e38 with SMTP id af79cd13be357-949bab0d48emr7768663085a.65.1796195630757;
        Tue, 01 Dec 2026 23:13:50 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm75185325f8f.51.2026.12.01.23.13.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:13:49 -0800 (PST)
Message-ID: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 07:13:49 +0000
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        prasad.kumpatla@oss.qualcomm.com
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfX0qtfS4SvXucR
 3GnPTHw5uZbgrSV3gKd+Ex+X3FrYBgpcc+LSq8yKsDzaRBMDwjEbZTuq/Q5zoWKzrHzlifpoGmS
 obUgPbMvBy7ojdMskGzlgVH8xa3JcGs=
X-Proofpoint-ORIG-GUID: FgaOuL2jpjpb4wNH9fW0Dm5LpkwJxs5-
X-Proofpoint-GUID: FgaOuL2jpjpb4wNH9fW0Dm5LpkwJxs5-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOCBTYWx0ZWRfX6DMz7hJ1Aqo0
 qO/OsAyHL22uPzg8g0MTRATGFoo/CUs/bArdcQckGFWMsBt5NmtnmuBhQxjMFcD0HCKrHHyXIDg
 cflN0AGl39GnQIdsoc1IH9EL7BlzfxBz2W6zlJSUneOmhdC26H3uOaR+sG6atIdAxP7DcCb7PG7
 UW+jMosrCmJFWkRt0fkfD+bLFzsBpX0t404Wlmi0VZDo0T0AtxnZanajTHmHt4nDEzvo+NEiRKj
 JIgI4GeMeCb0L5QPVgISZDy7ct5Gf+HpMNy8PkhtVU90rq8SEapVV2rOjEUz5I4nIU+joBdvJhi
 01ZpckXSPOBsZvmuzTCRWXodzsDbAXXPshwomrXO6CSmzg7rca41Ap3b62pxA7/YAb7ti+DC3X+
 3W9a3DVPh0AuKd6mNo03Mz/yJoeUJ5/aNp4cKohOvw/xqocypjJxxj4yC+ktvjxa47Kj6Wl2o+x
 Q3fXVp5XQrZ1JNURQpg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fc52f cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LehUhHGcymRZP_ZdWPIA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020028

On 11/30/26 3:34 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> 
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
> 
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
> 
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
> 
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
> 
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig        |  15 +++
>  drivers/clk/qcom/Makefile       |   1 +
>  drivers/clk/qcom/lpass-va-csr.c | 210 ++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 226 insertions(+)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index e6c58e8b1849..f4f4b48e1e5d 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -2159,6 +2159,21 @@ config CLK_GFM_LPASS_SM8250
>  	  Support for the Glitch Free Mux (GFM) Low power audio
>            subsystem (LPASS) clocks found on SM8250 SoCs.
>  
> +config QCOM_CLK_LPASS_HEARTBEAT_PULSE
> +	tristate "Qualcomm LPASS VA CSR heartbeat pulse clock provider"
> +	depends on COMMON_CLK
> +	depends on ARM64 || COMPILE_TEST
> +	depends on PM_CLK
> +	select REGMAP_MMIO
> +	default m if ARCH_QCOM
> +	help
> +	  Qualcomm LPASS VA CSR block contains the rate generator hardware
> +	  that produces the HeartBeat Pulse (also known as RateGen Pulse).
> +	  This driver models the rate generator as a clock provider so
> +	  that consumers can enable or disable it via the common clock
> +	  framework, and it can be used to synchronize the start of DMAs
> +	  and Codec Interfaces or as a periodic wakeup source for the DSP.
> +
>  config SM_VIDEOCC_8450
>  	tristate "SM8450 Video Clock Controller"
>  	depends on ARM64 || COMPILE_TEST
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index f84d7343a3a4..89cdc43a6b03 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -112,6 +112,7 @@ obj-$(CONFIG_QCOM_A7PLL) += a7-pll.o
>  obj-$(CONFIG_QCOM_CLK_APCS_MSM8916) += apcs-msm8916.o
>  obj-$(CONFIG_QCOM_CLK_APCC_MSM8996) += apcs-msm8996.o clk-cpu-8996.o clk-cbf-8996.o
>  obj-$(CONFIG_QCOM_CLK_APCS_SDX55) += apcs-sdx55.o
> +obj-$(CONFIG_QCOM_CLK_LPASS_HEARTBEAT_PULSE) += lpass-va-csr.o
>  obj-$(CONFIG_QCOM_CLK_RPM) += clk-rpm.o
>  obj-$(CONFIG_QCOM_CLK_RPMH) += clk-rpmh.o
>  obj-$(CONFIG_QCOM_CLK_SMD_RPM) += clk-smd-rpm.o
> diff --git a/drivers/clk/qcom/lpass-va-csr.c b/drivers/clk/qcom/lpass-va-csr.c
> new file mode 100644
> index 000000000000..b4257e8d74e4
> --- /dev/null
> +++ b/drivers/clk/qcom/lpass-va-csr.c
> @@ -0,0 +1,210 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of_clk.h>
> +#include <linux/pm_clock.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/regmap.h>
> +
> +#include "clk-regmap.h"
> +
> +#define LPASS_RATE_GEN_CTRL		0xd000
> +#define LPASS_RATE_GEN_COUNTER_0	0xd004
> +#define LPASS_RATE_GEN_DELAY		0xd010
> +
> +#define LPASS_RATE_GEN_MAX_REG		LPASS_RATE_GEN_DELAY
> +
> +#define LPASS_RG_CTRL_EN		BIT(0)
> +
> +struct lpass_va_csr_data {
> +	u32 counter_0;
> +	u32 delay;
> +};
> +
> +static const struct lpass_va_csr_data hawi_csr_data = {
> +	.counter_0 = 0x960,
> +	.delay = 0x16,
> +};
> +
> +static const struct regmap_config lpass_rate_gen_regmap_config = {
> +	.name = "lpass_rate_gen",
> +	.reg_bits = 32,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = LPASS_RATE_GEN_MAX_REG,
> +};
> +
> +struct lpass_va_csr {
> +	const struct lpass_va_csr_data *data;
> +	struct clk_regmap hb;
> +	bool hb_enabled;
> +};
> +
> +static int lpass_va_csr_hb_enable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +	int ret;
> +
> +	ret = clk_enable_regmap(hw);
> +	if (ret)
> +		return ret;
> +
> +	csr->hb_enabled = true;
> +
> +	return 0;
> +}
> +
> +static void lpass_va_csr_hb_disable(struct clk_hw *hw)
> +{
> +	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
> +					       struct lpass_va_csr, hb);
> +
> +	clk_disable_regmap(hw);
> +	csr->hb_enabled = false;
> +}
> +
> +static const struct clk_ops lpass_va_csr_hb_ops = {
> +	.enable = lpass_va_csr_hb_enable,
> +	.disable = lpass_va_csr_hb_disable,
> +	.is_enabled = clk_is_enabled_regmap,
> +};
> +
> +static int lpass_va_csr_runtime_resume(struct device *dev)
> +{
> +	struct lpass_va_csr *csr = dev_get_drvdata(dev);
> +	const struct lpass_va_csr_data *data = csr->data;
> +	int ret;
> +
> +	ret = pm_clk_resume(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_COUNTER_0,
> +			   data->counter_0);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_DELAY, data->delay);
> +	if (ret)
> +		goto err_pm_clk_suspend;
> +
> +	if (csr->hb_enabled) {
> +		ret = regmap_update_bits(csr->hb.regmap, LPASS_RATE_GEN_CTRL,
> +					 LPASS_RG_CTRL_EN, LPASS_RG_CTRL_EN);
> +		if (ret)
> +			goto err_pm_clk_suspend;
> +	}
> +
> +	return 0;
> +
> +err_pm_clk_suspend:
> +	pm_clk_suspend(dev);
> +	return ret;
> +}
> +
> +static int lpass_va_csr_runtime_suspend(struct device *dev)
> +{
> +	return pm_clk_suspend(dev);
> +}
> +
> +static int lpass_va_csr_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	const struct lpass_va_csr_data *data = of_device_get_match_data(dev);
> +	struct lpass_va_csr *csr;
> +	struct clk_init_data init = {
> +		.name = "lpass_heartbeat_pulse",
s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

> +		.ops = &lpass_va_csr_hb_ops,
> +	};
> +	struct regmap *regmap;
> +	void __iomem *base;
> +	int ret;
> +
> +	csr = devm_kzalloc(dev, sizeof(*csr), GFP_KERNEL);
> +	if (!csr)
> +		return -ENOMEM;
> +
Pl get the data here.
data = of_device_get_match_data(dev);
> +	if (!data)
> +		return dev_err_probe(dev, -EINVAL, "missing match data\n");
you should never have this error because your dirver will never be
probed without the matching compatiblity.

> +
> +	base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	regmap = devm_regmap_init_mmio(dev, base,
> +				       &lpass_rate_gen_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "failed to init regmap\n");
> +
> +	csr->data = data;
> +	csr->hb.regmap = regmap;
> +	csr->hb.enable_reg = LPASS_RATE_GEN_CTRL;
> +	csr->hb.enable_mask = LPASS_RG_CTRL_EN;
> +	csr->hb.hw.init = &init;
> +
> +	platform_set_drvdata(pdev, csr);
> +
> +	ret = devm_pm_clk_create(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = of_pm_clk_add_clks(dev);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get vote clocks\n");
> +
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable PM runtime\n");
> +
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_clk_register_regmap(dev, &csr->hb);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
> +	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &csr->hb.hw);
> +	if (ret) {
> +		pm_runtime_put_sync(dev);
> +		return ret;
> +	}
> +
may be just add err label here and goto from the two err cases.

Once those are addressed.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
--srini
> +	pm_runtime_put_sync(dev);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id lpass_va_csr_dt_match[] = {
> +	{ .compatible = "qcom,hawi-lpass-va-csr", .data = &hawi_csr_data },
> +	{}
> +};
> +MODULE_DEVICE_TABLE(of, lpass_va_csr_dt_match);
> +
> +static DEFINE_RUNTIME_DEV_PM_OPS(lpass_va_csr_pm_ops,
> +				 lpass_va_csr_runtime_suspend,
> +				 lpass_va_csr_runtime_resume, NULL);
> +
> +static struct platform_driver lpass_va_csr_driver = {
> +	.driver = {
> +		.name = "qcom-lpass-va-csr",
> +		.of_match_table = lpass_va_csr_dt_match,
> +		.pm = pm_ptr(&lpass_va_csr_pm_ops),
> +	},
> +	.probe = lpass_va_csr_probe,
> +};
> +
> +module_platform_driver(lpass_va_csr_driver);
> +
> +MODULE_DESCRIPTION("Qualcomm LPASS VA CSR heartbeat pulse clock provider");
> +MODULE_LICENSE("GPL");
> 

