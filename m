Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002876;
	b=iXIJZeQGSidBUAsbJcqPlByfm6xyCSkeHGvCB4XClH3ZkzmLFpgWZB9EgW4Hg8i5/VGY
	 cfkFepPqtsL87ZDzvNcPSDxbq1YdfZlp93d+9QBDhNOcgUdyjD3cqMH8DIX+wxaSRy698
	 HnV/N09j0fL01I0WGHAv6hAWLlUDvp6NCHcEqLxSUUQEtFEvi/IWyHHxxlScNfzaYyvqK
	 qsnDnDOT+/I3Pwr7c5fxw00T138OwkQY8AP7O5COpt/r2nFEFVG5d13sBXd2S2mP3z5RU
	 iX4c9k+XogasiDyRBkqSexaew/9uIyppOz5SBAnJlcWeOAWBzYxGf8oY1Awpajm/mFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
	b=rni8fmZed6jJi5AK+9Eq1gWCfhthFT8scqJLygo5W/lE2EJfwsr0UHwZ+5xv+M44Px5H
	 32N/LVy9lnivbZcu/t6d1u9u9YoRuSBQPIlo1D3IdOddaNOW5w8+ErZYAn+1ZAxKWcvHv
	 XDvt95VdrIsRH5VtespGy4t2I3vVl6bNzJ0JPh/WcSW7oAxj+959ZPfO2UW/UV5xcWPrt
	 P7Rb3wDhzbsIHGo1OjYMuoMHWksMoW5RtrVQfOly0RBfEbheJLXLW+Ji6VUpSuDHYJr/C
	 4CcgUI6dCXy7gm/IFjPETMOxesR8PbkYWR3veyoSkJjj2Y6D63wjU4N7MPe+Y3I2nkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B1C606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvUko3775333
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3hr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db196d1845so942199137.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=YISmAhqx3X43WhYM9n3fk8Nk0zDDgd8FIRhvc2IZaecQONkCdWtDVnMnWPN8aYULC7
         q/wERF3UMhopb68iZq0DNAF4tumaEGGx9qqCQLugH0v70bh6sowpdNznN+M/rmFzzEiA
         jHS94zbisl1VQrBjReyOrdZJROMshYpdHGinINTitV2bSfLrVfaO7kgdxn9rmQ1Q/eMG
         EPl5HFjusg334IQHDi5M+JXPftXQsSeFLvKKZq0OwG1QIlsxF9iOo6y/X756+xWAUJ2M
         5DH7UHrBgkfcOvn33DdzGrDedYWQgI5iXo+zXBnU4lF2DL7CCcYjgE2B8xyhCfekECzJ
         eESA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=fFJgZyyX+cxJ8bE2cncqWBGN6FOrcnBcGZxqW1lkuZU=;
        b=mJ3yFWJFYx91Ws4OZPhia86Sijp67j8/8JMIlS6KkyIipGUR/pY2sLilu2kBlRYrzG
         krz4tyPZ5eskPLFiEYwZG9aTmntG8y1jP9+tUoLQCKk0goxRcUR7iWowc01RteQPywAC
         7VHjFgK/X8BxN5p31m62jcZm+tPNnz5OmqPNtRODDdSDP/OLEJgdUydakEk8/s5f/PN/
         ux+2Z1Ld0UuV42OYzeJPpzFTb5Hsxx7K7dZSvGtgGe1FYrQx5E3mmnKoSrzf1S/tyKWX
         NhBbqsITYyhYZm0DwV0FZnEc3z99nN/mzptzI/z6XpHnKElRLUU+br7Nv2wbofbeRSoW
         rFZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=KRtJ3xVoDVwnZZY2DMV+JZar/ozeKiMPwkpOdtq1uof8Zfl5W06EeoZdaTOkMb3boY
         mJtHwSFpYgshPfR/oG9LeOveUusQyiDapYHbhyE2XMGsKaKIwBpn/5LEqoXxKpmnSlJC
         64O1UIjrtW2K4RYqmQcCdHQijne3k51xqJPxXnJnVPgNZtco3XZVEEhUQ8OEH4VqLurU
         0gwdf2km36HqobDumhoxnol5vv/3gyw7j9XdkSx14BrfhXQygzdkg+PKj2SP+Sp1H0DX
         f0csdqRU2m/MMpVcWLiYZeYp3WYwF6FVh/LMz31FHXFAAYxlhAe0S6phdXpyaHweUZQC
         eKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=z0CCp8vREiS4Q32+CW2YA947qf3nTeBEb+mEDqRJtK6V8eQeHXHcNquHKVLOGQp0Cg
         LHvXI2Z0DbQl6JMDl8ESNMJWyEAd/uui8HsorghbeRAXHouOSTjSIGHB+rnpaE921A2R
         oFIue+mJDFKiNofneWrX1mBNz9fnQxDgrSkk8lG8Ktog7KW68UiAqEGsekZndvR0rNHh
         24DUH9vsFnAizV6wjJ4i3/YoFnXJ2QQuit8ORE9q00AlgDJ2L9Q3hGdwKYnVJ2C/q6Cd
         tlUa8H8iYfLkzTUYEQqHuZ+YT08mgGhvzZ0acbtD8YyPXevwz6cNRFNdDEl2bvToOEw1
         mJMQ==
X-Forwarded-Encrypted: i=1; AL+hErHlwbP+6lKmLJxp+VjkSh5i+g+Sb0pkH9dCgRhp5AXxfBi9LeqK5YkoudeBce7tIf5l1I5vqx/ff3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIuPSVksaUvdFoHYoaJhke0o2h3naC44ZM820+hfCROGOnUf5F
	LalMUr8siTqGYZaVRBKGLQXz/60CsNu9Y8ijZWM5+W1Olxq4TWHVLqeEXwMwVVFqyNo7IfApP+A
	CQ2HzWy6zOhqKEl8WYAOKO9JtLKqXVSIVPA+4FLt2GmL0skruGJHrIArb6AbDpMVU9VE4w1zNs3
	HtbrKtPciuG5f5aN2l/9IhWYfrwpL8p1s8Zw9o/g==
X-Gm-Gg: AZFdTZfMbWYNhEfcjhVDxevhWh0wo/bzKfubak5xh87I0n4EskpOz3hNlLihYb7qZ+S
	5ruyC84+swIHTosQ/wk+IuuO1noXbmwPEFQNOe+tPWFuY4Rzb5nlBNQ0jgFavhdp05cFAZ88Na3
	qmAqgrzKr58V4BRJ9FQG3ghzsPR0SRCmTvDXYJwKE2ERqIpdKCIpGGrtWblb4yDZvvAv1U
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462168137.20.1797002873932;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5/lAv50Q1KF4
 +XRAkl8SgTQEDsZG6rzkFlIvXuK5xgn1SXSFFXDUhF6B0qQkMru3/PuQAvot9KPUJDrpZlT5fzQ
 zf4XSG50pJV3oBrmDjER7fzgWPm2Z0vuUcsffhFbEYxXGfRuEwH1oihF9asxUJBFQo6cwC1u9Z6
 cjCTto2JwTkOJ51u4ySe7XKxmjoMEFdsEKMe/0whzx9OnHhcGll8Oin6qAuAl0a+sZ4K2cbT26O
 ry5K2eLgG8Akv5ZObcPiRy5MonmWfZRm+007ew0irRR9rkK0Osu7sFj9BX5uSlmnY6v3DqlMLGR
 8Pc/jNjTrQsyFX2t6/ReYxzk510iOhPOvpSc4obxZl03mSdsgZ3ElGrSRI0dnOK5Abcihg2oy9Q
 n8GwBV24QJrucHq25U2qu21/i/SQgegsXc2ZXaktXkKvbMft1T5Peb8ZmeMZIOjsPllsC+cG7oa
 u7ecNHnYB2JPOTI/0ng==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c167a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: nD_zprjg8pvmQ4xNevIUW6g60ev1-Mi8
X-Proofpoint-GUID: nD_zprjg8pvmQ4xNevIUW6g60ev1-Mi8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX9KGohjtCVq8Z
 shWw0ioKxKnM46T4GM5R4bhoeUTubLY3HFvdVhv9gZJ2AJ2UA9jCF/qfBNA/1lN/K79QZAyRZmD
 5JAfY9fLro8yH4A3a9a2TwW7Txlju4A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe
