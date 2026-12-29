Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=BscEdvpBgA5x2qdOnHMawn9Zq4TPaqSax18tnCbn3j53+drM7876i3ekexc8Nio3hRWk
	 yIzzW1kkFYpbjHmX70e/C14kOoqsxjs8FJL92IKlCjs7+45saff3kzSyygdGHWEDJYQgN
	 mvMZwksslGXHt6mfdNpW8NYBn/iT5+gmVN07VmrnL61ZjybGN2qoyQaYz+Fa/hVHx0+vS
	 NfL+57NZi5r2NGpZdij+sVBf5l6ojmRr3QGqSzPPdmxkAWy4jbvBaOsYBVRDLy5WX449/
	 iB4LbaMQsloItGtEj2pzRA98YpoB3+ajsTBH1kRcYL/sLlKfoP4hSiBvApar3QQFoQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=oo8w9DU0miNvFd+b6E47GukieAt5Rdk2eYPrksJ/m+kCrIqTFkQPI3Gcw0EuwTtC6Y1o
	 kfSkBBIDMaG2Qkc/VW0k2p0kofv43AIYRgh6obtJ8dKHwYazJak+tET6hamOc0vJYckXa
	 xRm9aOjCu1eDU9hW6FXCRlG31zKySBMjP9tQ5VWmvOBSALNQ+OoS4x3mQCtnlF0yN1LWr
	 r/Qnr3BH0CIVUZNKBjyV9sSME0KDC9KnEX1knke07ZKU+2Tf0ESjUsiRH43YB5nrD9XQ7
	 h92jKlFCu/Z6qA6vRmNgS9BZcAsraiL5uKFm78SCFTOOGyZbOOc9By6OzTlDn2IcXoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD1B606A69B
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD1B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkmHJ1550228
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttm8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso4593245b3a.0
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 04:53:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=fnBwn5hQVG7WicAKwbBokq8AQSzhxnhk3F1LfBbmnmA7CBhtFDbfqC2FDrl85gJgKs
         tZfBFAJlqemMTTc04w6C845BuNMJkFYtpEPHvxswINYYSlc3lsvms9kN595nrt6yn/VL
         yaltIA/37oasycq/v6rt18i4oCybqH7i3VdX/iwKfsWj9jjNnhaj5A/b7GvOjQqZiT8+
         5zf/MAC+HPiDNcHOp5phLpzUTiIDhFtNEUNpEBzwiuOUDbeaSQYdJWpi6H4Wh/igLkYG
         8u3QsGgQnlYX8H/VRd1y94gTcQJlB6wdudMa3kZqjakXTyBY9EbwlDuRl77B3AqaQAT/
         gi5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=PBRmVQzsy1nxS8Q+76LbIYiR6KQ6YZxEGFYW7v+8zhk=;
        b=ZrvVWGEJJRmyxqxdAnh1I7JgwcVt/ZiOmIP4TOoIcj9LNKKvS3lbXeJTZHdFCz5oKT
         8lSvrEgfdT61mBX8+7p+6FQ8/FPxtKVsrtxlVZl0ynmVqWljXRA/eOQxKsFzMxGXELVV
         bh+mNLglLLQo6+Ji6rZWG2HkBoQqD74sz2sExp2TMAYtSpvqdTm+X/GMpF5uhTZXG7mY
         IY25/DHScj2gcnPPpxPmGCxjPSNQC++9FmhYs4BjWU4Hbu9TG8b9XjCOkJzby/g8LlA5
         oI1Gg7bDx+Mwe1WRU1Ru1PjSZO/7a3+fvDP8FyUhC7JkESzp991sNqodCNHHEhkN3waq
         tOUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XXR5EdKGP0Oyqn58IjcXpL8UT8TVaYDFvaCh1R88oiE5fMNXt7aLExXNPDoUYamYcK
         rHCoiB21EzaCqvLt0VdC79JiHfg/TcT5poYyUmaM8L5e3HkHklt/SOqNlTTMXgZ2VgNT
         zy/EXzQ6j5LvynGEsXpPw27nswBOtYPcXbSpDqlPMILoJ75lGccBqHlrUnxUkMk0NAuk
         1CJtxAQX2/V1fYVx4peSt0q0KjQbLLTFJncDXSsg7hJJjK9DItGw2Azbi94awHEffQaw
         Vw/7b2tC3bNJOfZIC8LPIcxLAPAtCU2KIoiI20qCWWE6L6pssEKjbDCzmK4D85oorq/I
         IIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=aSQa5Wl0dwOO6IRkOgLcpwpGX/ckEPyh538UzkdzyFKsunES1Cg5sqZYXfufMh2ZUd
         F4cQ68mKvQfnBb7kZIgxYTSEM1XhMHD/cyZAk0zj7Ky1ZPFNKYFAzSjmfU0nxSzICYqb
         XdA/v9Lz4M770zrMNKG7Rq+7k7plkkWCcAONtfSHMP2MZVwlSehYAB+IcHp00GvoQUoy
         Lqv74lgDg2Of5kulXkaPNKBU5cRlHjoHf8AdPqih4lH043G63RAyC8IL47jS1lMzs0mg
         1LayW32t5blbDZ+9iWiup88eIpL0ErT4bvwJr9DoUwuz9ltHKPT2dUQKsT+9CBEKdOFJ
         h6TA==
X-Forwarded-Encrypted: i=1; AL+hErGg2ehhjXCFhm2cHoqMl6CkVJ+nzdq9sQlF0FQd1NuWDh4Z5Wlp3iS11umMGGW3LDm1+0GGCUB+XrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4W5Uaz8j6moczWLJP6vJ8qQ0rIpTbzxY5WzQBl28M0Z08Ykiq
	0b1b0dCLhdGODrn4H6QFuvRcougwsDrhp1xIu2+O3qto/aKsdwkb4bfXJeeP//JU+8nmgeZe2iO
	44z2CqIgwAEEz5LHMPElEhWvkSIKRTwfViB6tQCvQXnAWbzKg38RTmWt0ppaBupITFwflKtM5hX
	dUzA33kdZesKj/KZzz8+HUonkOyatZcJ39PZ1n2Q==
X-Gm-Gg: AZFdTZdUVPi+UyUuT7z/Z1q3qU2U9vI84xHQgrcH1IFjOAp1PyU95mKLcuIrrH83uPi
	j2En4uh3rF3Jk1DoLT+MOsvdBn4P/ouQJCqA9IsLaP6dwEoqwUYWVCKl27mFTWJWkpdSBcgP4wJ
	S63PdzDnxEnjgl5KGK6/k6v1r9sZ8yPz5wQsxB22J4oKhKY4cCyxaUdqZtlqtmcIcMuk3f
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867472a91.1.1798548826177;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX36um9IvaHJr8
 Ausl82J4gTQkga+tDatvJMkpI7HsDETJnb7zVMhhZK7wsAwFQyyrJEwubuFEsqUZAAYC0V6KGo8
 B+FuHaWJ9+QqHiy5GEmf08ObKPmUAA4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXxR/KL1eybu8O
 l4X/FV4PWPaEK4OklI/vCxgkWeMsWF8Q/v/ecr85TPR6q9sdKso3KMeKnkrqKNEFESNvL40cnc9
 b1ya5bzR4SN8b+fQEhoHvzDARoBxvGgFgrTszUKAc31FGfp8Hhwa+DJWZzLO+l+wx3MuybZ0po/
 5wdCNevwffDhAmV+IsMqdmzwVHoCwNbMKyBrYvB0ZzuZGCXd/ua6BMuN0LlNQ/LWSZHRxOR6Ed9
 ThZAE2YlGaHyeDuJzweKPth0BLwQnc6kNx0wbZpo9aPkwHFoAF3yEaQv4+32MnBEW810AlO7tfn
 kNqvHQE1t7TF9t2e1rJNoOJ+sw9G83WjUVW7rz6CoBuc7HUtYrVvT82mWCJ76xoTDxA8whI0eOo
 I31+fFETgJcKWftY283PiLVQh4AaVzlTNkOucPdqFuHDyE7KHR0ULx9/7PuIUfOYoR2LyA0tJHw
 ZYNCa/VgQ88D3ub82Lg==
X-Proofpoint-ORIG-GUID: pfJo49YPLiwBhjxi3uf9NTizZ-NzWYYR
X-Proofpoint-GUID: pfJo49YPLiwBhjxi3uf9NTizZ-NzWYYR
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
