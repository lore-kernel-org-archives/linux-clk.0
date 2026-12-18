Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612992;
	b=MPix/yoBB9cT7hpz6MQyKj+Is+yXEtRUNrFIzK1H2aZsXkW/8/KfeJsaQIX6x6n9Km4K
	 sUI0BC+EFHSMWjqCylmJvyHPRx0UB4lQ/wX6DljVGv5w8WIft078u76wEuGMpI3W8isJz
	 UFMII+QrDPk4KXj+Rq2zVJysys9HlyhGbkoGEJKnDq93UKwvxjPH+Amj9JKdGuG1PNIP9
	 H8KpEkg78kolMTBlJUxYn61sJcrfJAThJaP9n/T6DQbu1g86CsqINNRCCqjiGx9xOfrI3
	 qVVyMeibB0CfeGuWWMHVJ4y/IMRtoX064iceMoAO5bjrWK6bYClIslzEP7O3x7VAJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612992;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PBUumEi3RWvlx4GV8bmhR0zG7aCZeYwNDRo6ngrSQsE=;
	b=cJKJpH4tjgnJnVoV3gzZ7jfs5UCQTE/DLAuj5KjU3OC2NHvIl9E25/HoMmrzBiZ5WkS6
	 oGtNnH+l63twBBf+OP1gWonQHhIsWn61YEINewe6b3S3lR7F7c6dHm96ue4ya/5Xuqqon
	 kDlDWQy03QLcMC6McWUSeSWrIdK8aZxzsBY3TAZkEvHvkch0UbdD8YSCJe6QAyQAND3Yj
	 hmotObvSjmqW04rc3obhxMlFLtbX1ZGdz/CyJNu3R2NPl2QHyw08TT2fnEgCaz7f1DWAD
	 St4pQ9gVycPeIpURrtUhCT7Ast4bzAIEfq+/P/6TYnGH2X3HPC02OVJfSTswHGedezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bkr0tqgF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P7DoTMGp;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B69606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 16:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bkr0tqgF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P7DoTMGp
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id E3E58138089F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:56:30 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:56:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797612984;
	 x=1797616584; bh=PBUumEi3RWvlx4GV8bmhR0zG7aCZeYwNDRo6ngrSQsE=; b=
	bkr0tqgFiH4owa1HHOyBzBnbGk4KkjZYz0P6HP7AmiCjnZvBSN5D3LlgKGfOdT6y
	7YOO3N9aDeFq1eycVlzvT09yQUaSRN27CROU6iX/sV+gA/7TSUSGGjBe1l5QOp5b
	JM7kIqG11sj4GL72CVA5y+Z+4SCyS1A00y/efuTlkQP1PugPBn1o+6aAO5EqZLPO
	AipEVpX/W5osWBa+szHNKl26soFCc3nj9vVIyxuXxORHcSpo7Udlh1gg7p6fwMXQ
	9Vj9ZJSY7n76zNgZDWngqH1YLRKfwsOc8sdMJTqcqIRTU2eJEPKgphZb+ETr0LSV
	SyCIYsxhOBNs/AMsZpYQ8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797612984; x=
	1797616584; bh=PBUumEi3RWvlx4GV8bmhR0zG7aCZeYwNDRo6ngrSQsE=; b=P
	7DoTMGpVJ/dq08ra0cJNouAAwqI1ItNCCDBNb3su2bOQwOyPbdmONxoYht9TM0Tm
	DvScW/xY9Y589jDfls5bRMYbYjeKbQITlaN38+Hv8P/hgwo4KvHTF50tBn8t+wes
	dH/3/jlZPPwY0iVPzVppgt/YUBwbhBbWDtztIxcDwFm9rao0AZmRhfOHTnsJTDD2
	vJI4ntJwDtCdTVq1Dfsvl0BRvUAKKe0O6NP1jbo7W/RCphID3byNNJNkxgQp8u0d
	+B6RwCR9GUr7jU79DPkaFZhZwQ43LpAaNfp4yKhOcsggbMzAaGEcTV5FLbAh0Yvk
	Ng3E+F8q7ZzdfUXoWq1jg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797612984; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:HaGeAI1UYPQTJRMDiwHAmhv5kN23nKYZTbcGGNVAZm57+8I
	AC2Ypzt0cmGsq1OnPT6VM9Z39IH4pQQSIQlYfT1Tp1Rr4tZWnHsnY8VS8WFaAERb
	Eh2a8X2WkXTD9lPPLbfQbKzoRHGjK1s6jE2ueHR3DHNPccx3nxBCkD9oKWA9aJlj
	kVpMBThdjObTK/QRzzD/OUheV8biQ2RVkemROvbfN51/GBpfEXoJXMhlT+ODmfCf
	KE1+TpyQXjINpOEcznOsv0IPpVBLlpM+fk+P42KCtN9bRGBt2U9tRJ7eymlScJvm
	C5J+NxSkTqCO8FnnIb2L/RL+kDiZmUakUVUx9SQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eQth+2k4FdbIQ/AqaNvpqpILBCOaYtoF/APTK9I61wA=:6paC21UCuqdkuH2VUe7b7KWo76uiPj9nZBFjJ9m+QNc=;
X-ME-Sender: <xms:tGUla79zqSXzg0fp7av7bYX_-xGz_e3vIT4Ke1Q0ihu5iHCItz7Kaw>
    <xme:tGUlayi2xnigdmFyyL6ow9IyNXYautXzIz_GMrxUgx55YEiv5vzVe4N30aDpznMVb
    0OHE6Or0oF7rjNOdHWGsyAWiNNmtjJb5EIDZ7K6ez-Czhbjkdz3wBU>
X-ME-Proxy-Cause: dmFkZTFVHBD1473kNovwxcCVhPgHt0UbiF1Rgpom1iefEoCaYf5jodrBPhdAs1SA/sniWo
    bS1hIHd7CqK36+Fj7UhTQ9+ZBb2I0l4tLcw8wihJRoE6hDpgjTEkM1nGJXl6u7UdPXCpaG
    CgpU/B2BwwR1zR1IqQGNNevBkRFvEMXDNRvBaEfWCNV1p7HAwEEH3XHwtxPzi7SFO4kBwn
    0kVBjvw1nUJhYodyIKyYS1bhj17ANde5KMv324Wv5uW2mbWRuH0LbeDtc2rLznJ6d86NrE
    41islpyk+8vWy444tb8zaM83fhOvrnqIRPrp/N+oJKk6ijEt4duGB2mFruTPM0BSym7vuD
    9enKXzvznj98MvrADd7KMINid1r1lOdO1NSlAUdIUcGn57WUQYvGGTG2WIyK8LAzTiV5bu
    rBYmlQpOQxtJcCGIcsPCLDZb6FX9qC47BYVcU8xfszPLbO5UHYFpr+WiFnft3elaqkjRP/
    eAlpPBSQ/WnxIb52vd+BnvAgIkz+0PfElKBGPn42ji94bPlUqDiNuD/nXd6kuBgB8kqDZq
    yjwjlC4MggRKpvjPYvLxg/h4/jWH5iOAviPZONHyvjpcbSBT8s3ZlRfRfBaWHsl1b81Haf
    PcsylogvEQwkXodrjLLIDBOl58B/9g+bVBbzSxFIq5szxKPeIplR43XSYTsQ
X-ME-Proxy: <xmx:tmUla5jVdFZdyoT_cKSC8l4w4iND8V_PSd5OinSh9iNV7pJ1ZGXNgQ>
    <xmx:tmUla2wd7hyQdeuqJEP7G36xJL03KtFvpXeVY7JqyBoP8tpomn6Kng>
    <xmx:tmUla3yuAFJVwUyBq0YD_WrYXboeaTVKFnERasO27-A2s1ZsucWCjA>
    <xmx:tmUlawpKeEtFUM6xQ8cn30ZdEVGyBspr2Sl26hSAiejU2YgTai3sXQ>
    <xmx:uGUla39QxHe2id7AHVfhW8z0uz6zsHLsV9cqSG3LurNh0IqS8eqnRIBH>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 0AB01F800A1; Fri, 18 Dec 2026 11:56:20 -0500 (EST)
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
X-ThreadId: ABM46lT-aiXJ
Date: Fri, 18 Dec 2026 17:55:59 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: "Cosmin Tanislav" <cosmin-gabriel.tanislav.xa@renesas.com>,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>, tglx@kernel.org,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>
Message-Id: <1b8366eb-b241-4c53-a72a-a0cf6bbee2f7@app.fastmail.com>
In-Reply-To: <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com>
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ramesh,

On Wed, Dec 16, 2026, at 15:30, Ramesh Shanmugasundaram wrote:
> Add the MTU3a pins and enable the node when PMOD_MTU3 is set. The PMOD
> GPIO8 pin (PK0) is used as the MTU4_IOC_A PWM output, and the PMOD
> GPIO13 (P84) and GPIO10 (P85) pins are used as the MTU_CLK_C and
> MTU_CLK_D counter inputs.
>
> These pins reach the PMOD only when SW_SD2_EN and SW_DPI_EN are 0, and
> PK0 is also used as the CAN0 transceiver standby GPIO when
> SW_GPIO8_CAN0_STB is 1. Stop the build if PMOD_MTU3 is set with any of
> these options.
>
> PMOD_MTU3 is 0 by default, as these pins are general PMOD GPIOs.
>
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

Thanks for your patch!

> --- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
> @@ -23,6 +23,18 @@
>  #define PMOD_GPIO6		0
>  #define PMOD_GPIO7		0
> 
> +/*
> + * To enable MTU3a on the PMOD GPIO pins, set PMOD_MTU3 to 1:
> + *  - GPIO8 (PK0): MTU4_IOC_A, PWM output
> + *  - GPIO13 (P84): MTU_CLK_C, counter external clock input
> + *  - GPIO10 (P85): MTU_CLK_D, counter external clock input
> + */
> +#define PMOD_MTU3		0
> +
> +#if (PMOD_MTU3 && (SW_SD2_EN || SW_DPI_EN || SW_GPIO8_CAN0_STB))
> +#error "PMOD_MTU3 requires SW_SD2_EN=0, SW_DPI_EN=0, and SW_GPIO8_CAN0_STB=0"
> +#endif

GPIO13 routing needs SW_GPIO_PMOD, too.

The rest LGTM.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
