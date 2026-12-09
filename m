Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821330;
	b=qIpcNkvA0jwn7UlZ2Khat7DhGhGCup4KC6zOKTFYBPI6Wpf4iVYUYD8P5QHGs5f3QivT
	 MxNOW0rdefJ8p+Vn0OtZNe+E4d3GdQezH7mQPOT+lsDMaSxU7kE66cS47/+TFyIxjrEaI
	 JiuSMAcAPMxcNItkMsGO7wVQFq0g/LO61v7pbVt6RcTXatZx9rZYzfOx3msxtz7QTob05
	 qYCxYY3ndQ6wbNWiTIC+yT8B6lX2bGct0Z1ce12PfT/+0SZO1XFRrkolt8d+JS7oViQfp
	 JGscnauMPi2XwUWqj3HKe95QxMIEIRk+e1d905gFqbxYTr5AUrgYn6yAaGmneqSwV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821330;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=HbKbaKlYQOdW2F0aLbEyH7/oNUtQ9Lza+Lj/LR3tWDA=;
	b=QgNJUzIOGRlPoUZiOfQiNqqN5/EYKfWfciK0ae1+4+OEAhmJqbpX5NlnyKloCyERZGi6
	 WQNy37C+wEUTx0Y1TAgfC5775HCMI3MPBvzAV/Nj1hh/k4AXqnZkwQdjnMKqiZ9CzVCKX
	 6/FDBcd4/7s9HkSmPHD6SESUQW4xR4/ry0zVSHeBHp4iit9c/QN2ozDKKSnVlrMUoJw4k
	 3MXDg2A0Z7yfvKR9XtkfCDcbdxGHFh3YHc0+nvNJrJ66xR2XfGgRycda53GEsveDevUba
	 s3IJMPEBoVxFxqzLZ54i3fJ4cwLKmlddlquEZWbf7uiyPbEkKerX4fJXSPJmN6Bg/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=ojWfSOfP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=orr+cyqX;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF80D606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 13:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF80D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=ojWfSOfP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=orr+cyqX
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id EC67D1300FD7
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 08:02:08 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 08:02:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796821324;
	 x=1796824924; bh=HbKbaKlYQOdW2F0aLbEyH7/oNUtQ9Lza+Lj/LR3tWDA=; b=
	ojWfSOfPXO0pwl55+VtTtf8C9bKXN6SHP233EfEd2jgkcK2lmcMXg32EME2L64dV
	iFgqlcd69GeZGlJMdSSL6BBjvAzyNJql0aW3jqCdF91cggox58nXB20n0KBFy5Mr
	ul12HXyI3FmcpUCs0LPfENNuiDe8V/g4Ujn0YfS8E9amIaAWM+hOT8l3ls9GEqRT
	XLvFgGxSsIfLZL+lfX1X72ZN65Z37cm3toZaCGx/WF+0jMFkfljUHZahFDVAcVaO
	vpgLIluwtGb69pTcqKNcBrGGkkgQ/Tdgu/iCYwZfWtmOb4rPTqTmUBvmj5bTgbr/
	4r6YOyARbJjyTCxrWTnJuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796821324; x=
	1796824924; bh=HbKbaKlYQOdW2F0aLbEyH7/oNUtQ9Lza+Lj/LR3tWDA=; b=o
	rr+cyqXpNNnK8d+qT/dSsZy6yhmQ8RfqnPXrAZFKvKjWaHKyqR8ads9nmftLIjZB
	/HHMuOXm2Af1lZAIzCFBbJswckHXzJYzcpBKxLIQFcirJSXulX58Bb6Wbwrygi6A
	Nwa75z1GE9EwS4AklT+N+TBjqC3cPozimeWpY/p/39yELAeECFL8ag7vIkFxjOIr
	RgP3eAOuDzgE6wYqHppafYET5dFuJFAwsxOKvUtgijdEQ+d92iNw/ZSRu+vZxKgQ
	6mcRXdeducUJAZA5MORM0ngwq23jMx96dMj0WTjqMuLflv9u4uYU+NYWeltYyB+C
	un2/soLvfDB/pewYl4JrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796821324; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:G+3PAKl7WKoFMe62BrT86mMbUiKiFOjgbjfhdok1X5iCsNv
	5QfhbPd7H9ZYg/D6/VqeK7fvTWs7hHrksTbVzOo3AFIeEQmVgvb81hcrWXO3HsyN
	gx42cIAPboIngyZWYLkDEXuvX/LsuziujFihKaurfN2HGOybahe+s8s9mC7S0VqP
	wW5EeAB60JJyYqWHC0RfcBUBMrObS3bpOpDsd9iyhHqCXg6BEMGZ5no+i643HAdh
	ilJLMu849qafv9ZZJtarFpiyA+JY6sqx03AkEStGLZp7iH0qgTFIRUZWsdPtASln
	I8R3GPDneXDyePQsYATRm7P8JA4JjHlvPm+BzcA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zhzPbrH5eUGyzfZ4PiWwyi+gucYRcoLo0budYK5Zba0=:WHxbylfwV4rKhBP0yLi07anFMQpiG5wcNrK6gKy4EY0=;
X-ME-Sender: <xms:SFEZa101j8sbBUi3flGbqhffZ7ZIJek5c9uVfYzaaRUN4bRNtdDdog>
    <xme:SFEZa24aNgkvpwe7uLaujoyZJ-ZYZCro2MXgnmTchxInNKeyZWgBfUphwUEoosAOm
    4fWTLT88pgIINP0GWJJuMgC9-HLyt9VNrblBEWwsTInuVt3OWC644c>
X-ME-Proxy-Cause: dmFkZTGhKY2QVFeEiLm8F3Ysa4QnZcRV+jPchO5zWBBmtAFFiLE/KWzQem8ZLr0D1R5Z3k
    R8bAeDOPRF7bq031cu+bLItjMwIf/hTB3AgEB8HRQ7MgBM8hYHFszX3Cq/MwgeM3b3Qv4o
    mA2mUVQzUD9v1WavsGcTyn+oXt46wldnGfzXUliv/Ic+x1lFsq/rIZ+0FVf/m9cDauULMi
    9fTKmWPL86RACPzSS38UW4WfmF75L41/3EGTzZqFgUtOmbVTq5a6ZcPbpcrVaexnZhZ/ws
    9BTlbJbawEvm+CuF/uG7wyg8ZqoNMvu4BYslge9aXD2vAsoqWLXb7h7g+oWiqq8uH7uzaP
    ax0fNdPqNR92wd2k1mF7UxkZdH6HTqbt8NwRwgtfqtHXGDwjpBGqvpVy23esk92shm0vU9
    CZtA+yxlljFmSDXKy7NCwwdFX2q5rhlAsrQxAWQHe8yJVlfjHU5n2djXjMX4G5llSp52YX
    m3SJo3qJ9MNMBYyath9FWRresDHanksm35l0sw1BcpU7cezpeatQMrAW++MYhzz5//JGDD
    DhitmEUZaYwF9NHc4BsbV7Hdwxg9tKwrVTkRetnKZIKqDeoN1mbgceRMYCiq/j60ezlW7W
    fmuptAyc/3bb+9+3EQ0Aoqq6Rhn578q2873uupbHRmaQApjb/ZBF+dgMtmBg
X-ME-Proxy: <xmx:SlEZa2kYTSl5LIzarCfYHBVBCBKAM9ZANoBU5yyaW378s_fEObZGrQ>
    <xmx:SlEZawabQZvlWG3J6quV4559YkONA2JAuYJzyKyo66OYCrMgRt7lgg>
    <xmx:SlEZa4Q63LDZNI7rwx9UNAvpeGH91k_cUSINHY6luytfQlksk2AJ-w>
    <xmx:SlEZa6s3lKFHdo0nxTx0G7PkkBMjCyEagg5_ZGlI4IjpYA1JMd-gWQ>
    <xmx:S1EZa1Ym7BDNeG8niMcye-urX1IKNPK93LMUApJdsV1vPibRvQ9KeLks>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 63151F800A2; Wed,  9 Dec 2026 08:02:00 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AbRYfvAqitlg
Date: Wed, 09 Dec 2026 14:01:40 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>,
 "Linus Walleij" <linusw@kernel.org>
Cc: linux-clk@vger.kernel.org, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 linux-renesas-soc@vger.kernel.org
Message-Id: <7239f634-1cfd-42db-82b8-e15833be41c4@app.fastmail.com>
In-Reply-To: 
 <CA+V-a8sFYFGdRo-huRRH6UzCvNo0MwYAPOMtyKchT6wSRYDoew@mail.gmail.com>
References: 
 <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
 <CA+V-a8sFYFGdRo-huRRH6UzCvNo0MwYAPOMtyKchT6wSRYDoew@mail.gmail.com>
Subject: Re: [PATCH] clk: renesas: rzv2h: Select generic PM domains
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Prabhakar, Linusw,

On Wed, Dec 9, 2026, at 10:03, Lad, Prabhakar wrote:
> On Tue, Dec 8, 2026 at 11:32=E2=80=AFPM Linus Walleij <linusw@kernel.o=
rg> wrote:
>>
>> The RZ/V2H CPG probe unconditionally registers a generic power domain.
>>
>> With a board configuration that selects CLK_RZV2H but leaves
>> PM_GENERIC_DOMAINS disabled, pm_genpd_init() returns -ENOSYS.
>> On the RZ/V2H EVK this prevents the clock and reset providers from
>> coming up, leaving the serial console and SD root device unavailable.
>>
>> Select PM and PM_GENERIC_DOMAINS with CLK_RZV2H so the driver can
>> register its power domain independently of the other SoCs selected.
>>
>> Fixes: dd22e5621749 ("clk: renesas: Add family-specific clock driver =
for RZ/V2H(P)")
>> Signed-off-by: Linus Walleij <linusw@kernel.org>
>> ---
>> Helped by LLM.
>> ---
>>  drivers/clk/renesas/Kconfig | 2 ++
>>  1 file changed, 2 insertions(+)
>>
> Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> But I wonder if the changes should go in drivers/soc/renesas/Kconfig
> for consistency. Geert's call.

The latter please.
That also avoids the issue of compile-testing on an architecture
where PM cannot be selected.

>> --- a/drivers/clk/renesas/Kconfig
>> +++ b/drivers/clk/renesas/Kconfig
>> @@ -274,6 +274,8 @@ config CLK_RZG2L
>>  config CLK_RZV2H
>>         bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
>>         select CLK_RZV2H_CPG_LIB
>> +       select PM
>> +       select PM_GENERIC_DOMAINS
>>         select RESET_CONTROLLER
>>
>>  config CLK_RZV2H_CPG_LIB

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
