Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340473;
	b=U04suqWth/yQbnnLnsnMrfvPqCOjUHKTfGbDjC+L9QjWeaF5ylGnPPZnJ2UErly/BzQX
	 vEQPGEMJhpgZaHDBJh1Kau5Z7dPGJoW34JQWNmNREaAAkyYW/V2u1dq2OaydGlUzF0DHF
	 rITG2pp2068CW/tGuWGWBCHLOsf6T/853I06BLnpqkrCuE63nTjj0XCqRR04ZsbRyyIM8
	 9dj5912kqTWStcNXCZXVGZvgTU0VsljRgVlxezWE/gxUK97E9Ljo8oIDNQrV7kEJDrwCS
	 sdu4D7H0tG4Uz5YMSYt0vy0+Pj9ujrU1AXjs1R+IbUpYT9zPuxVTePiPelO8z0wYxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
	b=ukYQVv3aLvyGFbyVXHknMhIOSosm4waHGcfCTw0UxTAsv3iIKlGiDvIQN55oZowsj1ql
	 MGNbjIQd368ebOXVqD04f9kFz5WLMhJqmKg7exTxH7iPAnEQVQ2XWH6Nksy6lPadSskbK
	 41NyxMzaYt8WSvqGMRZ3nuA5FgH8HXE0vrbE2znwU7fvjZ2nWiKyVpcEel0Yr9PLaMYvn
	 DS9psRQRVvbxuJRYjm1WnITYwDkcbUagHTQWICIbQhFX3CEtMSVUgauPsbz5DoO+TKpLh
	 L1NrNaWQbPsGIGQReSWeP3jwXM75mGeCrD/Y3Lmrkb9l/ZhqBPM4uG6XPA3RFwZjbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5408606A320
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 03:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5408606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0k87w1642191
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 03:01:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4T1AnGbjSDHNDSAqd3vDzuJQ
	n7nkg7JlUwHz0/WZabo=; b=Fj+1lGWIDyGNE9Dzbp3dHNXizWdMksK4a0ZJMQak
	3C5UrAyUc+vhJVU3PFgFsE5ST0rcCky0W9SFPjioJRAGz2ouFjAso/h9VEtU30au
	r9MrXdPfoRjcLJ7cQQ9ucrdlbp3FbgeZmhWXSIOpZcZbHw8cZoAcQkv+o4XgDHzM
	XoTD5el8GubJpCFLXaTJJ/Fz23H4OuhCdX5S4BeDfA58ZHZdq6UMfOULugB92OG+
	h4KgFx8A9wC09tBNYndDRo/xKUS2bMdyz5IYXo8/ZYVoFl4guysHuXSZ/CnGIIxP
	3+wRvjThYFkBUE+F3QRkhGt/lVRsYm1NNUHgfVXkudTYRw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfhped-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 27 Dec 2026 03:01:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so995031785a.2
        for <linux-clk@vger.kernel.org>; Sat, 26 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798340470; x=1798945270; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=IfX4URVNYt4LKPJjibjdN6/KgEz/ciB6n/cqLU7jx0KnU5VprSxcU2mMfKzqVq0Cfb
         3nFR/drn46TJquRTe57Ulgrs8/6BoAOHUEtBVPUJqYM2oGWP3299P5XHB2gkAgg9Lkqi
         c6Mo6fJI8GtNAs6UKz969Ow5yCN6QmlLxn2+aeTkbX0+K0D10tF1TpK7tNTPV2kaK9rM
         FtfcQewpKkzBGMQvQ+CcE3H6vnU0tO38xKX9a/eLfy+091Es0tYPzwoI0wZfz1QMXB9Z
         Rn/X+Ws7JufuX6U/JLj66K5k0Kr4VwhB/plRdfcWQHvr2qOMfNsG+itcSrc9BKKf3Qw1
         mHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340470; x=1798945270;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=iydhF6pv/X3hRplMONPoLRSiel880wvbNPpqhlEfYkgaEqNLs+cuDMVQWi/JJQSXBG
         Q1KjIPb/C1DgIrf/ulMuUebkvSqKSVkv23Gm1ocXdK1OHMr0tQqinweib3TktLymaQNG
         guoh/2PKHMQeqWpMSUrwh+KPVJa5R4thEsv4jJ0KLUIljB3FuSSTepqBdTXu7tPSMU5a
         aR9pVIO96J3fEAWu4EWc3SPLN0u6Dm2bCNUyjiqm6XR3F6oZMOSgqdABimyn5Ss7wbAZ
         FIsx7DZsbMThLnFr9gj3VI4eenIdJDBwpUcWo5NC9OH61kFAqZJTIOgLh/alb/gDYLkK
         TTfQ==
X-Forwarded-Encrypted: i=1; AL+hErEHLMP+HZmodryXp5sn9TcQfyyHh5fr7LaZENEQ5Mn0qJ99IYz7xX1FUaPDbZPXgrCCPEzWGiUiF4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHljKpkro//al6A9b3sUoIeSjtPNJpTTtk/hSmWSuLhAPti8h56
	nc+kLvboWT7AQ02ZpnPAi2S0jrMnXmpibm11LwntfmqQrqYib4H/8pKThS2KSoIAWW3Zt854+mn
	MEPtyJLvY5fb1ABGDn011Zg7XNKoIQ8eu2A7yZHyn7QFdhQyFSoFr+6yVnfOxOK4=
X-Gm-Gg: AZFdTZco4Oe8bSYuoHziUYynzVYDZJywIwPDSth7bgrS+Zmx/DxjCgwFUt6NMiyOTkZ
	U0ocxZNfHcky3Ead3Myky6MfmvCzboziRXWIkWcBMS/lbVMF3gr48L0roHsB3yQVW4agj1ebdBh
	m49O4taIQ2GREhmHEV2mt8g+J22mXPWWtsS6X8udmcApLQ840ZiGUymT3/gWR3V3IbrlyQ9yeYK
	GyGb8ZrVCuJ7ByyoW2kaQNznVVpBceEbFv5XpxQnBxdQwmig/bRnxuz1JtqsXoDcz2PGpL8SW6v
	Ozn92j7ZG0+aFCFMhkXYzZBUo+hJBNRB2tq+bOVPKS6TlWNfKDnWHKJ+WDSalffaantB9MQH7ZV
	cnGKjUfZNfsd10SKnwdYctwUp2AJ+VgqQ39iWFdJJNLSMcm3JCvux25Xh1JBIQHTlt3eDP5f1QO
	TXr6JGfrqjIUn/8JBqoiwlhgQDBAH+VES//By6hY9jwfwIMU9US4ZCJppLYiMRSSCsNbE0rU5N
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947377285a.78.1798340470541;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947373985a.78.1798340470121;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c751f9838fsm11795651fa.19.2026.12.26.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:01:08 -0800 (PST)
Date: Sun, 27 Dec 2026 05:01:06 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Dzmitry Sankouski <dsankouski@gmail.com>,
        Taniya Das <quic_tdas@quicinc.com>,
        Mike Turquette <mturquette@linaro.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Boyd <sboyd@codeaurora.org>
Subject: Re: [PATCH 1/5] clk: qcom: clk-rcg2: fix clk_rcg2_calc_mnd()
 producing wrong M/N/pre_div
Message-ID: <rove3scpgpw7s7idmxh5uxqgnciahwb6p4j7befdgaz5xxiub4@2dszele6lfw4>
References: <20260406-clk-qcom-gpclk-fixes-v1-0-7a14fe64552d@radxa.com>
 <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfXy1pPZ9eHfZeb
 oraABezOzNrip9IpNHkpzFVfC+IvqoJvbHr8BL/uaxse4M78zE+3F1DByUluyLzS78dQCYZxvbD
 R40Eeqg7BbFTylhDTZAk3u6Mr13lnd9+sgSIzaeoCI18SJIZPcWZeoLGbowKCibeFPtQpDVEdxl
 ZDYxKkV3HKheRFTeR2IHkezqfjKBE8HvdW9sG3wp+YQIwL7O24ucprTKJLmljKWjD+8fHnfK6ZK
 FuD0X3aM82NekOBMHWoa1obMiXFw5pSwzVrFlZkgElBpQVWhIe7jMqvUGLOOEr/eccB67yBgWpn
 oCgqDcRT+J5AI1l6BawXjBYn/py5PqcNfuzkSQm9x8+4B9S0NkflbNECyPkgDAg23FpgHqPfG2m
 Nn0cIhUUnF0Cb7Y2rxpwOmeleV5TKsGai7LBXCrjAdFgnBCk+yBnBfQp7+Y9u6SnRjZs7Aa29P4
 LzivyCk1wBTXv93MmmQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b307f77 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=ksxQWNrZAAAA:8
 a=EUspDBNiAAAA:8 a=hSOxjqH0L_6GAIPPKTYA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: 2vEGKAFFRdo8SG5AAhGamY_clNGf_-wd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX4Y8ItOQIGAEk
 7ORvop+7FAx/osf0UkZW5VvSXvAW6DAGAuRaSuoqngirT+ys7BWvM99bZxjW0mhv38b2lxMpyat
 fmyecIV5ibctcb1faAg6Fl/GsHuWzLg=
X-Proofpoint-ORIG-GUID: 2vEGKAFFRdo8SG5AAhGamY_clNGf_-wd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270011

On Mon, Apr 06, 2026 at 11:54:33PM +0800, Xilin Wu wrote:
> Fix three related bugs in clk_rcg2_calc_mnd() that cause the GP clock
> MND divider to produce incorrect frequencies and duty cycles:
> 
> 1) n_max and n_candidate are declared as u16 but can hold values
>    exceeding 65535 during computation. When mnd_width is 16 and
>    mnd_max is 65535, even m=1 gives n_max=65536 which overflows u16
>    to 0, making "n_candidate < n_max" always false. Similarly
>    n_candidate overflows on intermediate products (e.g., 15360 * 5 =
>    76800 wraps to 11264), causing the wrong value to be accepted as n.
> 
>    Fix by changing both n_max and n_candidate from u16 to u32.
> 
> 2) n_max is computed as (m + mnd_max), which only accounts for the N
>    register constraint (n - m must fit in mnd_width bits). However,
>    the D register shares the same mnd_width bits but must store values
>    up to 2*n for duty cycle control. When n > mnd_max/2, the D
>    register cannot represent high duty cycles, silently clamping the
>    maximum achievable duty cycle (e.g. to 85% instead of 99%).
> 
>    Fix by computing n_max as (mnd_max + 1) / 2, ensuring 2*n always
>    fits within the D register's bit width.
> 
> 3) When no pre-division is needed (pre_div stays at its initial value
>    of 1), "pre_div > 1 ? pre_div : 0" sets f->pre_div to 0. The
>    subsequent convert_to_reg_val() computes (0 * 2 - 1) which
>    underflows the u8 pre_div field to 255, programming a 128x
>    pre-divider into hardware.
> 
>    Fix by assigning pre_div unconditionally. Since pre_div is
>    initialized to 1 and only multiplied, it is always >= 1. A value
>    of 1 correctly converts to register value 1 via
>    convert_to_reg_val(), which means no pre-division in calc_rate().
> 
> Example with parent=19.2 MHz XO, requesting 25 kHz:
> 
>   Before: m=1, n=48,  pre_div=15 -> 26666 Hz  (6.7% error)
>   After:  m=1, n=768, pre_div=1  -> 25000 Hz  (exact)
> 
> Fixes: 898b72fa44f5 ("clk: qcom: gcc-sdm845: Add general purpose clock ops")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/clk/qcom/clk-rcg2.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Bjorn, would it be possible to pick it up for the -fixes?


-- 
With best wishes
Dmitry
