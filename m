Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558523;
	b=DQmpOqeVaXJ49T11Mk6C0KPFR5P4whTy+kt9HaMmiCqjRMl6plyDEHwx1FzyLTpMCR97
	 0GW/k/w6mriIQKYyNmHV73+SeYrCI7Dm9KmNTpcqpVUG4xRprVDlPTuwg4FCJkvn7rwS+
	 Ktfgk3CYGNoU6Ljpquhs0N5Ojhvz3lQN3DPhmQY/PAeYAFyWNKOk0iQ4TXuGDNT2mvTmK
	 oOBCGcsqwCDy5YtP7bwhS5OE2NbVm9+0UTBmEsw/A0Gh3O2h6MiN/IIl+aBYa9noSA/KW
	 CjP/BmPuycZq0KqofbecgVun8ReekepVLOE8V5yiZrR2RZYCWU5U0sE/d1cnoTeKYxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=a2k5EQDLvtRKHyH6I7L1SclAWOHKYbM48UiUBVZqGf9ZZeNHhvd8Owh0/pkP3t3/Wo0F
	 iCfH5nf3V/fQN9n35XxTjB/0qmKpffitD9JV2yZwW9ZemNoXTLqHWA42RdLLOZth56rUT
	 vKeB8TEtchemZV3KnrQUdsUFse7SsCiYZFuv0DE2kYD3eanC+h7pMVDQjraIqSQnaG5Uz
	 Y9wfllEGPIN3GIzTJwqwJD24lzBozUvuMBmErvTkBB5z5JD5nOsFx8iQhuWbnG7Pbnqkj
	 ptxAEhWlDYxJutuBE4G68LRh2E+O0UpiUzGVb501Iy4/cudpT+dSYs3YKzSHK6UD+sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B616606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B616606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUwv41472228
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58k9t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so6864159a91.2
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=GMyU3RIfKUbHbBRl4LAUFYa/ot2D0lxamVF60So9LC2c6VUQMeNxvrALmpJby845Ka
         KlO8IBoLARNwltXEhYMGkSG7sfva9eqGB/YfnRuZwb4JGWUTsTPku3JQl2/4r296O6Yg
         Btu6evXZnhzbsaNPmIpTrK8DInRQ7X+OS9iq+y9nkH0IlHvWgzrBf6tN15F6LCSyXfdQ
         sA1m7ApVKCposbTOWWZy2Owk4BoJsUvzU9k022aHVzH++S5WsZpETPSCaBt/lh4Verlp
         HqkOpGH9XC1xrQiPfBtYmWItCbjUxlVlUVyGjkufi9LRje1u2GfVTaZ6O2P7mTxhrsMp
         bK0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=8+eY4zhgKvqrM7YlP/evGuWzBpvt6cOR6V4Hatr7ago=;
        b=ncmSIRH2lRic16Z5kIRp76Y3v2hnWQ8P+N143JCtr/K+aOLqw/lQvKWsO+9A+Or+MA
         KabJ88T7zoPaH+cUQl2hZJD1RbqiNsYohrJvr1dUhBQ5Ya1FgJd4y2MEde8kGbOfk/TS
         9uJzEQCKpMncKNKiYvVSrLqKsHlAkKkr8vidIUIoOHNZ7ELqKrqW2fGmEcmoJkmLPtth
         59Tvh83Rfr8YkQIKDNDuzv++bXMJrbeqVDfNs+Fv9q9WbbiunXETRwqnxAf0Dl8a51R0
         wYfZ3iqVbudb2E3ZYN9ZIxJJCuUEzFBHmBTgvjPCUzotQoomyiPDPy6+iw8HQCNSXAE2
         bzbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=aNdRlXcdSmPhL+R31n2gFOdIXVp0MOAaj9+uWSU5zoybuADIYW1/WydoFyFC5W1909
         ZuFw4B6fZ4S0hDvAPX4Pf+4ct7cRqmzxTdkkINTmoYBI9QnPggdIbFISZPBxxTo1D9Qv
         lPJYXPwPsmblgovlikSn/OCBGeJ0+l04tBXw5nzahHEyu2EJJwTiZzu5d6MXBJlp64ji
         jDsCe8sz2ks045sEuJjvSTBQfqov/SKDUBBE2OhwvzWky9q4GyhbY9XB0tQ2ErU8iYFe
         5kdCeSX5eSiJAD+p3FnnTQ5N0IJm4Z5+kGrT9cbZrDbal3VslOZPrEDqonN24I/oz+qv
         j+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=ZBNeQwcKcIwBoH3vtxNqHx99XeFpW73pqc9eJTKx/X9lP4ep5wJWtQu5wiqle+MvUd
         KWIQH9U5romSY85P3veQApk486beKcK/DB0XRgK/9tjfEvHwsPIwT1mdzgv80YgLkItE
         nOUnR9EaJVixGUJminTIaKquwxNE6tmXp13xyqdG5lVi/uC70Td5Rxpw7rCyqzQ0nSSQ
         2fLHkD5eP3sFX3wdn2SGWm+ei2Ok22JwNef3ubs/RqRi80Fp/7T6p2dIsZrKKzV6WCUS
         iDPqDoa1ZH+bwQG9eedRmAiONbJisnEzWXT81sAAwuvduQ8/X64uphaemvMQzAq7x43W
         8YnA==
X-Forwarded-Encrypted: i=1; AL+hErH29WYvD++hlfAob918ZPAW0tOZ1P719GZX+GHPx30yXsZ2w/XHo3OaYxWu47MaqbOgv/9Gy+brlC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrxYUHisbeqtdie3VxaWE6LjCISOCjNrzWNRgEJpFo/NSvp7ua
	WE3q+rMKZVdozsTqjGge9PWDHCxByF/n6I4YUwrr6K2YcnAxWjQp1HDo+1b81Ll08zrkrQKGXvd
	FZuAO/2KuMuEW46sAKmPmlgMmp90izs33fYB6Svoxkula+2OUTriTvrpNV+xo7wGliZnZizDD2Z
	SL2ae8kRSqk9uOh5vg9J6/sqqgTt6Z0OSvZaQX5Q==
X-Gm-Gg: AZFdTZfAwmf6ZPhz5ft9sLyuWdoE8VX2MdRJm3PS3pNZS55KxS3PdcLuxTQrryQKAgb
	cupQ4XMMQbL/cJsnGdp2VVn2ATnj0dVNlPbfByeRgcKA6TqlTI5Bu3JsYPvl0MJgdA0WT+kQUlw
	LmwqH2EVSA2zOLdLcl1jIsMDOMMvL3P6JgwJ+yhCyAme2UHflI/4FEOQP49Xfh5NjW+bmS
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132130a91.43.1798558521467;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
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
X-Proofpoint-GUID: zoczT50Xndjgpm8mCwrJ9_IurAsZNgFv
X-Proofpoint-ORIG-GUID: zoczT50Xndjgpm8mCwrJ9_IurAsZNgFv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX8nthgXGqw5yV
 32VYzcxrrBGKCEYnZCCwrEuSbZkfsr0Mr6JWt/sC2VLe3ADCDgucC/aleUMHohE+z+psBErDGNl
 E95aOe1LXo2S+/bQ7tPzJ5T1+v2tezeLU37BEY9SWP15TjVslBfu7fQA6jlV2MQfAoBV1R99BFA
 Q0ppLwo4wdf6e+k0idZxSkyhsKbJ62oQJ5nUmlAH//E02oyByOhflE8wtU30sEfzQl/r+4v9OOo
 IhnWG5Vhu286kdKOgT+U+8Ki6jfj+SiA9h2gJKOB3OG2xgC6a/wSzSVzdnTti+HxTuYTul5jIUS
 gptB1ow1Jk/JLvCUURhcjoWnCA7w7Gq58EefpyAw3RXHs3tV4ObAg4qXvxPuRZxS/w9FlQGoov2
 fDe90ZFSFwTh6fBHSTXy5z0MehRiQo14jz0eqCMPeox/bCYbz/CBUlsmlAgzxEXipXRdwRppgGw
 GwgrDI07utrcHj6vH3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXzmHG1czAWSCE
 BGeHEkisVrwR+HphMsy6T/pKzJ3xIoXV6wtTc0FX2iE1yqHcdH/0otlnPF/W0ttuDurRfG8wgkC
 f6OFwPLYDnMuMJzbk3Hj8EMOx/F4RuI=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
