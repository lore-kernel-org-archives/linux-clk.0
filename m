Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558177;
	b=aBgiD3t0++/PGstJn9Tar3zhNokHZ5EHs6av0R7P/XwYfUqjwbXIKIyviWIFiOz7yCWT
	 ckOAsNghe+uHP5QTkrQCTdNlb1zK5LUeYbFKDXBB4iJ+Wui6d4UlCybMQWQZY0xWkZhuo
	 3aZVR7y8pMYdwdJUHSzNylp0ic4erQ9AFc0X8IflvFu2SACEWj/Ht+qsrvfmACgZkapx/
	 Cd30ZeWdiVxLo1KgWfOxPbCQHg3Fo+oy2NawVwJnKMHio9B7FVFpbSDujsd8plD0EU8/7
	 38Wi7MJN/qqPqx+XzBED9uZ/Ja4jvvO4M/Af8qFMeUXTuVNrzcoRDCYQGH78qJWU47w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
	b=oRNSCHmJsS3CjW4VsZd4kAJjLUxdaAdfIt1AcN2z8cPWWsbBim5HlRQXuk9iELF6eIyZ
	 Otp7UIvQV222MMTVupNrrs7Ejj54PmJTBDuzSd4SKKpx7ch/gTrEj+QwKg46ajb033CZr
	 QziNAMJqxHnbFFnRtrp9DfF5An41hKOi8ZLZBjJTqhCDZIYzQxuEh9roUEmC15fRtiQtI
	 NgWiY2/WAFZnOvBs+pYhCmIhbNuqtghQ7tPZ3wtshlkb+zVDBYPoQeEykKxHzImza/Sry
	 H2VpE4/NqPcuh/HfcggjtWKwxnNy326GYM7ZzSsitWB0UJzeF1AWudZ8GMP+14skeHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F2F606A684
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F2F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkhni012032
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqbrxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:29:35 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so7446801a12.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=D2/6+AsutESudXmc8CfhizDdYF7gKH6inImz0kVTmNBuOAd06bdrnLWTZkq2zpeM6j
         V90H6JCQMZsAcegsD8l/zH50GQ0KO2UEvpEybYcJvvMpd+QUwQ5okUOYskeuxkq+dzx3
         vPgFZZHqA0f3OVkAhHquNtSzkEruZ+0w6PWjSySocpK6sWFZIAVQoFqOZP4EYtforge6
         seKBvmhdCyQz6tfOEjUpkuyRHegAfozXy7kPU/mwjSkfQqTbVrUKL5OYvkF8adL2sZDj
         i9DfTrFZTbzgiMs/uu0mN7Nun0buKVB/LpB7lGxFkUMQakOdaQwNx1PhvAYN0fmXU6og
         lM6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=/N3E851mGo892aQ70xhgW7Ca9FByYTNfCaET+YDycLo=;
        b=RXY714CDBYnQjbg52Yi24eTwL20OKhOu7O6QwrlliUGZufHI0ryLIaZ+zg9Yn9A/YN
         o1q0XoJS9sXCy02CZiUMEWR4F1lkaWi4eOol+2v9hczbeBpkN9pXhopg8noCdtkMkE0N
         0un4JOQ1KOWoUT49ovJ/D7E0eV+GCyqr21Vxy8ZtF7i8lTzV68ltvbxHWM9kusnGntBh
         5fo1wazDvwZVJtUyqWfQq4Eg3IvoUW78qI6wFOI5KuC4LaRriP5h6f8I+0qEiUwSDaui
         31+2p2jASU1aQUxYC+WxduKCxQB12jUM6ZA3LCws36/Bb0sE9NxzXE66uu9NfizupVM5
         qbwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=Lym5beNVWcfxyoiILqfSvL48mF57VNmeytMXK4azqiosTd3QcR3niGX32t2XWNnxJD
         KvrvHruDZTL9pjhevw9VBGUUbVHZH0HfZsxWk4GWoOpzwSq2QHmYfKaxNa0AW+doGc0h
         y7C27XRlf1yjk6ioaDGkXnhkj6aruyHfAif+i4ScIwXvc1FnqVLvzfj/LXeyc9ZAqW14
         KpcAFgzyFnGD2aKY9/zQ8RxuLg8XWr+ZpL1SrWmtePbkFv0zy+hNViz3eiVe+HhRPaG0
         TFib9cmxc5lfAQ0kVFqczly0cmCbaF6ietWuBw/X8nV+0n5qpxSAayHKrGXW9C1m9BQY
         3ung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=gvsjt2f296WCRNHE+jkOZj2dPoNGTGbZL8cTEf+zphGCFQvI9MA5gAou4y+p3vNCAE
         B1/r9iZzWZ0xXgVTSN5RKPx3JELbgoDvJY38aMTFaEPVu/6N/XoBO3NGDkPH1ljWY27D
         3xfyVtjL0OpvI1z+NZUQ8/Umwm6dv6xYplwLMD6u9oVkvIqtEVhQEttzgaHyXXPItbBK
         xXIdUYfwTMxO16BTRtblVcOjty+gLX2MtJ9SonkMZBzl5xQMx0OLv8QsvNAPgDMf/RMT
         U8K9Wolo1Z/WG1ckrPxBx2J0SsjDEdwqR6r5OlkSAShCi47akLuVS4UIZQ5J78VMagmA
         v0/g==
X-Forwarded-Encrypted: i=1; AL+hErEAHFGVUpkaV060gur958W0ky3faz14RpwlchXWd0VbS1coanlcsHynCGCzZJ2mk6oIWceb+TYR984=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq96ZcswS3cplpmszQDVzNaxUtNZr9EuuxeeaqZKLdYLQAee4A
	TICwK9CtzCEJ8iUarb6dercOFsM/wKHKwso2eOWrgbhiOOoPCGggJT750pMf8eFthN6RiCS0ukD
	xJ15WTlPAukttiwdAt7YUd09Nmbnu94LtAOgY4M995TZD551R4VHdefiqgib4PEaQSesvj2OB6c
	ZDqXHPnZIXGTWxSJeN1au9wZuXhtGN+9ePvS6tiw==
X-Gm-Gg: AZFdTZdrTDGl4v/pJ89YTFyjFf90t+ipFb+svPaFkNFyXPTNeIHF4uj2RxXr2AVFj4e
	NGSfzwHuAIPvPk7Eet3pICGNAFPN0CzQJXfku8ckhDIi5T0TEIE5WlQEWO+RCzdbHySNyHf3cJj
	n/MIF3VCfwmr8801bpCQzfG8t7RjGVVyHJso5Ek2ZP2+UQX1dDbprCVgF+/ffutbrFpYmn
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722701637.30.1798558175167;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX3H9nHyeE/vnx
 dSlFH9p7N7le1ZogU0OrJfiedd4FYFX05wR9BgHEBdbC5jxCL4UJnnhIy5cI5upbUkgGVnXX34W
 uSihpaY8uh/tvtfbiTmLP/fHhIY8mgxoFz61RiaEC9DsXMAY/f8q+ATygSWF+QHGRv7mOnZujM8
 tNfrkbaRNeqpq0SfukZrTkbbekORX9TfHY7H2WO4YrclQaRCFJi7MA+2CMgK1sj2HvzQTedamGn
 rUisd49qCI3UBijIGpIDXNnz8F1mpmGl+e6OVHoruK/7D05u08RFcOVT9SN8Ofi+0IeMVt0oGPv
 3KS446A3t2a7duBZCozqQJzSOiIBSVSOAicBKsrBUPE3qPocbvNj8awHTszLJ7Wea2J6BEsO4Et
 XNMmxWxo/rrCCUSpkOV+qFL8wNKj6/Nd1ickpFC1+vj7mU2c1YLCLDdp2B3zBnS/sNy+O+LVhih
 lnsWVvRuSqmvUsxcAwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXwCw54ebaZjz2
 exdvbLw2LCNEhlts33EtDyzHkUjvnqQg4bqFOsq/MROg9H6+BgCuhKMKtBtFlPO3JYwVy2lF0VP
 hQbVKesAsRjl61x6LGNBiryyeOPN3No=
X-Proofpoint-ORIG-GUID: 0wGK6rbA40GPUjPxQOqDZ1zlIFs6I5jk
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33d1df cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: 0wGK6rbA40GPUjPxQOqDZ1zlIFs6I5jk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe
