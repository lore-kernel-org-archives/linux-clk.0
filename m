Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845115;
	b=o/3NYjVVy3F4K4s1BIAx0KhqPq11slIZa2bRiDmEQZwD2gc1bGbkzcYdIpK9Gy8pJVrJ
	 KRPHqswouQy3O+Q4olKvIzrleSlGG+xiyvWz3+vLlUskTYwSxkGBUHxaOHx3YY1b5oPfQ
	 El4tnM6ThiPsNdBWPlJXJ5fizzKgzSVfKFkigtZL7zgrA60Q28n0tSD4ieeC1+VU0WYFd
	 bg7knkIhycKFNId2ykyA5y2fQ9llsKoppd19F5Ye2hpt67AfegcidVDvX6aFIq4l24Y8b
	 DPlk0j0lAAtj3KPHjkXg9Gcu5U1ryFqls34ieqWkbArZ+jgqh8wsmw5z06KJVIp3c5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
	b=GdFzj8tpb+3QD54qV99RGCBYprmoscBUyPbBN+3Z2Uo+lNK3hWLVyQVJ1jSG/O5LCAQ8
	 /fj9c3qiNWQFNd/01Jh6NqhSh1gOb6qxyffvMSnGMrWdKklteQQHviXjduZPGaAjtF/K2
	 aog7Or5EQlQ7z0lsNu+v6cR4I+6h3oih4ZYinnV3ddK32oMnnUwrXFs57/fArZOwcVdnU
	 7kZ6PNEDXEPAhJDO/yB4eFai+g5ijyC47UQM/lwLGJWgPwLQWbCk8IsbXvuQ/GD+6aI7Q
	 +Mb4KhKqYMecJYY7ksUGogM/vTj+2dzCr/uamaDtdvCdv/1qZZFFO8Jn9+yK7RsQdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3B2606A33D
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3B2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQsLnjc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c8xZOHGA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pYft2961464
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=; b=TQsLnjc6AUTW0MNl
	LMAshnuypUGChTAGod7MhMxrTnV2wbOcgnxnlw6T2elj/jBC4bHmP0onD4XcJ1Nh
	DJ3IMnlZWrG+ixZAoJhGd97xcJ1UoIIlL1tyXTAD2cmIZUcNU5AYU3Aja3x+1u0t
	dl5sE09K7khA0xWzgdJ61o0FqVtcypk2XokR7hapdEjYxbHaFH4du9wwpSgrEP1r
	jDNCJnRtsQzeaZUJJtSyXcZFJonLbzgjnpWzfZt0BUjQemyHw0x9vZ3docJc7dDu
	uYQmQTInuY3S261NIYqyKSR0Gd2cC8+3vCdlUzomtM066rwaGpVtNyNGjp00uOs4
	j/xH1w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwnce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:25:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5606ff1e0dcso3758091cf.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845113; x=1798449913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=c8xZOHGA8F6Zyjw4uqBjf/MlKUOS8eH8DtKkSxHakQM6N0u+D1NZTDXXvY805i6upi
         MfwrGy1tNCjNaEjzX83VFP2QBxP7xBuPVBgrVX9lzy0SAPj6ebmBXiz47c5yefHQdxWq
         gxxOIFP3yw5+9X5m6MH4vigsFbC7WRy4o/ZhLDb1Xpv6MlInLK+JjqPB6Fo200JZxpdy
         5g5vgakNaTf5fMwbQFDB9B5t1JbRlIp9tVMs4n0d/8sO/k/bGsC/H7Ai/XBI+sFLrVSd
         icGwnhsWgRTdEFm2Q5I8SUxUoyULI0/FZZl2+covq21DkSzOsw4k81NZxT2fMXOYQRVS
         2xIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845113; x=1798449913;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFImdw5zOCPCNQjma/iQnU7MblzHM9N/odaxR9EFhMw=;
        b=QgLRmDuzstjCWPM1O0J3Can/EysxsnUKNqawCxk3FFvbuzWP+g/Nh/vSb66bW4vTST
         lAy+0Mdap3DJUPRVsTQDTre1orIXs9AcKmjhCsBStN2gzQ1RHWSM1nYiHEHAbkeZbaIn
         3EHGCWq2QQBTxevNEofiSXRWan3Xrp96ASiH43vGdxNFFnZrYt5t4OXY5d+NKrV1hufy
         ZEBsQwrctxu7+hhacp1OHus3AtUcsmID8X2K91fyQmMdpTveX5L5IASr3TB8P0o5TciS
         zHnB/FnJC4BFIVlfD9atcU8pzDd/ReYgCcRJ4wq6ujLYHsSDidUkpY8JBAWyBgb3XCrZ
         H5rQ==
X-Forwarded-Encrypted: i=1; AL+hErHFVOUtdGmNTGIHUMMaifelQwL/1T9eqIytK2bxI2OcPrSts71jCOJN9megi2A7YvC/Nbze44AN0ZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHsl2LdYo6U/JD9uwIkknUj96jTB7gyVmjKrDs970Ns6o9jTfg
	y1j0KPHcf3DkLFJoiXBb/3AFsGHp7KHH3VBtDBf24Vc1FMacFMg3McXrPJXPdbWGNKDTnTRfZd0
	g/wzGDQrX1B7akUQozEbInxJH09AslfDcGjg0Kv4sW5VpXVHuOhzPM/HHNNlJklo=
X-Gm-Gg: AZFdTZeGlewG0xS6bS1KE0XsCQaBotKSqCGRcWbyELiK4646j5MX1PWzZ8MLn3ErubZ
	P1TE5NKBXhusSM6VI/JE5o40N3qDsv6igPgzd4vzd00Hq7RUzLtaDW3PDYloAp3+ZaS5GNhAdt3
	6EAz0wHmatqigDBKXuoio7CuYpl83kdVdJ49n+zJoHHm0eguTSycRGWgmMGBCOFhDIJGDsHzeyo
	kxkH36qw/m8bJ4QcnmQY9CvOnZpD0WGdYLIXxQ0KtYT1Rinhv9O3WPeCZoHnpXge9XPLdSXJsPb
	5165291uTWvJ2OzQlLi2XE08omvhhJ4x3Z9NX0nSjq/v28ldJUGStTH/5igZBW59eE5HvXir0Fr
	fmXF48+yAcRYny11BQYD/G+/J00lG5UzhphhAzcW/MKWBZA3gJBi5dlzUOsA73X5INla3JEtjrT
	WlCggYcQ==
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67165411cf.1.1797845112766;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
X-Received: by 2002:ac8:74d7:0:b0:560:7938:dd65 with SMTP id d75a77b69052e-5607938de3amr67164691cf.1.1797845112130;
        Mon, 21 Dec 2026 01:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm159966166b.20.2026.12.21.01.25.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:25:11 -0800 (PST)
Message-ID: <1c9c0474-806d-4d08-ac75-a54fc7f4f836@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:25:05 +0100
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
Subject: Re: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WE2o0NuqmE4007NjT6zYbNHlz5VLrAT_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1Ioq9UL5KOoi
 v7vLBXPLumV6WYPNjgh6AHbM1o4xgjoZIIv3EgSPL0NVwvGQduRXpJ8nw312No1omNX/kdOz4z7
 KJStscTww/w5CM5PerUeixQ0DwE0qFg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX50ckhV0SXVLi
 a6ooR/O8be5j+x2P1ViWtOm4MyjOMEOl1/7UXn1rwNlfzSY8bPxeEWpdTQ9JU9GY77+pUtlnPVO
 iDOE7cIwF1Lzxnw6760ojucGISGOF9JvxZ+6DSrArdBGakFVjrpNIcfgQPqv4E6tOKcezwW+msO
 GkU8ybMcOwRT7SC/qURZjOOUGfnx2lZzE6rrXkoUE0f+7m5GbWAtvw8HwjGxAX1SxpYNlHwegOu
 cMHrK0tbZxBfNSE3ypqusfNvjq5leSEnWPBXi6DzEx6sKDY9J+Cg8uVQDIqkrz8x3aHnvu5qI/X
 cH4ky+Hu2RWubXBjb8i/zbWC+FcwbuMbkZZB5UCZYjv3glnuYU/GSliuoetoJIMvwmhxL/HAVfR
 fWcZv++0CdZlqP9i6HsS8u1nhPkP3OF/nypoGJKN6wbFMdq7pmA0FKhzkzH0DEwf0Q5HjzMvEDe
 CQp1BxIZxPRFIsZlgxg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28f079 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6OmU5rNc_FhLBafAFuYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: WE2o0NuqmE4007NjT6zYbNHlz5VLrAT_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU thermal zones have passive trips but no cooling devices, so
> nothing slows the CPUs down and a sustained load on all cores runs the
> SoC into the critical trip and a thermal shutdown.
> 
> Add cooling maps throttling the cluster of each zone at its passive trip.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
