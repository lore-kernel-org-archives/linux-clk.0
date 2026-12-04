Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387208;
	b=wyGqg1go2iIg/knizmzNRrd60qgSqXiAB3HdCMpp1/huviswnEsa/P3z9JTwVOnWiM23
	 Odker7oxEDTHVna8q2rA9CgoNuqsxJAooIrKNJMhmMJlMHmIH/aLNhoxL4mHkzTLoHtcd
	 eLeyhQ0WEkZdgNWc+ADun/sO4c71FQlPn00pzEcrPhUyaYbn6vbtu7x2FtrUyHYgdEE7f
	 wuhxkkx6fu1hVP3N9LWEbagX9tmzkFSNMKqQE/w8Md61PsjkvfjdhpOVRmM+v0uQuXN+T
	 Oeu+3BM1d6WaaP5kC6LyMUCKHLulr4x6VLZHmEIRXRJ87icZxuTde32z00WpJhtR00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387208;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rdysbkYJQjy2mqvcQDzk8TkaaM+1pDxh9AH0MJiGdAw=;
	b=uFt6XlkpKiOVb8XwUsVw0MYLaeUH4Cr5e3l7Do5/Fe1STcZyBN+rRdBNbXbyBz4+9aNI
	 EPDzYFT4ri0DEti8pYOy4iveKDuYhKVm4jjYlq97VYAjEUQVIJa2aTT+gjx9v6db/XcSj
	 jEPvAAw9FIIx0E9A9+eO/vdc7wew1F9+uUjcyu0US1zOQL0uNcIZLL/xKIAmPNHwGwx3Q
	 e8MYasfyemHvMz2jzxUM86zLZgHcUw+DLmixwBvmpZYt64kimpuITX0xplvaiEPtwdyLJ
	 TbM8z3SQgeK7vVnoMcQ91y4bI/KN73WEA6vWugJu+9x9NZf3EPOO5kMTLWv/YIQg+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MEpLgFHZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SISAWV13;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CDD606A32D
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 12:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MEpLgFHZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SISAWV13
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CF9717A0043
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 07:26:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 07:26:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796387191;
	 x=1796473591; bh=rdysbkYJQjy2mqvcQDzk8TkaaM+1pDxh9AH0MJiGdAw=; b=
	MEpLgFHZcxojJCzUv8Fvtb7DfcM0GcpB6Y9BojS53xg3KVPRiobiRhmduQ0j9etY
	egFr3FWF9DEOS8Nl0dSHFZapmTfDsoHUSDx3yhPe/sm8uKUJy5LodNvHfH5D/HDL
	6YNxOu5yTcfZL4pnWlE+9yJw2Ll+vNz2xkpdINdjw7sNinCll8wB1biuDvwHTQvP
	TF0fER/kkg5H0yXw39NXqiZ8+oemxhZIEF5lpBKjGDhKjkT9fpn6+96mGjO+G1nc
	/qQ8OxN2Af9cbB0Vmp5U4EcJWIQsFVWXsOEVN6WT987pr/UHO4ewIYAX6JBJvi7i
	vIFcI4Zp/fKQ2spY+hpgBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796387191; x=
	1796473591; bh=rdysbkYJQjy2mqvcQDzk8TkaaM+1pDxh9AH0MJiGdAw=; b=S
	ISAWV13MdKZ5l1y1yPw6UVFZzmdFoTHdavl8VyurYN7dSzGbymxc2CPweZfEZJQh
	yWALAT0GSFqgJWDXyn00xE8k0lLm8PfaOzc1OcZuF6tDIi7KU/mPQejmTx+iI0Hr
	b0CKGdNp9CSyqb4Mg4GDBfXz1xKnmR0JQ5XDpbEpb8/GXqdzcsXMaFepMf/q/SC6
	d/h2n2rjS9I/AwT3Qgqig9wNNHOVC1ZPJMsj019VRRjlbB9vQy++S1V++T0ct1xz
	cYvUdWyzZ7tWP/8stMteiNVAZG/Bol0fWDN2qnBqYInQSBlTdxxy06C4wKARLMTd
	FRs/sFICuKnkM0X5OgDgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796387191; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bb5zP5Txyqt+gmb/RREu3Fogsse1GiuaACMFusEZj5XL+4U
	jINhoK70iQ9PDEhANNxTup2ePWp8B5bI2k1CM7HLjB8IOOqO+Nm3O705uAiubx52
	5mU2sfS8Gh7Izr6yQ4Yw6EXtlXGftiDJ6k4YWyp3FkqO92f2piX+/M9pHcim11us
	NpRGGyQCDJ9McNPH+/c7X8DP2BrguI4tQmJdTOwn8Dwr1wDl21S93uobGPwAtEFd
	MVAfNVRox3f+RgqBnKgwIUYNXNKXH5Rieijx3sFtSx3yt/MP24vGk6qDOcbyggVh
	qByQVXtACiOnN0tCRtGJ7wGsorGeQFZx/gWbqKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5DOzJ06CkLGuXaXqqj34kbpgf9s54hKA6xnTwlUVmR0=:As6LxwuKY3MQp44N9wkEYe57vIbByRKeNR00X7k5Bjw=;
X-ME-Sender: <xms:brESa12cvnzr9t5dZxZOBpYk7RhRdu4pMRT6P4io5ayv9md2JnQ8jw>
    <xme:brESa2717gRJ4hWdY6hWtP-P76iF-DIoRPQX4Y09OJ614U8LdJKoOgLPf_qGv44Fv
    pPiS8o3FQb2Gzi4vR37aEMUZp5CGQTR_CQOWpi2E0FoyyLIffOjGEw>
X-ME-Proxy-Cause: dmFkZTGkv8dvEJg5k224qnQQKjUPcnkKHV6XRrk6nTbBIDCjzRjt94e1wpnr/hH9bsGHwq
    yreIQVv7w3OaY0g+sQykZ59JhGf5WitU+Un+G7fGnVdxul8rmWTz1euQGiMTW0nXY3PKOj
    Q/p3LxgKxC6Yr/Llh8bFtFEh6znk+h2qPy+zfVj7gSrYiPXCES2S32SQ95MJJVxevlaraG
    +LyTsccuNOGpiVUi82dJB4BLe3BmfAFLSmJ9Q9xL/ALBYWlNVyzFDRgV9iaKpsjPj+pGbB
    av8NJdr0plzMBG+Cyx0YLy6WBkG2PFrl9RpOcqyk9ZWKmiIDlCn/Rz3qQGNdgvUzAX7aZ9
    CY+AX0vzwoXIGHiK3lAe1VuRSj66Q+H8F0P0R2MbSTd/yU7mQtIvoxBdwqctfSMqd2X7Qi
    7UQJxr+MNUSD4SSP86Qp90wCEynkjEpa12IgPJHFaqhyt+eCi61vGzObGOEp9ejiT7nuSc
    weN2vM9TFIFczGUeFix5heVF9HpKT+hjn0ElGfywnwcL70jZxmoyKFc5NQ3fD2hcafv0bB
    zJ+9wnHszI7ZVmZyLwLq6QHGe4IsZanAG59aQifYD43qvNdX2OvoEpe5ydJjbxxEZrsOzX
    3/8XupQWLkiFpKoOZGdL7mNhZXEPCV0dQvmVP95hI/Htu3hcmOpQ4eu+JkgQ
X-ME-Proxy: <xmx:crESayBt0a6sL_VUyYGOM626rUKQ7LOdCsvlrbI7OHDZlR3ADVQAMw>
    <xmx:crESazc4SerDpX1uc3k8nr_p6-fV0F1bzt30-UYs0plYY3YabTNYAw>
    <xmx:crESa8AEI5q-nux362jhjuOg9FTm-XrHP_qKQi59Hr-XQ-pFGeti5w>
    <xmx:crESa_SOoDl2JsQ9jeBnLKJwFIf6Ecb70ucdXdWTQCPOGyvCVx0X8A>
    <xmx:d7ESa-DQHNaMjqoMUbowRvyQM47qh3VS20CPF3n4a6rfzDVtAZctZAIf>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DB45632A0099; Fri,  4 Dec 2026 07:26:22 -0500 (EST)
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
Date: Fri, 04 Dec 2026 13:26:02 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Dave Hansen" <dave.hansen@intel.com>,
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
 "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
Message-Id: <60eb2b90-8722-43f9-9b94-a9f6f9cdc54c@app.fastmail.com>
In-Reply-To: <axKojnh5Pm33SbEh@ashevche-desk.local>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
 <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
 <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
 <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>
 <axKoKL6pQkHmxc85@ashevche-desk.local> <axKojnh5Pm33SbEh@ashevche-desk.local>
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 12:48, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 01:46:56PM +0200, Andy Shevchenko wrote:
>> On Fri, Dec 04, 2026 at 11:35:28AM +0100, Arnd Bergmann wrote:
>> 
>> There are few consumer electronic devices were available on the market based on
>> this SoC. I even have a device, but it uses some signed kernel and there is
>> some way to work it around, but I haven't had time to actually do something
>> about it. I have heard that there were platforms with easier way to run custom
>> kernels on it. If somebody finds a device, I would be ready to check what's
>> going on there.

Apparently there was a way to get around the signing on the Google TV
I mentioned, but OTOH the upstream kernel does not seem to have a driver
for the GMA500 variant in it, which in turn limits the usefulness as
a TV appliance.

> Also note, it was not the single x86 with DT. There were OLPC and the most
> recent one (from 2017?) SpreadTrum x86-based SoC.

Neither of those use upstream dts files though: OLPC had actual Open Firmware,
while the SoFIA was never anywhere close to upstreaming: the source code
was old 32-bit arch/arm/ kernel code ported to x86 in a way that would
would prevent using the same kernel across multiple machines, the Android
never saw any updates, and both the Rockchip and Unisoc chips got discontinued
a short time after the release.

    Arnd
