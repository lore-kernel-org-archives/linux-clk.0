Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636743;
	b=ZYaUdspJbvMBJ0YZp8wSrFOqErx7uSoDZ7YhcUKEHWeIT6fYYDg2/PbkZ3hdnuUU37p1
	 NG8gVgKzaZuRAZkKiytvdpfgBRM5i33MkACrTt9CSxO9ASM28vgK13jtW7VjreVuqPald
	 8rqfQa2wLFdlpxWnOXLcrTKRYImNCb9E0jbcSpNKtkHfnuopbggl19V4deDWurNzWEXhf
	 Cm5HZIxPxVZt+WIa5akBLImaSHqMau6GnfmbRPjkKfryfg0xQGVpi4Phs07Xpjv1W542W
	 qCae6htpCgkmTXR9eo25ygJKUYuCRObRL1bZHT4DPxXURfLZlIKcnpB89v1kHHk3kwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636743;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Bct2Km7NayxxkL39rNnnPWdkMeAZ7oVIVb0rsJmJsvc=;
	b=3OWKOTZ9Z4BQ1tVKC+dE+X+MQfbrLYvUP+Am8v+bS27Eh1r8m6B7HD9Gj8DpIIjs2jpG
	 gV1EXo+e3OyVIfJKQy1S2YTL27RvBqU7qQlxBbnn19ySO/v/MFndUy+rm9uPIK/osDXOl
	 DrnuhcsPzFjmSTpIbwStx/saMA8uJ12gAhCjhbPPPuw8clkrVmsJ0L6Ymwa55Qhmm+NTE
	 uBCVNbYFEjYNKaRhIRrD6h9Drd3arS8deWMQgQdwCkQMh5gk7sK3R+YqYtiFcRd81J33d
	 /L9fT91K1W2o9dfAa5kqpWKLBkOp+Q7Yjtpv1CFYCDs/EohnnYbuutNKR0l//0YKg1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=d2me7DlR;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0690606A32E;
	Fri, 18 Dec 2026 23:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0690606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=d2me7DlR
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FEE311183C;
	Sat, 19 Dec 2026 00:32:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797636730;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Bct2Km7NayxxkL39rNnnPWdkMeAZ7oVIVb0rsJmJsvc=;
	b=d2me7DlRAu4PoF+85LysVXiz+S3sj4EfGCigiBB6qQe1gcGr1Zio3XJBbfwlT2o/ng+C8s
	PZL5ynxXc3dbvtM9Lk1pSbxEc2yPs30VlCig53vVJeB8XcYLd61GWn2YbNBPV8HwqEyGcx
	Va6jz1jRShOlixup+y0oEAUF6EVzMfOCegWaoWTzxiDwCO0B4494mOtD18sTy7of9DfVXc
	n+kkzt5ULEJU+5tJKCj84/1bhEouTVo3L5pNtLt5cpkWoe+uw/m9QYG7QmhRWHzTUdPucY
	fW7pQ/p88FiEDHWIsejfch6DATslkuAoiqI4s16rkjd3RDnkPWyWwWfZL2/Wtg==
Message-ID: <8861a176-1d27-47d7-8617-9ca4bb88e3a9@nabladev.com>
Date: Fri, 18 Dec 2026 10:31:15 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock*
 properties
To: Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.li@oss.nxp.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Peng Fan <peng.fan@nxp.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 "open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>,
 "open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..."
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll>
 <apmmRsFTqSIxvfi3@SMW015318>
 <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/18/26 1:19 AM, Fabio Estevam wrote:
> Hi Frank,
> 
> [Resurrecting this old thread, as the dtbs_check warning is still present]
> 
> On Thu, Sep 3, 2026 at 1:54 PM Frank Li <Frank.li@oss.nxp.com> wrote:
> 
>>>> Without explicit declarations this triggers a dtbs_check error:
>>>>    arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks' do not match any of the regexes: '^pinctrl-[0-9]+$'
>>>>
>>>> Assisted-by: Claude:claude-sonnet-4.6
>>>> Signed-off-by: Frank Li <Frank.Li@nxp.com>
>>>
>>> Then the DTS is wrong. If this device does not have a parent clock
>>> input, then assigning clock parents is wrong because it is either
>>> contradictory (you said no parents) or misplaced (clock consumer should
>>> set it).
>>
>> Make sense, CLKO may just use for debug to measure one of internal clock.
>>
>> The boards is too old, not sure if it is really used for some periphal.
> 
> I'm adding Marek, who has access to this board and knows the hardware details.

Right, and the CLKO output is feeding an CPLD, so it has to be 
configured here, since there is no actual consumer in the DT. The CPLD 
is simply attached to this clock output, and this clock must be 
configured and running all the time.
