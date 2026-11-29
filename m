Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795945929;
	b=kGoiC9at2ocbyIYcYqNrls2V7ul75tSbViqkb6NMROZD+XZfkfD9Biu5fQwcZxHEyFYo
	 04Cx9vP9GZbS5AYf1DXR8ojp5ifLd3l8xZ5LiO9ZNNJ8mZGqDuW8AVa7lKegnh4z+Tpiv
	 JAKUrySAVh1pEi+LlxEywjNyhLDntEa0xEUx2YCFw4eDXJoWG8RfZlNkwxBItYoVphuAn
	 WgQDI5B6mpXG8ozEZFZWsZlddc/Q1gyyFMOMijMdXkAKxwm90mT5tBoxsEaa5SoLOgyNO
	 MagCnoD3KlWi1c9Fr3Djy8KbykYbzEuUi23Si7WOBliQsT1yJXdNZhPyjKYvXStX/WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
	b=gg/d79gXjy4TbUwoOCY117f7EKt1yjB53LzB3QYXWrL+7UgaZ4IyZbDDHw//uMnPlzk9
	 3C6cIjnMUfpS+C4onsmdotaUCSfj4UlWAbOYv2jTTrtfA7cpH1l9XKIrpvQ4uPt9c4Yn8
	 wEMb43eoK0PYRZXGkcX4IkKofAXWPxE4B0TZtyExmUdml0rUG9jHBFdbMQPouZ7MuACkx
	 6gxtyDX9QGSdhhjGQLZplsHQ34AGgDPQjXbNiO2kzodwIJT3dOXNfwmELpv2tLfFX4pH/
	 t2A3Py1zkDCXibmDcu6pITLqvwRVaL8wF86UEo//oBSKRSSzpjsFfmVZEUiehrwBDsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6mfXrP5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dU2gPPWi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5DB606A325
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6mfXrP5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dU2gPPWi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4JlWx3801694
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=; b=d6mfXrP5E28Iw8mm
	fE3VUWtQCHWUIy4300BQZ9eB2ItlEFWFteOsL3yy9BBqubYZXyb4Sl7g7F4goumU
	22U8h9Xa1uS0ba8jTfnHgI3l0sxjNwvG2dGd7AXMjKrMZRqwU49v0YJJASJmp2+V
	w22U939MBpNcc9gC8DjrWkCLAlsMD7GFMiLe9bkcQfLmy8YY/8ArCEbZQ8UwQjcQ
	WDjndtZ/yxxgaaxXAcILF29Xgn378nHyFMd86F4AhGxRmjYNeeA3crcj0YKVslUs
	98bPzMFcrF0Qx+LAubWVH5sUcZEA8K1yKaMK7xkJciiDHKk1CPMsvKz2h6QpyYiH
	G2o1aQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnejya0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 09:52:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so189112436d6.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:52:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795945927; cv=none;
        d=google.com; s=arc-20260327;
        b=fanhwYi36gG9zIvJMTM8Eed8j+uXOiO74HUl77DvtaeyGfngk/OlZRSjzJG8iODPup
         1jNyncFxr5ujEJk1P226jcWY7kqLNhstwnngPd4+z3v0JBVlRExyhFR8dsBRkc4rhDQ0
         5p3HUU2poCYbcgvnXhC9j7LVrE8E9OZkmOID7rNuHUQzfMvd4q3huz6MTY0sfmq1Dvkv
         Q7QBvDGMZyvN82KAD7xWLy3MS2/vWckO3DtcfnRcVCnUCyrcdQDH55+UuVVV4UsvGheM
         FbPwCQKkI50VTiONY6BdHnrdWpYgtFSbgiRqlcNcBwFiPVfyMkvTZ6IpcpWTJHbov82+
         pwYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        fh=Lsf3zuwKz4XcfHI+GE2f3/TDGw5JVmHbeNnJ9yts2so=;
        b=Ta1HV3BIloxDExivUQNCkBZOeeKB7cvstF38jpkBuqV86nQ5FmpnePKtnV247FPf7+
         J1u2l02PKujtLuAHUmnNtaOgbdfRavGcxyYaTibjwbkR0FE292JaNtV8vSbMTbAy2fef
         KUZc7KYhUS5JQZeRyoDU/1KsPuY3OUiEu3v1PQEzHN3yQBJ12zW8rbU1+PwYyvwZa4lI
         ES9gK0oNuBrf0tlJBL46A60NYqaNDm6a9YUErWrQAHqYzA8UMQ7Ox+sjwI58HtLCqBV/
         dUzUbgjU5QeGmXgQhiTSA12KO39uCtg3Ha3PdI5MD4cFMU1adPDDHVy5q9WtujoFwHTq
         BUBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795945927; x=1796550727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=dU2gPPWixWV7CubzjgBAnZXHi3vyW8p6A4b6Yt4VZFGazTZZmq6UM03ZhRT4XDDpEy
         clK4bMXRjmb+Nqigs4pTx1NnkG47d4hGXZIiOYQ2fYrCMfH+whD4/p4mrdb2VytbdqwK
         LItz828e3uclz870sjMX+ScM6Iak7lzDdG36JC+2Iy7StqV7nzkcxBmNBmnFjUW8FrF/
         9GYS58X8Avk169tJGI+1NCr4q9pHxpZCoPfJZoX9yON2jZX24cySL7zyUgCTzAV8oulL
         yyyy9OF1bKPhsWLnk/YWfUMXMm4cFYUDIinkxpyKYqzRuPoxPLck1mhbVumPqfc6lM7+
         erHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945927; x=1796550727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=DogG495LrS1d6drs25uXlHyNABrnUido9ArVZ78FR7DyzXSzB1zmmwjx6AN5A6NGED
         ZmiavTKQ+T2RQePMxFVIQKWPO0kAsoteUllZ0h0xjF4I11N6MtwRgaMuaP5pGKC19NvL
         w5R4fAMS/J7DKgGQm9znyVv2YcWT7bMgFlZc/PqjnGKONOuLRhthIDQaNSqvgKDcb2Gt
         J7fJnEGKrY13Z6yPUy04c5l84vZabFcFU3nTBdSV1mwl1tcKLz39Z1Fxve/DnSyrAFSG
         g7ZQU82vf0nQSWOtO79htBEyIZpoSddelc0xw+VUy6FVkoleEGKzMOl+on4ErmSHSKdo
         oZdQ==
X-Forwarded-Encrypted: i=1; AL+hErF8vPbz/nYB3HmK/9ifm0D0hMzBDswVb5gqIirOFiOVeU39wFxy9ioeslXFqZK1YCmLPP9vRji6sZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nxSWSsERSOb/c17wZIvZz22z73qOZvkxV0PjKg0xai60TcODq
	uN0BMXSUt6Hm8/yR93o4rILDC6Q2biSWH3SFIG1J2dz/AluVOWN0tbzJdpoEuQAR6XsnQPIK9BM
	0mZbrTwee5EviKtYg4XLwmwb1f2hFRBR89lQxEqc6Z9Bdc7O/ul1ht4jeaj7hRSTLzYEYsOxLO8
	USXvJX9gsnvfjVqcrzZqqlXdDy9Ceuh2Z98WVqoA==
X-Gm-Gg: AZFdTZchAkJ9eKu/HlthsgUfbq54JUBT8akNQujFTK1jRRsXDdMtC8iXsq9HJVSzDxA
	apF3KZhpf3BQqOScarWfC8h2pU9XDSqKEYXvJc7BmrYf6g3cRL3LIdyfCmktPhcythQCKwuYkmP
	eqWaSVxlFb2GEzJJhheHxZ7vAG5U/XTkSOQzrQWKSv/pmU/TD8c0CAX6gyBAFVsGYI4Wl6G3Z9w
	Fk12l4/1FEMU6UMGw==
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id d75a77b69052e-55d76993d68mr594096601cf.9.1795945927320;
        Sun, 29 Nov 2026 01:52:07 -0800 (PST)
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id
 d75a77b69052e-55d76993d68mr594096371cf.9.1795945926841; Sun, 29 Nov 2026
 01:52:06 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:21:56 +0530
X-Gm-Features: Aa3M54pTWff1q6c5mYTXoCISwJ5AeGtr2xSvfH5BYaX9zxknhErO1tdM5KP0C_g
Message-ID: <CAFR3w35Keh=KQUQafZQxHs_nmcVzoL5oZu7F5tuJsKx=_CjYCQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: HICXIKStpN1je1Kxhen8IFIJla0uIT0c
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0bf5c8 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=x-BgSH5_jc_cY81l3U8A:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX5q6YMj+tjP8w
 MleWAILWIWF+WocJj8GVpOGfkzBnviWML7UOQZ9ePhSfSeKKz8XTeaTctup162mj4kZg56ELTVS
 cBoF7yg/uqp/Gmw3RF9L+iIjMLdYPpULgMtqzlDWOKrahb00kCA7feLCs4oPj+Bd0Grhysql9EK
 xfnCV2vPZYWipaojj2oQf8wk/0KR4+dpn36jYsPUyPgbA94O7rPDmVCnxwtMih5wETyZ/J/MecT
 j/srbRUPgNsZBtgGWMcBOQ/2mSlT9BT6heA838eZGA8Szw9mx+XFtmuvw0qPfG/xkt81NrSG+Ty
 K2Ram2YCdB0hQNae30ZodfCewf8wlrk94a4lwRDG0Phooo8Lfd9BpSeOzOHMWkzK5vYFM+P9yuU
 1oqI6o0oVhXv9EhORmUvcYfxxczzSn0yjXRCXCKHkGALC1FHvr/7hRv188nnpFcNKPXKMXPQZ1m
 VQQZjV3MMCuvjdl+89w==
X-Proofpoint-GUID: HICXIKStpN1je1Kxhen8IFIJla0uIT0c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX4uCLMM9Bmizc
 zzmAUAg0FJFeAj3SectUM2MStMbRMvJlHUstyZFgGyo8D67b3kAI514i85fY1SZBAmY0vZdUK4c
 lnFkO1mBefoVOO9VH9cfea/LyIjFxTI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290039

On Mon, Nov 16, 2026 at 10:57=E2=80=AFAM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
>
> There are upcoming kernel changes (such as RISC-V EINJ FFH support)
> where the MPXY channel_id is known but the Linux mailbox channel
> instance is not available. For such cases, the kernel will directly
> do SBI MPXY calls bypassing the Linux mailbox framework and share
> the MPXY shared memory with the Linux SBI MPXY mailbox driver.
>
> To support the above, move the common MPXY helper routines and
> MPXY shared memory management from Linux SBI MPXY mailbox driver
> to arch/riscv.
>
> Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>  arch/riscv/include/asm/sbi.h          |  86 +++++-
>  arch/riscv/kernel/Makefile            |   2 +-
>  arch/riscv/kernel/sbi_mpxy.c          | 340 +++++++++++++++++++++++
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c | 386 +++-----------------------
>  4 files changed, 460 insertions(+), 354 deletions(-)
>  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
