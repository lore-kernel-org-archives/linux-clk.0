Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988591;
	b=RTUSa3KVR2MRsxqRMT+yyQ5ASCtm4EE4TUyc85o3aPuD4fIeWtL2PuF9PPuMF7tUvh0y
	 0Zo5/42olTigtEf8d4xlklr4Ultmpic5VHvPVlVw4IR3ZmaMsANevW0xcPRlVOzUdlnYW
	 94cS4+RyHvRUf8/Co8ZP1E2H0fsaHPqEKiLAzvrg5Ii1yu0kDidi6RV98Sjpr0rnYTS2E
	 TG7HNLIs2swWxtFdBCLOsF6xbpnXPYuBPTZahRJJyiRTHyhXrYtqJ2BMYM6RyldL3qoCU
	 FnpeM+YGNBUhPa2SNpcBrny9NwCFc5dcDmCL+HnqBM8RPAqnnjaDN/p/KGfFcyz6Btw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
	b=AgVaDWv0QCUHXXnpnDXMzdIlfxqhXsyIgPW2QLcXxDrqPqG+RuPxRXrFYHRKC9j5GNAR
	 Y/Tx2g/93xe3gNiS/lM5VfE+1ts+7Qa8X8LRny2nUrXMeRSE0KbO613lJ72CXibTgmC+j
	 dmpV4ZS4xs/H8hKqGvCfIlpP5tHm2OgjSLuadzOne/Ps9/PVNQoC5QhSC1FqjKRTTBJjX
	 5VNcKQhMhquEUAcmPdl8hScAuTMIF2ah1uys5bjhpuVpztHOTRyDT80ovyg9t9ndz9ylB
	 ErMyqx2+vmJJv9yNDrPqq1FYcKQD9irsdv1cS4Wp6R2lVu2y+6VDltljGvgtXQHo7AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNH+lJo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D628606A32D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 11:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D628606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k3ITnB4l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNH+lJo4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSb02956576
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 11:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=; b=k3ITnB4lmGnPpSuB
	/cvpa7I5lJdsn0V8wKDovNCQIR5RDag+2RGAXox4Zed9sjegWJTAx2bR+Q+q90sp
	9g6iI8yl/L74GOrk8HIUpwZwzdSr55iThW9Fla0GdH0DBxSfQna3mTb41R1ucffm
	VrUsmNTE9NZSh6y04aDpxkrMVUfJugnP71xVZUpdv9WtN4bH9sOAkHBarwFUCZll
	IeWishBfWXpE6YgKx0+zu8nZgDtZFqXD83fy3NSLXv0De/iKiBuJUQqBeg7RXoV2
	jvRYpGq+Oywv8DPO92sgoU3ouVqa5EamCEcIa1XxGSI3g7g/SDTgPJ9G3GvfjXUU
	6levtQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2snf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 11:29:49 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f95aadso6992675ad.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 03:29:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988588; cv=none;
        d=google.com; s=arc-20260327;
        b=S0dQB5pOO8UGB5+Lpenbzy85qQ9nMeWpWj0F630snA48NUDd1Mb1qM7owCKWfC/YoU
         qLA+n4vhq8lvkW/WzNENhRdWTol+fwPijx0u86jCh0+TcHqnxD75oZMV8I6A4n/sgOqf
         Xght94vPv3FlkqzNXd5g1pTni7XC8NwVLOk4KnNBSroFjJUYeUW9EzaIUfLqTUU0XOpM
         7ZArScnSurFSK6QigvQlX+wJODqtLcGb1IXjOso9ZL1G1kopx0itu7zNt0UdrMTm598B
         rFehAt0ynSZw3heeNyrut4WY/t+VEK6mY68s38cM0YcWE1tdM1NmrEP6VdVraBr1h4sW
         HHtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        fh=SH5whL3+ZmhgOLP72zw1PqWS1qdYS3vGYtUO36eF0I4=;
        b=sOeZ2FPKKIRVkwZIDo6u/AlnW0arfPPdTGT+DR0k8ltPqUiOOVPD1+OVb17f0e4EKe
         rvpQStLP0w21HSOvX9/YFe2Ot6UZXRyzsOS3Dq0ZEvqLcWlmB9rdhgi9hzV7VwtI41v5
         iOphFwmRoc0F5WmAa4qsMSqmm3IVNjxyN/ufTUQwGMcB26DqIgcr2O3nWWirVTYKG9dl
         aTM8KmOCOkSzs+1FAGfBQ/TX4re3r8hg761fHSJDHTE7PFnF/xNwLQEh/KEdfLNHQq5U
         ddIh9V+wn2FBNdW7bRGt35uf6PwC8prn+HtSAAWEaieHKBFhIvD+t0EYR6DXiNUTgw44
         RZIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988588; x=1797593388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=dNH+lJo4TUDMzyS9swO1ry50cggGCTCWRDAcZyhk/2I+ZlAYkmF2dp8XuBfjjCuSZh
         b9QnL9SQ5p0GTo3qqkt4wVjtHF864JpcSA3eaZW+GXRC1I62brSwa8+u7ADQe56dS7TP
         l0fPW8aRRGDGZzZCWFPMPy59PqUI4RfSHq/lk3ZPK0WNhJK+ghU8Mk43jsYuzT+jzsei
         tzGawQ/qdtFra0YmQPw2MH640s7HUazVstgZ8BxoGXFV73KPyB22pUm9tLrIKfdzGrwi
         0EBNS96RY20Q3Xw62kQU1al+X1+TK1MtwkNsAt0O7hCIS+5fSLD53cPp0ytOtfmuoa7J
         z2vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988588; x=1797593388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unagWH3ssRHQcdx6XWPyDcoCUsJhDh9Dbe4Nv8eyiSM=;
        b=s2VwmIW8UzRi/ry0EXgl6OEV1HYmG53G6Y5x8wFTsF/8OgzItYNmjWq/UjMK6nKS6y
         dQA4NAq9ldNxEhKyni6pX7BTk0RIKY5afJZhxd/7WodlXa26922teqtEkLtQTpratzsv
         vaNFTucZ3xEX/gGCCnmIO7Ij6/FciZwAtnpWBkkHjW/SJSJAYjD7IipFeXh2vOFZVEbE
         sq0o08DKj+rKiRWgi6DLPdDtiuV7SV/swbGt/jn+uCRMEVvLbb7VowYjN548NhTQbkeL
         vnQ9uryGeE6VUcAtmuY6/kj1fG8j58BFhrie9ZHyeburHN0E51B0qAwW0F2HdM2rtz8a
         tOmA==
X-Forwarded-Encrypted: i=1; AL+hErFKBJzVdFJWQS5bJn/bKf4fBF2EU0A3ah2NIDLrPC+evIufvwMcB5tVdqX1a2hhTf19MZYqN/b/Fkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSZ1bHzolONxSw275RdO7/HBDY8E2Psi/dU9hHhvrYe2xF80Be
	0POxmrC3MpT+4C/ZqEeBbD+UL77OQ79J/w5kQSnnwFS7HOIELZHs7+74WxdddO5qbRsh15GPKAD
	hZLVMtZ+R6+YT917rjfsgFANtGcm85QfDa6gwlFCd72GbMygzs7PQKBiwYOu+SMECusqW9wRqAv
	8a7qBQz759nkJujHcXNj4u0cV+JZqwruCFqdChvg==
X-Gm-Gg: AZFdTZdjY38U9rSmBBzfQLTsj86pv0MyLcmts7eh2oh05b7RqOSiLURclNqIU97sZio
	q+Mn8UqgbdeA0atp7zQ+kKTPh4foZshI96XDUElpmBtDSnQMMVstpDAxOiNO1O4l7ob3w1ySNiC
	4Qt528Kx9zcrO4PHJhPLuBx7YQR5zxN5/4tbPr+UPdoCrMug6zUeq7dLXSu2xV/qWN5lYd
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id d9443c01a7336-2f47bb202d2mr23931705ad.25.1796988588148;
        Fri, 11 Dec 2026 03:29:48 -0800 (PST)
X-Received: by 2002:a17:903:3c4f:b0:2e9:6c15:6b2f with SMTP id
 d9443c01a7336-2f47bb202d2mr23931555ad.25.1796988587764; Fri, 11 Dec 2026
 03:29:47 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org> <20261211090722.GH49569@kernel.org>
In-Reply-To: <20261211090722.GH49569@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:29:36 +0100
X-Gm-Features: Aa3M54qlIjj0vBD5NPtuSPzK9VeAEFZzrwGznMHSLV_zD6u3Pyg4rmo68rQZ33g
Message-ID: <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXxA6fE0sV0gRU
 JByYmLZjebIPbdFFEoZ3yi5ZrLlrXSOT6HZezfdqJaPTFqGZfLfS6WbDwoEFKm4dO1IiMBnt1yz
 4OonSWltTmSS54SZ+3LCJcfDvg1JjWZLJoYeAxx2BhihNkOmOt7nn5hpoA0Tykb2hJFA0v3wqnj
 KzOoMlTIidnnCFMMgb9U1eQF0MiJScaf3NedAEhsNjcqnldXmPCvOIqhQCHO1EPxMX5EYU0lEEo
 sz2MZxpNVbBrYYCmzpu6Xn0mp3AmCp6XzEERccjxqUXU+gtL4cJag+/0ampeoIknqNGk7Vj5h6H
 YnhP/yQ8DOomMCXsmagvY0i/BMGRD5iK8C7NwqUHvN8ZuNpYBtJj8PZoZEyk1l9j1F3v38JhYOa
 OXg2KXZkfOs58vjXJ3mcbVrTwoBlbyzDzoM8DYqE+4IcNDs8mmwrFOz5FYgPuzttc2Mv7+0oMpT
 zgw/ibmpWBl9mcL2duQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bdead cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=x2PwglnII_wofU0jX9sA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: G3sdoHDZYBJlg3VJDUsEPGTqupk0TePp
X-Proofpoint-GUID: G3sdoHDZYBJlg3VJDUsEPGTqupk0TePp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXzh3hv0687BCM
 zoQoVsEHE5cIM4oV8s1bGos6INp08st/6jXKEvDynGXuqf20xQZfLtVn0YkhOevH+ESQUVb6Twr
 D46UK5YJhhefbZIg0lMDFaeD3g4rQ8I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On Fri, Dec 11, 2026 at 10:07=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> Enjoy!
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-clk-=
hwmon-pmdomain-reset-v7.5
>
> for you to fetch changes up to dfd4a7553060162cdc220ef82fad72e2b3133abe:
>
>   hwmon: Add Broadcom PMB PVTMON monitoring (2026-12-11 09:04:06 +0000)
>
> ----------------------------------------------------------------
> Immutable branch between MFD, Clk, HWMON, PM Domain and Reset due for the=
 v7.5 merge window
> -----BEGIN PGP SIGNATURE-----
>
> iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvSAACgkQUa+KL4f8
> d2FOXQ/8CJhtdiYI+2nkez5ldqpKgtHXpcm1EVkFVj/meZRjxkv7GxHkog3yVzyD
> nd9mro18Ex0ZFeeSLF9J9nOORwxuAyq2DcHMJ6oou32S5ZB8QId3HUDkY4fx5dji
> Lz9I28HnB/iYz3z0c7La6/p3a12RCeyzh3zZpd0KQaxk1/W5tz7rL3YW68L2zKh5
> l19227qB8oAbTHwWx65dyDsaFNZy/xO8y8C5/uRiQ+Hcy0FqEbsZN8VtszuCIuPZ
> XzgtEo556A1ld/Gq5OQ8VFLflWzo9M6kIbAoPIniLlv5T70WoGFUlLpCM0a7qD0y
> IbEZJaGLZCqfveB00O7SB/4uMcVhZ2V5JaRamDVBDrZVY1DUjpvDAZZgM+TKg02D
> J2JeiDyc/4kKew9zCyH7yFVTuPUra7n4BCrpmY00AiU5dk4i1rjBhbBBzKnUnuwD
> Mr6I83KOlQO665IXGSaetu+1+mQyekxmVSZbjnPI0K2KFDqAERbY2SD16JF8pMzA
> WMKTgTI3hTY8CL7jRegPvwLgIa8dB5Hn1hhpaZhQH5Q1YCcqC7vnIbALspb8a1EE
> Kl34ujuBx5h3pa8fLN+qzyqqjOpOAyL06Spjn5OzQKvv6JWRMX/PedyiRfrzpzfJ
> c9oSr7whuh01R4OHEWTbQF1UoEpttNNxmhz49gVmAGpjlR3HI+c=3D
> =3Dz4AM
> -----END PGP SIGNATURE-----
>
> ----------------------------------------------------------------
> Linus Walleij (6):
>       dt-bindings: mfd: Describe the BCM6846 PMC complex
>       mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       pmdomain: bcm: Add BCMBCA PMB power domains
>       reset: Add BCMBCA block resets through the PMB
>       clk: bcm: Add BCMBCA PMB clocks
>       hwmon: Add Broadcom PMB PVTMON monitoring
>
>  .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++++++
>  Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 +++
>  Documentation/hwmon/index.rst                      |   1 +
>  MAINTAINERS                                        |  15 +
>  drivers/clk/bcm/Kconfig                            |  11 +
>  drivers/clk/bcm/Makefile                           |   1 +
>  drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 +++++++++++++++=
++++++
>  drivers/hwmon/Kconfig                              |  18 +
>  drivers/hwmon/Makefile                             |   1 +
>  drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++++++
>  drivers/mfd/Kconfig                                |  12 +
>  drivers/mfd/Makefile                               |   1 +
>  drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 +++++++++++++++=
+
>  drivers/pmdomain/bcm/Kconfig                       |  10 +
>  drivers/pmdomain/bcm/Makefile                      |   1 +
>  drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++++++
>  drivers/reset/Kconfig                              |  13 +
>  drivers/reset/Makefile                             |   1 +
>  drivers/reset/reset-bcmbca-pmb.c                   | 227 ++++++++++++
>  include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 +++
>  include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
>  include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
>  include/linux/mfd/bcmbca-pmb.h                     |  11 +
>  23 files changed, 1862 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pm=
c.yaml
>  create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
>  create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
>  create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
>  create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
>  create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
>  create mode 100644 drivers/reset/reset-bcmbca-pmb.c
>  create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
>  create mode 100644 include/linux/mfd/bcmbca-pmb.h
>
> --
> Lee Jones

Alright, so it looks like you decided to pick up the bcm pmdomain
changes as well. I still don't have anything queued for that, so this
should be fine as is.

Rather than pulling this, I will just defer to queue anything for the
bcm pmdomain until the next release cycle, to make sure we prevent
conflicts.

Kind regards
Uffe
