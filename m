Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430280;
	b=Oki8/JGiCjsGDeE4w38t/i6w3MYDmIgzzcvHdN1pbtFyxJIPRtROWREv+R/x3cfZJniL
	 e47ysKAcmOseeaRrMUBNzrNiAxdwnBwte+vqCNjBcb/HYRwZu7dYgDrEnMENVIKDjAVZQ
	 zxRVOWplTcba7k+/Q5OKzfkfSGGEqXKNpYLYHZo2rEOVcx+a/Oexq5RAXLTUkLTpaeVDB
	 cOItdIRdWNc4wLaKEPGv2oaEcEsabe6k31TgGKwrkLXxqnMGr+UyMMtH7D5Pf3GQxuBQ7
	 EJIRA+229q4lk6Xr1scZvG3FOdf5yNhcdTKb+stuh1GB2g2NQ12ndsWwTzrPeq3FEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xGpZ85MedhoULFqQ2TaX+GQSuqXbVwbr30b8uHr1G8w=;
	b=AaKwn+dOVZXMPBlKcBe7i4GlL/1x9IVr4gpmvzphRg5MMqRyTbrO09+a1lPwzjZmjclE
	 wvd2w3vkPpwsPffEio3NPVAheRMEysx8Bpx6QFia/u2BboYb7O6JFbN3rHE/nfROu0CSP
	 +xzpGGXRUqZk12N2qIqxsWznHOjAzkeiklr4mrMW0391fbSrW/5mIBXQF7M4O0FAWk9zA
	 1LiXpmTKi1LwSECdPk3GbndYe0kFKdwS2Gflc38QQVu3eJrGKsNQvmHV7i7+Ka1/LquhB
	 m3EKGRX0J/qEJGJtdAKHfwFiRgOc9TKNZv5ZbI2qfHtma+27Q6GJ9H+3vhUQfXF0O7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HgHjcbhI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bVcARdWd;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC054606A32E
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 14:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC054606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HgHjcbhI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bVcARdWd
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 08F72138030B
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:11:18 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:11:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430271;
	 x=1797433871; bh=xGpZ85MedhoULFqQ2TaX+GQSuqXbVwbr30b8uHr1G8w=; b=
	HgHjcbhIH8Zj0LTgRVCbPGSUBHAUUg03S2DgFdD2cz6VuV8KpOl1/33cL4lnmUB1
	jHVw3QibMW+PCP5jAVP6xYhDNAdEJCWxa+A3IgHaPGaa4hsJXWUVr/IcO5QDK7dQ
	NXCKM4jROQPD1eQrSpV5ei2I3XyIC2TN000bRKlIXmFg0SCehPCmnbrPACeIwK+j
	cdcYdiHLKNJOhgHXZOPsmmRO0AnwOn6ABJF31ydgUNjLjjB06gtimS/mrJpkxAOn
	hjtU4Bw7T/q1RCB7KbE9L6GCaRUpBmYkM11JChqcyEZA8H28yV+oWOIWoypB2FbG
	9sKP12iCstSS4XUCvzAowg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430271; x=
	1797433871; bh=xGpZ85MedhoULFqQ2TaX+GQSuqXbVwbr30b8uHr1G8w=; b=b
	VcARdWda/rU9J3ZdBYO6EB1MWXtucE1UI42KijRSUUdLFe3Izirn1RByHqZKow01
	8+7SYbzMWVlRDEMQOsxlv4obw0CXY506KWBz3QCF+LcPZjGgBi228Uyxzc5c7d6K
	RKFBs1GziV2rmBdj/2uKuZ5JVw5sOViDjdAcnz86deBHEb15XKav5QSNXEz4YZEw
	eQF7rthQcpT8gfBxXu0ZY3S7TrcUjZxQyy3YnvZwMosr0JBIBjuz066Md3WShvbh
	jlXzC8xQ9aE6ZXj4zjGIKZ/c9PS1HEB+7pBfzZvsS3WCwdTqmIyJtVTafSdDZhci
	gCtiWVKLFD3E+1ldHXZVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430271; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Y9kX+/NNEnL863o2ns92v2MFYEqKcbdEwWXTtUSNjFa545F
	2hsM3FKRuwIiBfsaH9k09jT0hUHfW0u1likeosDSjAquBHLxCKO2VPGo1HxjSdBB
	D8XSQ4rMJDVQ5VFD8oVwcCEgYqUmmiCpBbmF1cdpiXleTEURva7L4rO0i6l1w2GE
	O70LyuFpAVBXkS9NHv0SArV+V6pZRnR+Q82XFP4/ctDqA34Fxoom2wLkiHvRdyAV
	RFGL7yPQxARSIPzpKesNAuf1LdvZYzMZqL8y/Bd9+v65K+xhJM2j5tTD/SYV+lvS
	Zq5pVpE3QG09xtyJ5wBV5NLDy6Vbm5x5OdWALuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XzlZWuDS99kAMJtNhZV1LTgkG6HZzJuklxT3JIbqjN0=:H/wt0tSezwaVj4iaVpzvFLKcKzr9OiyqFPZxK3lZR1g=;
X-ME-Sender: <xms:-Jsia050tqjhBvfxSBZPmiNSI51aNRxjVqv58J83eb2JY0qCXQ2jXw>
    <xme:-JsiawttpHn44uYvcKzHA39FoaxkCU8BBIYhs4JAxoEBieTMACxibx1pBM9tRsbtv
    BclxnDY30f1BdUP1pSrA8dyNvFUhbvJDbyU2lC2APi2p5O_bypTea1w>
X-ME-Proxy-Cause: dmFkZTGVQYcIjs9dCsnTM3QqA0choRzoHH7WkpEX5wmI8o6ypRgxuymT7fpG2IUcJRKI/x
    eEzYd2iibFUcBfAKf4h41Hm878inLtMLn3BwFB3mNeVZTUlU5DlKSBUJ5ltHZRPU+6dfkg
    skvTqbJOPH2MpMED/Y+7S/Wf6MhJaZGWQlQw2k0k2BdNqyyS6N0jyZBquq11BFt9oebU7D
    1LSKFPxTHAlFnuQwX+HVINcsZyLO1uQk6lPMN5oDhMTq9Gys6QZgAVQmNRxCVGsDCyEyr2
    AbnOzEDZCY/i+ckoLdC24CWauybbFJj/JbaffqurOCUZCnYv4TVv+B28wcwxFvsbGltQAw
    6XU6mKxq1d2RHHQCR5pT6+YY11DjtZ0SKxgLBDSMIfwx7dj2FnsN5IA/6UZOwTVrNySNut
    Z3HRIwVKTc1wqmdv9ZHokPe2a8zFdj0z/0sTJFC1Vq+unye2dVerzVrhkWG7ONesegqyyA
    NSEYO7iQrAWMKG0EfHni4FQO/PA2XHIftCDlJV7DzTEhmwWdQCs6Lw44DquUkqmDPwYE0I
    u22gC23WpKFXKtsUH6mrwetSEiCC2roCv//yTPe7C1DKi/oJhwL4DDqTn1bbEJXCvm+njW
    ZXuBLQyt1ByRuRk3Bac6oNR6V4+FASLvSQHDnsIL5adW5Hkot6T7Z1G+2Nzw
X-ME-Proxy: <xmx:-5siaxIQKvSAAvDTw0X_7CpuodW7ZlWD7cPE9-DR1B72LuatwzHJ2Q>
    <xmx:-5sia3qrrNeFc2IEiVmqajHE56ubFPnYL6jHmQ2lLuY9OdkuVvOUXA>
    <xmx:-5sia2o8Mh0DGuu39quX5otD0DqceI6iluZFZ2M2dDPgrY1Nl7nb8Q>
    <xmx:-5sia1G8z0krRHnR0E15VwWj7k_cImmHV1ryuRxmZGBDYWyW7IuEVg>
    <xmx:_psiazudlotQvOIsJwzgESnFkyD7e-dzpCtIacbmrFmqG6rBlHyB69c9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 01F89F8009C; Wed, 16 Dec 2026 09:11:03 -0500 (EST)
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
X-ThreadId: AcUxM5qHoIiJ
Date: Wed, 16 Dec 2026 15:10:43 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Claudiu Beznea" <claudiu.beznea.uj@bp.renesas.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <3f390580-6a10-4128-a4ba-5af2aa2860e1@app.fastmail.com>
In-Reply-To: 
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 5/6] pinctrl: renesas: rzg2l: Add RZ/G3L support for selecting
 I3C power source
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 12:37, Diogo Ivo wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Thanks, will queue in renesas-pinctrl for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
