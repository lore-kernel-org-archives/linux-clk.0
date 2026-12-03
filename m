Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316776;
	b=20zcYzW9Z8FV1t5tdC+cYayz4eIFtBFDhFmYj9dKEnczkJBRqjXiRJu5/jRQcfd+bI72
	 hxlWZdYDT2XeTuTrSdxTn93FpSY4nB2omJfxttPFqvvpGxODwESNHFoife17BEhxAnMit
	 k14tMfI6tv/EXeFvpR8Pw0SLFazEgTD1TSnKFdkmct/IyW419+LpqQBVsIJNgjNxBRTQO
	 4bXHTuG6DzgZNI9ms4NqrvdxXW+vVxUsT3shwoygTI/KHLiV3xj68MeRH7gfVaXnNqQ9I
	 LePtWNMs8bXvIwUBt27rPWvSKZuEZ0NVcHu68W//rItZDcXkjQP5mV6L2rwwvVmysiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316776;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=;
	b=dZsa/SU9+rC8OSpDygftoy5WRi/JI1ACXOWBNsAGmmahnMeKMhbz56Y7Aqe96HB2d2qe
	 qL6sxpmW4cI758hZzOp/CKZ3zKrRDlx1H3zN7mqM93RrPD7k1chm+iSiBA+veQsxvP3hI
	 QHNKAEt5sNO6cIUAhG95VsTE8DEx9xqxytZem/9zAAhSdBaiEA14VEyLSzJSTFLfl9d/4
	 /staUXXQVridwTcDshhWL9lhL5bbRyHwJHAtn34x5NfYGrWU5vCCWmGCvq28KSgQ1hk76
	 CN/OijTY58K1EimprSVXvSPwsiiqMXeZgwx2HKJpR2D3k3GEU99j/vv0fwG1qepz+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EnLSCWQS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vXlonQ8g;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705EA606A32F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 16:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EnLSCWQS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vXlonQ8g
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 81954138034D
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 11:52:55 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 11:52:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796316763;
	 x=1796320363; bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=; b=
	EnLSCWQSwZAE+DO6Ws2UrM3FNbv40eFmjGLqf98tmxerfR5+HHQ4OKNHC4ve2uaG
	oTzMBWMOQJunF9lSOIgcGdspOeoCPIR9kEuy5ku7gWiRU6voVACKMJiK0RRoqr4p
	K6CeJgD2FmZYjdkuJ0J5cDZqThhT4CkjifJxRuvE9VajVPBhuIY3cyogoj4VetIP
	hBzaHnKHu89ELnBiXfDJUDaw/FuFik1ahQfYkjB793KPyWDHvCiboq53KNNnsKDO
	z/7JCeonUrgncD9gqsveYwRhyfsiy2FsIqVOsMHgT9wKYRBK5HseqWySY4UHbkai
	8aCrnbXa59T2862XXqA32Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796316763; x=
	1796320363; bh=ts0o5TyrJBijVuX568WeL+buGjmtD1XnMr10IFlJzBA=; b=v
	XlonQ8gSAvVjFw1magjXlhswN4X0gJF6nQi9t0zuoz14XYYTzDYbaWBB2XQTkuFq
	HdDdKN2G2HbXkdJ1cf5LaUR3/J9avUFMRHZUaI+Pe3aljmOhFxwls6LOYyNd9HSW
	CbSchvZDZNHF04xbf/LUwbCwpwZZLzQ2C55d21jsc8jqkiIAzxCpZ9sDiGCY93x4
	uZ84S8DBlOpV3Zw0FCF/vj3eV8vTu1dizDxb5c66Ke32a8lhASWUPv6n3s+FQmmQ
	5/8qZvh0mhllnF7KJ6yW/CMy+tVlIfT981Z6lx3sedRp5kEPq7PuNOPgwWrEVA+7
	TH4p4tIyuS3OvXnHAJXIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796316763; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FgE443cArLzRyjk/em+/WeGeqkIfo9hGwhBZ0a3AeWKktgi
	mdLexnlzyZdXi4gUKeI2/Pl9uGuj/W6JDsAUFsGduS2mQFhnAPsNILeCiiOEPp0B
	gdSpGID9ZYSicPpfhov/CH4WmWP8ZNmpjliOxulSaSfl1SCzQE07QMZVICWtoBDE
	zxlszrBLEFjcoexBl6ei6MvPI9ymVsXcMVOG/yuaN1ivgHBTYus3b7VwjVBQoBbU
	ugBIfVjNT1T6xFnos2XEa+XNyXqFghOkHcta1/cg08gRkSYUeDW6Lnx5pKfhi2NX
	VDQHv32Vo3eh/x6S2E1H3s/SJLee5u6gPpsd2kA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AIMNFGTctraCDECSS/N/FwJgB8JBqEVAcrz+5ZUUUUg=:sBBx2j4w0SbHmBZy0VtPXp6HNcTySQszWqBvYubR6no=;
X-ME-Sender: <xms:U54Razaq2QwYnlRMD5KjkinPcLHW_ZXfuRHpnD85cQGPmZIVlnwcxQ>
    <xme:U54Ra9PQ8KCdKUbMvPmTaLle1gobQGUQIPtlYza3vJbF9TMjdZ2wuCCPb8BwfV3Dw
    mq2x0gsQ9GFZhnMBjTuxvkrZX9zqDa2pTxW7rSvspG0cIiGZuKLIEy5>
X-ME-Proxy-Cause: dmFkZTEH7NCzc8dxVj5aI1tEGlRTxCqv9NdeSr8OJDZABVtxTddkHCZHOMW0ZuZxMtHGFr
    Oy+4Z9DmQLDNAGSq6oS4mG2kdEDvG40YYwtsrLlkfNL7glzZp50JrFKv+zEipwXzzBzwQX
    o6rKqy1HfVfGuBr/xSo0PTi67Bve+uETa0LxoFQyX9A8QqHK5PW3ibRV94a9cd2CwXmAiA
    eIXee+Inrnvrl9bElC7tD4QEeZBssU1mGAxhQa6plZYWIhiaq/9DRW06c12O9RhX+bqb73
    5idn4nlA+CrsJzLm9qnLh2GRMD9nKq0v+lAxtEbDxn2Ur/VpfL/nA5ubZLk+P3FUjkO4TN
    DXGPYJMNpRh+sz+EsqtcoWiXGoE2xTL5UY7CyK95H9dU5s49E3/5pbPG77e6m0tV5+6cCG
    ipcjKzaMRLx1BRp44IIcHk9viO2gum5Rk1UyKZpmS75cTn/l7O/MbhvuPMuIY4quhxGUr8
    p7ep3el3OHI1AZIM1XqO+ZX0/aUUcg9EeyjrR+f7y4FANf0PPKBF1xcXcOFqwFPJhy1WXs
    efbvN0zRniyTbABjgvhmvvDn8B0fr89m/0MYSrdj7AtFnKt7YNHrNwq+l6Bl4+8b2suA7C
    cdC+9nbPaPvxVppZSXdq22izNIK7xCRg6txTW8JXWq3aCiAp/1xuJWFBeRXQ
X-ME-Proxy: <xmx:V54Ra7BlopKpSA9OWqY5ZAauZf5wMzD2FiUr7RMGk4LfiVF0KEDqTw>
    <xmx:V54Rayu_5PEwFeg5Gu6hLjSc2Xuu_ccdIWZBTR-N5KG2x6lz58U7cA>
    <xmx:V54Ra3DxhOxT5yxZc8RSmNfCpxBdS3MBhCn00GhaTNf0l4jBPOxF5w>
    <xmx:V54Ra3LwEFWx2Kn9zo988Y8oz-1m3T6FUsYkjzdFk6Qql_6-kn8iMw>
    <xmx:W54Ra3ribcRfMmDwKBC1RL9cacrNROS9wqKse6ApeNrTNp7BLZbLTfOE>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A5172F8009C; Thu,  3 Dec 2026 11:52:35 -0500 (EST)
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
X-ThreadId: AKN9Nm8pr6Uk
Date: Thu, 03 Dec 2026 17:52:15 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Ulf Hansson" <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Vinod Koul" <vkoul@kernel.org>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 "Cristian Marussi" <cristian.marussi@arm.com>
Message-Id: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <aw_55_fD-XbwhzjA@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
>> > Dependencies and merge strategy:
>> >   - A targets the renesas-clk tree,
>> >   - C depends on B, so both target the pmdomain tree,
>> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to be
>> >     postponed.
>> 
>> Are you happy to take patches 6-13 through the pmdomain tree?
>> Thanks a lot!
>
> Agreed, these patches are good-to-go from my side as well!

FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
more r8a78000_cpg_-prefixes added where it made sense).

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
