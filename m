Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380631;
	b=tzxpwsIEL7LA7NWPEUfLY2F/cK5dzo99Ql5xDfo+8RAZaU6WCGZHmNgd8QKO8PxKegJe
	 9p3vzmwWWFg4aCoA7an4iIMpuD/8bsRnKgPblDPV/ey3wethoBNY10jgXAXwQM35RBF40
	 o1R7fQBTs80653rgaqsCQstOC4wYeTWFZ/x59Vl4K2NvHKSiAiZAICk84VQEOBEmY+u2m
	 suJEncEWvPP2DRGRNMM2Y0y9U+bjcKd9acwnxnDL2H+A4xBz4Wx6r0smTaCPcI1E0gV8f
	 1YesVxzFaPqpCSYV0+9jvwq3JznI5tbYN6afmMNZd/Ew4GVa1cKZ0h8k9Mto2tedrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=psp/xiEY6XhyoRvnofX9lVJASdz+oF1twlJn8ceYgS0=;
	b=AUuLgE55RxkSR8dOsdl3ps/WnAlgMn72lQ7B5WbNT4RXdIFNfbBe4+cOVOZcq/lL0Ko5
	 Lpzqq0/Fvq0ZVXKcI9C9/qt2xdM+OXuOSJiFj5RZsaMHN8OY6KNInwn+UeVG5D7cLuWCe
	 dZITIloQtW2HPtiWilVwDayI12gFgLwVPPlYpJ6o9flbP9bu4vUwVG7B3+H8Fc9DkAJUV
	 pYdVdf0DAzQk5jKy7MhT3GaUw9Jpytl8BmG2O/YrPazeoIV8oz/2YHGRw34nfWELS+Ead
	 h5JhqD4SeNY/FCixU6I7qcOeGHRhlOeZZWs/9Lk3Mlj5A77ryqvf5L4jdwGm0h/YPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DYrJ2+6C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Povkbtur;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA46606A689
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 10:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA46606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DYrJ2+6C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Povkbtur
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id C8C3AEC019E
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 05:37:09 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 05:37:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796380617;
	 x=1796467017; bh=psp/xiEY6XhyoRvnofX9lVJASdz+oF1twlJn8ceYgS0=; b=
	DYrJ2+6Cj3izcUwpK+7TyRQlQBC2wPl28sArRHx1nAGNzd4MLCVjGCCtebLnIYRA
	ge0fIB1uDzQQljMXPipiSFxg1+O4IffT22iryZZUKLIZSvalATrFQmbxhVqI+NPS
	uanY1pedzVxihVPlea9JJolVY+RAjERNnNlbkmsTMuuAPO7Y/AiSjDMJKWi/XwP7
	QaaM28ApwZmJBDaDjWO2JrBnwWvLK8Q3sJVipYh7KckbaAyCjya8/5Wx0ZaPoRA5
	XbPnc+5RMzEE41h15vd045neR5V7480r8FVw/G/ZFC/oSIlnvAGzAxLIHA0RrqLc
	cGl0WGo2kEJyIuc7xAdgAA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796380617; x=1796467017; bh=p
	sp/xiEY6XhyoRvnofX9lVJASdz+oF1twlJn8ceYgS0=; b=Povkbtur5FX0C28Jl
	L/Xx399Z8Vfgxx8FQRaR9ORFeKCi9ri49LBRdl0Q4rRjFignJ2ZgI3NmGtT9y1e/
	MPlUVK8FO1MMzkm8a5oiQo/WkNQFsr5i+buISu9f7NHcL+hRRbzf7IpRWonv6NFQ
	Vr96r0MLIRdyV0IKViflEd7xmDPMxF/5a5egUrrA2Q3BSA0x0QGxeT8zSv5YAFjj
	6DroFnl3H74zSMOz+hh3C+0hBPA9H5sLUinTw505htZrvUyw4RB0AoGhhPnihqtl
	rUabPVWm0r5nNb5c8T4pVPpIj4dS+F9/OmtpjHxCj5rOqa57cYqHdO718U0lviiO
	AISbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796380617; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rQZ3tlVYaVhfnNo2aaVxuRUC/25XYQzxZ6gqVh/iFjfuAwW
	idEzRQzU2j/Af/04O+xIeNOLfRR0+2WG/+bDn3HE/VpCUTxloGJFZ0ls3iRM0aF/
	VHfQcELE07WSGJVb3Nxe8nHb3r5e39DDn2ft7+koVTHj297C/qkHM6sm18SpHmw7
	fQwUuVD6j/CrP0w+zG3rmVdTxCRtCA3ss/Fy5mhAQgmrDd0xzFgkwsx+jlFkEwEp
	jIjgjvKU58wVRdRVGrkI4RAUydwMWu9C2TNl9i1PlZowSgMD8OlXtJaCN/N1B61b
	sVdqbMRV4xNwv6A7g1wDRre46mZraYdOv/z5IEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Tz7m5jnjOTFKPHqbjBjXWQRWFTDwVn7URQ/XGMAXyJc=:jAFN2qOLFKrXpx4sZXGQ67XN8d6Zw/ilbi+/oQctrtM=;
X-ME-Sender: <xms:wZcSa_zk-prD7WE1rNBE5y0_Yizv_m0Uj9sidBHYDpHhq2yMBI2osw>
    <xme:wZcSayG7bOI_rYuIVEmHf4Q6SPq53jO3BoTVxCB-LH0WrZ8SPPeJt5kD8YvsLheD4
    G2JcChHi3ZmaKjPuTWsUPeUWNxeOXZXgua-MQgh723sFVQvRQOGUW5f>
X-ME-Proxy-Cause: dmFkZTFfQ3aEa5TPnU5bxjeciLiql91K0MxxK1ft9cKgkt6EPHw2EU1BFgAEgUOhmTfGoZ
    VDBwxekmL5+pcHvaZlSKx6hTlx7mWDZyACOAe7MqaloWeBLqbkGWKubUkU7zu5vH6riKtw
    7LaWEt18+47khHnxo3H9UVYcILi+3iGbmnLauvlLp0A7IyedBroY8+PgB7xp228GMRuWat
    lNPUF8KI51hQ6hBIbR7HVemsGs6qQtUJ0TvOcY2bfDzy+9cGkA8GWGdm3cHqhkhi/XoUoo
    OdX6Qfacpv1ICA9UD2Wb5A1F3vP5NjrF4IXZBs0q+JZHTjoripwZG3DETLiE9KXdSdd6AF
    7pl7Mk8L8Cw3w9x1H4ZN7yEelP18d9IV2oWx6RO/BoyxO3JyxTv6NLItDZ1wDJnEuQTvhb
    do4PX1XJtd1Mt0vbVKD3I8M5iYLzx7mFCgCapX611RtRi79vNdSjWsJRpkytpW0iiRKQpd
    sPrfYdb9/kkyXkjl+HC/7ObROi3P/NkdHdiKNbvWMv2fQTVu2zBQTn8Hq0zZYpHYloRp0e
    1nYTWdqWIG5LPmy5sabMZOss6d91EsYp4/SuFRSuv5fcR/ZWM+VLc5aCNKVoSALqlXMudw
    i2wRDU2nH4sQq4Zsg9/XB1yGUzKPm8e7wkymwl9+1n8CefuG6rBTQNyu1s/Q
X-ME-Proxy: <xmx:xZcSa_LEUGz8D6cf3VRVOco67McnxAs24MpikSK89DSxaw-8FtwgNQ>
    <xmx:xZcSa1_yLaZ09dmOJklQNhuO0vn74tuMG549PkhXJ9NCpKzf70tKhw>
    <xmx:xZcSa6eVWBzXp-Jdu1k8-dAPxB5HRMGrKB1wCGVsfgufCVfIM14mCA>
    <xmx:xZcSa77x5J0e1JKhOH9Ra7gB4wRMJkQ-cF2nYEdXSq7ATdv9HkqvBA>
    <xmx:yZcSa5CxXxUhZwuBHhqLkFXtvkrbxuIap7KpMt08R5Z-RRJeNyFfEWSl>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 711F632A009E; Fri,  4 Dec 2026 05:36:49 -0500 (EST)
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
X-ThreadId: AU7bKarcy32Z
Date: Fri, 04 Dec 2026 11:35:28 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Dave Hansen" <dave.hansen@intel.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Daniel Golle" <daniel@makrotopia.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Kees Cook" <kees+treewide@kernel.org>, "John Crispin" <john@phrozen.org>,
 "Songjun Wu" <songjun.wu@linux.intel.com>, "Yi xin Zhu" <yzhu@maxlinear.com>,
 "Rahul Tanwar" <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org,
 "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>,
 "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Message-Id: <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>
In-Reply-To: <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
 <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
 <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 3, 2026, at 16:17, Dave Hansen wrote:
> On 12/3/26 07:06, Krzysztof Kozlowski wrote:
>>> I honestly don't have a strong feeling about it either way. Grepping
>>> shows only one other existing .dts file in arch/x86 and it's from 2010,
>>> so ancient history:
>>>
>>> 	arch/x86/platform/ce4100/falconfalls.dts
>>
>> Thanks for pointing this - it should be moved to the same place, e.g.
>> arch/x86/boot/dts... or this code here should be moved to
>> arch/x86/platform/. The first option is however more common across
>> entire kernel.
>
> Are we asking Daniel to move it, and then basically follow the pattern
> that X86_INTEL_CE uses?

We could also consider removing Sodaville/CE4100 altogether.
I looked at the platform a while ago while doing some patches for its
serial port and noticed that it was never actively maintained after
the initial merge and support for Groveland/CE4200 follow-up
never got merged. The later Evansport/CE5300 is a PC-style platform
rather than using fdt.

The only references I can find to Sodaville in products are for
the 2011 Google TV, which predates the upstream fdt port, so it
appears that neither Google/Sony/Logitech nor the aftermarket
hacks ever used what we have upstream.

    Arnd
