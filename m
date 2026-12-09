Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791454;
	b=wgKLkYq6Vu5lkq8kpWSBG1OzkMqYHOI4XSaJItfyaLKnfHgmVck7wBRV1PWMYsJW6C8k
	 BJEuEIx2LCCPhl7Sv8SaXhn5HwoyS9IjVOFAYnvUX5b6FxwI8rJldqSy+Dacd78NwtTTQ
	 aYK/a5wwKZ2NZP96wqN/fjfp10rpsCp47Z0el7k9c1shFjoHXx9o1mzS7HCGSthT32wU6
	 hZlknrTftS3N0fXzpIFG6TFXATgc6UQBEbYZnluQWtUvEbrbbqmUxGd2oydp5bkHDzcKH
	 47AmJ3lyWjlNwZ/dYupEstHnir5SxJZ7Q4BVGovxcrJT8C1ZwrFp8ZIro5HWiORcVtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
	b=o+uDHPSPq5mG+hc0CFyj/WbGsMzHrLH//3Ssc79L5ONFet3QXPYobMkacL/lOoTaP/ya
	 aDag6O2HYxNYxECcn59UOkOEAJLYINDSLzfcp4t57GyHavKFJuOnFbJDxc3TBUdJMpsXg
	 Pkwpc8qyYLtU5ogjOMRpYJmhexULggLrxXUOQxQHoW7wFVVEnnr3ZPB1Yx6y0RGIri67M
	 ior27ZWOfhvdK9D7mOc1JbB4Y/T1c63bO3gm4yupD5OH9Un0ONhvtDrFoGqceBAJVneGM
	 KA5OVRaXy2s9SdMDCt/yY1LbEHFn2eXbhiY7XFVyyr5M0PxQA66LWVYQESBKQ9I1zLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbRc+vcY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv8434xu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB0A606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 04:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbRc+vcY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv8434xu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94H7g12796139
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 04:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=; b=BbRc+vcY2xHoG1Cp
	kL3Bmg4lbyvfDKG9btUMBvVpvPrsqj6TwnR/Cqrwq7xNG82DtFnpxAXDq0GAjozU
	uDFBurAZAWrcM5oPTSZQb1I0lw2jLYY1q+25ZKJO/ueFMe5rVJ6k2qCqHaggijwJ
	xokBXlZGZlYWemwE34jQ1PQhCRqcckmVFV/e1Dj3xkNo+kb2+dj12rfVTkO0AUHS
	qvwuCZiNACioBrgwbsYn4UlVCZVx/VwpbD9Up7dXt5KBQQOOQUb/SgYOfUICLEiK
	3eLFkLR2qIHMvRu45TIdrhGJa/7i6keF9r/XN2ED4XCiPAToiaXffJpS8q5rutn2
	Wo71tA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv1x5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 04:44:12 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02370d352so190221e0c.2
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 20:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791452; cv=none;
        d=google.com; s=arc-20260327;
        b=WiOdPgZvw4ed/JnFkoXztsYRC4vJXQWRPSvpKE9zKdUDQDzooHY44zaHgpfXszk92J
         zye2dpEZkkmFV/MkyGz9gfKrQLexWzKVtugDoj343B2//gBiWr+DybYw0+xQR/sFo5T2
         Yvn9AB1vryzvZkgsAmY856PwtJ7uVemlellRVe+TEeb+rVlxd6zmA9MPhdGl2wsVqEUx
         AkSqahvh3r4efV6qVMhnjFRXPsPFlaAzPNkL+5TrR8OyxyylEdjIX9Ab5gPzx8XMxU0k
         Qn5OhDnP4MHVC3ptYd9lCFYndbXgkW3NWNQIYLykb5ZI1JI+i31RKcDoc2nSJlRDdajY
         VzNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        fh=QySKyyPDpnxLiSMJKZYB6P/1dOikqSx4a0M5tFEwCLE=;
        b=WoXcn4LNqfmDotDZ6mTH9QJ5vlM3+eriJh1OMZ8QMMykLreBoNPDxnc8fZpSVnyXpG
         9eVHUvgzkSAaDYCVEr8VZAHYv4BsMGVulqTqU4d/TI7Lm13dHWTYkpI10kOWs5raVjA/
         sxZD8WUDe8HOYzS+JTqBmvSoVsnB2itjR6yyYBslkQlNThdQW5LnthZY8s3yOAWlOtZe
         pDQTnp5G0UAxBR55fVk3q3n9gbxoPoHxaaLovdy1NVNvOKT0hq0uJ17TQvFLPp3cqTbv
         jKagtZjl+GSjsukCOhdF3qXa9P2I5/QBt2GY2UCAAcuqWihrl4FPP7WuMqxv8Va4d1Bb
         m0Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791452; x=1797396252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        b=fv8434xu86K+saGus8GVvNajZdHkM8RpC+r94/9GVgiqfIq8+KEscwGZsuTijDaDao
         vjc+VDaCxZNQiLY/QRfNuDmh5RuH9N8Vn/cFoVsDOBdasMFgc12TC+A5XlKcLgr8SZPv
         qgWfP54M2aeERyU9FjzMJ3XX8xj3JBD28CTfWpHlhhTshJldyQYGT9jVPzKfc9oCQfPB
         UqaWSM5Yf8CZPpOh5HGWRNhUcW07/UPGCZtwrZG2EM9zWUunUN1+yq9nMFCA+/xnhq9N
         ZtVgml+Mx3aSlffLAS7wBCvyjLfVpY4tTrfLte33IG2z/wc26D/wjQt6zkORU1rGIoy3
         k1Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791452; x=1797396252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        b=CX3jtU1g+NUwI2EKwOrV5ss5kzQOShaLA7Ha2Vbj/SubdqxyRb3TXfComPutkOIurD
         Jv/iTW7jhkeEBDFzJbIXzPBeK2ZTkqDu3qQGkmnrPiUxe+OmK3vKUHCzHsEjnA0W2BhG
         rJ+0tpj9LVp2Ded50/rktOT0LTT/jxo8JyAOfW28q9TVRRd+8zkSWdlytjZ/mcWZwgQO
         t39HITqtJZq+H1UOClSSf56B23NIfrvLPCyEXskwJiCNz+p9f9lGh44pprbMS4dHxtgI
         k11+Aca/p2GznMuqsXsDS5re02BcRCItydQtVjjEhjpO+ojayPYnzyHDu2llz6yp/RqP
         gb5Q==
X-Forwarded-Encrypted: i=1; AL+hErEpJRQKiuHx8wBHu/EodgE9yADRApjgR3zuuxca/2z5f9fCLPPdzR2L2k9I1n7F4iDTWbVoXofHlj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Ps6GgZFnomgAVy2f/N0jF61BUkWz1mVGg+t57+R6ssHQ+hkB
	ssPYS3j6+MlHadPkrnHEo7UpDUJk/Byo5VPaQBJEWYO4uprI5F+ghryZj0jA2B2ACgAGoyZd4zN
	ab8ob6zcKmUDrE2rqA+uyDRmhktggKyEbUB6tmOlESqFdOYNnMhkfOnGSDwsggFBz8C9pgKhTG/
	6KK+8se1HLk0lCIBLr2jqstG3s7WEQUMKZgydSfg==
X-Gm-Gg: AZFdTZeDFInYQYTpIJyfWVv56sCimqF1k9pNLPbNtYUbXgaErSUR6qLiOU55849KVy+
	KKYatwU6fwwmmGYrGifDeYlHynzLkqSaN7LrSQ5PDFyBfzo4RkCX1EMVs8GplZapYxyma8Tl72x
	GCfY0rL8bJWLYNwiix5o6DtDIFjSwy4q8Ae9SId1qaqmarrypkN9ckeswkug==
X-Received: by 2002:a05:6102:510a:b0:7db:320c:8f2c with SMTP id ada2fe7eead31-7db48f84f0amr568792137.22.1796791451859;
        Tue, 08 Dec 2026 20:44:11 -0800 (PST)
X-Received: by 2002:a05:6102:510a:b0:7db:320c:8f2c with SMTP id
 ada2fe7eead31-7db48f84f0amr568771137.22.1796791451221; Tue, 08 Dec 2026
 20:44:11 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com> <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
In-Reply-To: <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:14:00 +0530
X-Gm-Features: Aa3M54qKGkddHKoA1cSQ9Ppw6f9qU53pQfa1A5MNYur-HOv2xXY4DTAc8k5PC4A
Message-ID: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 4UEzHOB02Cv2-Ao8wMu73atsaaBqSz1e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX/ClfH6euwLAm
 jTHlZAT4ZA+5HzGgchGqnCEbOoXWfAi/MwFwr9tJ1srE7CXnNFxqUwozee+Hj3nPUXxXWnPMh66
 x8PwedAFaRopNcp77WVPx+WaSiHZkf2XEAng8gh3+WfyyzoXXWeEtP3cuxQ+X8xPzqNA23SiwFy
 QgBgtzZzMoMaQRHYYGy4D9UTuNpuQcq1eYqvY/W5vcodnT1HPdDH/Hd0weF3782BAQ/ksrs8Xfe
 bfkdrwBWYql0QpEQz+0cujnzXUv6w1vK9Eo6xwVjBkWCa84xuamZjf+ueklxt0c8RyuHTq/OE3g
 M93HyhhgoVZ3kuQsqmPn2BEAlKpknjNHUZXiR1TEJMumS7Ntk9UuaeNZwUIVedOtR87QLjoqLDu
 UfWC/ErrGytvBTQKClD7pO809MBXoUzM1PzWnXISHjZgxNT0OLcEF+5hB1lpSxv1bwGHB6oB7ex
 VSuFzR287JvdIFlrmXw==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18dc9c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=5ZebUmFtJCjpFmnQ-YMA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: 4UEzHOB02Cv2-Ao8wMu73atsaaBqSz1e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX/TZTpcA7Lkq9
 C+JzOVwvKmCl7X7BHGsq6Oi8VY7G3vhKTwzG2n3glt7vKrVqpNfHM+NIr3oLNNSo3TWp5v1ed0n
 l2m/lNidXEFWkbZG4NYvXtM3t+1qi2g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090015

Are you trying with the latest build combinations? The policy is
updated on the latest builds, so please give it a try.

On Tue, Dec 8, 2026 at 7:51=E2=80=AFPM Shawn Guo <shengchao.guo@oss.qualcom=
m.com> wrote:
>
> On Fri, Nov 20, 2026 at 04:14:19PM +0530, Taniya Das wrote:
> > The Nord SE GCC provides clocks and reset controls for its I2C slave an=
d
> > TSC subsystem. The clock IDs for those resources are not currently
> > exported, preventing device-tree consumers from referencing them.
> >
> > Add the binding IDs, then describe the I2C slave and TSC clocks, resets=
,
> > and TSC parent PLL in the Nord SE GCC driver.
> >
> > Changes in v3:
> > - Collect review tags; no functional changes. Picked up the Reviewed-by
> >   from Abel Vesa and Jagadeesh Kona on the driver patch, and the Acked-=
by
> >   from Krzysztof Kozlowski on the dt-bindings patch.
> > - Link to v2: https://lore.kernel.org/r/20261119-gcc_i2c_tsc_support-v2=
-0-dcb91a0b0013@oss.qualcomm.com
> >
> > Changes in v2:
> > - Drop the se_gcc_cnoc_i2c_slave_clk_src and se_gcc_i2c_slave_xo_clk_sr=
c
> >   RCGs; the se_gcc_i2c_slave_ahb_clk and se_gcc_i2c_slave_xo_clk branch=
es
> >   are now leaf clocks with no RCG parent.
> > - Drop the corresponding SE_GCC_CNOC_I2C_SLAVE_CLK_SRC and
> >   SE_GCC_I2C_SLAVE_XO_CLK_SRC binding IDs and renumber the remaining ID=
s.
> > - Link to v1: https://lore.kernel.org/r/20261107-gcc_i2c_tsc_support-v1=
-0-433d02972d7e@oss.qualcomm.com
> >
> > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > ---
> > Taniya Das (2):
> >       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
> >       clk: qcom: segcc-nord: Add I2C and TSC clock support
>
> This change landed on linux-next as commit 2c2061b3ca5e, and seems cause
> a boot regression on Nord with QLI boot stack.
>
> [    2.312778] Internal error: synchronous external abort: 00000000960000=
10 [#1]  SMP
> [    2.320560] Modules linked in:
> [    2.323729] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G   M       =
         7.4.0-rc6-next-20261207 #481 PREEMPT(full)
> [    2.335066] Tainted: [M]=3DMACHINE_CHECK
> [    2.338929] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (D=
T)
> [    2.345817] pstate: 214000c5 (nzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYP=
E=3D--)
> [    2.352971] pc : regmap_mmio_read32le+0xc/0x24
> [    2.357560] lr : regmap_mmio_read+0x44/0x70
> [    2.361872] sp : ffff8000800ab9a0
> [    2.365294] x29: ffff8000800ab9a0 x28: 0000000000000000 x27: ffff00088=
6678fa0
> [    2.372631] x26: 0000000000000000 x25: 0000000000000004 x24: ffff00088=
6072a00
> [    2.379964] x23: ffffacd026fe0058 x22: ffff000886e99800 x21: ffffacd02=
7ff759c
> [    2.387299] x20: 000000000002a014 x19: ffff000881d6d8c0 x18: 000000000=
0000000
> [    2.394633] x17: ffffacd0281cb798 x16: ffffacd0281cb808 x15: 000000000=
0000001
> [    2.401968] x14: 0000000000000006 x13: 0000000000000002 x12: 000000000=
0000000
> [    2.409302] x11: ffff53bf861c2000 x10: 0000000000000228 x9 : 000000000=
000003b
> [    2.416636] x8 : 0101010101010101 x7 : 7f7f7f7f7f7f7f7f x6 : 000000000=
0000011
> [    2.423969] x5 : ffffacd0267b2ca8 x4 : 000000000002a014 x3 : 000000000=
002a014
> [    2.431304] x2 : ffffacd0267b33bc x1 : 000000000002a014 x0 : ffff80008=
1c2a014
> [    2.438640] Call trace:
> [    2.441165]  regmap_mmio_read32le+0xc/0x24 (P)
> [    2.445745]  _regmap_bus_reg_read+0x70/0xb0
> [    2.450056]  _regmap_read+0x60/0xd8
> [    2.453659]  regmap_read+0x4c/0x78
> [    2.457170]  clk_rcg2_shared_disable+0x2c/0x84
> [    2.461755]  clk_rcg2_shared_init+0x10/0x20
> [    2.466068]  __clk_register+0x1c0/0x970
> [    2.470033]  devm_clk_hw_register+0x5c/0xd4
> [    2.474344]  devm_clk_register_regmap+0x44/0x84
> [    2.479015]  qcom_cc_really_probe+0x448/0x628
> [    2.483502]  qcom_cc_probe+0x5c/0x80
> [    2.487187]  se_gcc_nord_probe+0x18/0x24
> [    2.491229]  platform_probe+0x5c/0x9c
> [    2.495009]  really_probe+0xbc/0x29c
> [    2.498694]  __driver_probe_device+0x16c/0x19c
> [    2.503272]  driver_probe_device+0x3c/0x114
> [    2.507586]  __driver_attach+0x94/0x19c
> [    2.511534]  bus_for_each_dev+0x7c/0xdc
> [    2.515481]  driver_attach+0x24/0x30
> [    2.519164]  bus_add_driver+0x168/0x204
> [    2.523112]  driver_register+0x5c/0x124
> [    2.527060]  __platform_driver_register+0x28/0x34
> [    2.531903]  se_gcc_nord_driver_init+0x24/0x30
> [    2.536488]  do_one_initcall+0x58/0x180
> [    2.540438]  kernel_init_freeable+0x218/0x300
> [    2.544927]  kernel_init+0x2c/0x1e8
> [    2.548537]  ret_from_fork+0x10/0x20
> [    2.552221] Code: d65f03c0 f9400000 8b214000 d503201f (b9400000)
> [    2.558495] ---[ end trace 0000000000000000 ]---
>
> Shawn
