Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003463;
	b=2Y9cJqVroFWfPyIQoiF7rMQpn4ALU0qgTieDkfW/WG9GX8p+XZ7YDOLWv3UN4ed+rk0P
	 vJhzmZSW/kFHiZOJafHBfo3yOfPRonYS2b533pq9+DsF/yoey5j1ZO20OUsBfDdc4KJBM
	 UyxlY6fBNVsEI7LtqUtAhapbTNUaoUSaL9WIFu5RDqKXaXFekUb4FK+v1V5LdQqcG/+ia
	 Hn57nZjqLVF4CtLS9Ynmv0yxRekg8LgSpFQaMxBtwRrs1fEZPo6xoiZ4nJzpelIeukACm
	 6sL+55yp5j6J0qexYE/da02dsHyILiIjOidlk8Nt80/188KoT8VDByGMbY+wePds1fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
	b=eK/YVTWTqYSd95S/GIg2N0cssFF2JHxeaImJdXliXRWwNgjHfW8yT3aSxEJRrCJorpyW
	 UQ3fQtkcqHBDu0rPEODbP+ucKmVe6OhwK9iueWqXDHD9ik3ltutYqWiTp255HYAQlZu+g
	 qgLomgeKtxYQhTwxEV2/2Hoh8EEVUtol09q53bjxV9LMTAn5rwhu3Y8q4E1U7k7HivTdh
	 bbHQ1sA9ujZKCMPRLGEDaGyENMyjIsA2PdagIdxzdy+DoQq/dNExrTnhewl6Efp4g+fsL
	 rVXp8eEmfPTHeklytYWCgMXSm/EjOH8WKAJ84l7nnsd3g13HeVCs5Jt4TcBY4EOwzAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431BE606A325
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431BE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMSP026538
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb4q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1040159a91.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=Sng8IGX1ikx0Z5gp+bwFzKoAPbbCP9ajb5kFZErBc4MA1/EtFNDPiTLW/jHW5Ip6GY
         +NbRXEDXxwKG5Aqzqa9MQ4B2li1jsdHChgb1Wz1WFKMWXDQndkwu8GtAhCUI1zOg22Vz
         w0X8gjf9liYDJVik9ISX6vy1ddW2xM4WpVJC9a4vcTgtMA3NdWo0Jixkfa6OtLGuRg+S
         HaBcFpj3/cqgrNPbWgBc8lyewqEdKxCoW+x1U47AQA16xi159RmkZ+D0bu54Ra957Sn8
         qVkTsx0A9ialBoTGNdcZu6/5jnSqmcW1bXODS6mwo7LhOvvM7ZaltH6eoyEkp1DWzqLs
         fOMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=qrGMErCFVXTUS+4NCMUG9iGa/sstVOltqmHLGPR2nuA=;
        b=otarcOaqL//Pdncu+lJF0r21Oncymb/EOmXYlO6HkBMzPFYK7MuCHhlPEUAXIJGYHV
         4eMqRACX422Ay4rFQCNC1ZpPAG9WhY8YGDAOsbSDScVZp4RxAQ4PeMlWgj+gJQz8Huxd
         SaUXNduf1FmOEXgmMC/1XQWT6ATr2ORVosNf+gk+h180tc1uBBWCsZfopYRc7sn3eJKv
         7YPw/fNPrpJpnl8Z2/XuXVM9dY0UNC2z+Af9MEMGh5qhG0KueB4x1P6hq905RxvibTtt
         9xLFc9folU3Ek3TxndPYUjMfIc22OqYnV0ujS54WYUiV28k0L6Ra2KnCzMBkaXnxhIet
         3PoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=LVjBWHR3KV0/umvJuMzdj/K98J9eQvuVv+2KQltJKPFeR/bzzFPv56wm6a938KcjXB
         izdi17k3U34KQEDIh+2/vf4zuF+mUpdmI7f6ul9WwZewn2sy+hQr/tfBa+yFDM37dGvk
         LuGwVmMaigPzAtIH5u/8qRueXH7WJKbfHZDutpI8HRwm62FPn8OPmz40mcWxCTVdjd/P
         7LReTyaTHzkdyDTiLuFJO6NxQkbKL7N1+sXzL79hfJfSg2GwcsPE2I4X4TPd5nrDbrZb
         GuHBhjbUNXTQ6mZiEcFbXlcXB14pYqKEyyGdnzFTzcrxZC7Ibw06OO3WwoADommL3Vhz
         hKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=tUp0x5kVk+2ytTfGJOkRrCritZudC4mi5wCcRg6um0LgqtAD/BT+inJH4UcWO0wmmp
         Uq9RqvPjVotji/iov5ukzhgVZN7mKxqCF1Gyw/BNEmwSPQnw7P5U5ZzH39D9QkI+izzf
         nykZ50zKzj7SIbi0v8YHrL4qFZ2GHHCAUiSazCp8kFgimZ0vauK+/E5bTpzLjS3aj7Mm
         Wsb3DWhBgzCcRIdV7qNJxthIP+6plXODYnHJgZVmKA/gWljm/KIDj2jHTRXTlcBPf8Wo
         MoAUYRvf+2zA3hgzYl5vd85tZon4rpX4bakmKyYQ/gOLtphtZXEylQqRSUTEVl0N3Ype
         /flg==
X-Forwarded-Encrypted: i=1; AL+hErEdCf8ruoCaoTSqoy/P9yCpWcQ0a9NPgM1if8h55AZJgDb35Ipj3qrmkEszqlYyBYTw1AT1m4lL0Jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Y6CiFcVC4JHo7G24SjLTUfgq3f+5VAu+jI6Bhgvtf5Mc1WET
	lJmV8vvXhRob8WBUmPhBqZX3RtV4iAY5fWLLHrC9EZcmRazJyjVDnExPgvwG3W5/FLnyS3oIkFA
	VSbY6BMihKZqDDSg+lqE3yJTKojw74HvykDJYxT6gnp2V1WPE96GLaFiG5Lfo7l3wUBbSROY/F8
	/DHaF0FlaRA7nCgZ9t3mjNb6FIBQoW1uIzV0KFVg==
X-Gm-Gg: AZFdTZdlgmwnF4XMur0SREQH+d2WWfoemLWLcUxxB6+xRaLDT0zxKSzuM1zICbhPt7s
	fbebOEnAZCLpIbk2UeLVYhc0wwRUgq8CFV0VaTfH+AdTVWasTfPHbf/eHCY7s52jsFh7TpmdcYU
	rU1/1X2KDa3Q8X173aLAo0rmRPXrZhQaFzYuwlZShY5RA6ZD0kgj1fxJzg2zJ3h1PIsdzK
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584135a91.50.1797003461709;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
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
X-Proofpoint-ORIG-GUID: Xcmqky26yaa4tXoU_8Gmrfwljv6wzj5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX9eYQnoxDa8RG
 sFhtrbEE8JsaL+1L6R6VYhquao6k3zMUioz8vcMtMM5oekgSAUF2u7aRQN+Dtyd9JciuF4CAmjz
 4xlVeM+P57w9nO9auWkJEivoZ2p9305PRi1w3WsMc0qardhoTIveCNwaoZ5RJ310slo8Dn7s/cB
 Jn6kdjVJtxrSrEnKFT+h2Ay030gewiprXCYpgd32/6ynWftV6j3BHc6tLXALSQYSOtr8Arslx/b
 3/eznFIYO2wJHQlemLCRpjXLcd6hpEHEuU58voPP44lKARPOlEuop0oNsnJp0UhgYzLpN6yiWNq
 ftBdvrAdYaBYXw3KfErXhnJ2hoVndKz5JEk0yVxdejfU6odnHMm6hoZUH8XTNNnjUotxrEB2c+1
 MPP2ZPSMtcrV4YXGplbYcZXAnangyuMP0Kz6QnXhOF1UwG8arSd1twdXMySgfNZfqZxK9g1+ush
 +zy6tC8nb2ZC73tiNUg==
X-Proofpoint-GUID: Xcmqky26yaa4tXoU_8Gmrfwljv6wzj5Z
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX2GMacd6mgaEt
 b//Of0JVWOkxCb/V6eEyjezBO0btfo/JvIIR9i8+P0Vuecj4CmRbEk8nOAgnQRU0dEiu7sDjVgw
 JRmdfAS9YqNoKv0gq/G5oZID9ygNj6I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe
