Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528738;
	b=n9ZlmFGknwN6AOjv/4UI2PN+Uo+6ynDMNG85HPSa/iBnHdCbViaQJ7VLWEe31wpNUfGN
	 zbJDmv30s6Z4MYIeU6XLB3+cN6MZ34ONVnWEXtsNKZKdB5t7oMrA+f4O+nvfIKx9RsEzB
	 qIwwvgMI2P9n2wEzIWidK1GmO6121Ki80zcH2m15aQsvXEkzSaiAyQNcKchAahT3te3RI
	 8sQwx9aQztQaU8F/jOS89BVai/hvUifZb7hPgUtJdEdU7w1ULwavVNmfluDoNvNjOMMb4
	 qHSEFyljgdi1gBIEj9EzTh56rB7UYtFFoeHiZtERXNF9dPtiNpaAYMyM1psVlJmDPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528738;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=uWqio6STPMSlisho5T+rTLOaniH7xmX8F0OuALa3YQQ=;
	b=clthj6osBjZNOpmOtIDHM4jnpSW8Qglp9s38rj4rvSdQXq9BbidkInYvGeA6NmtdCiK0
	 r9Rrql9lFCwFi3ob4ijEIoeHyxuawAIc6x2AdJa7JnvWpqOYYQYpYuCjHRpHr+Vy9TGWa
	 hwkh06+EsplMSDWVaaXtX/Jgg7dftjFwB84Jn62+Tu6QmQLp9IGWucsANdmBvXm+qINmC
	 wwLrlMDrxDp/q1OhNGRQzXlQ2J+KWrg+R0nSTO/qAv2WogJRpTD+hOjtyUJpfXqumWdjq
	 NWrjObIlxB6UeCVCcYk8joRw1hBz0BBk6lqz07n37NwdsguZUWHOTSpCrHWGKGGvYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZtclzsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D150B606A31F;
	Tue, 29 Dec 2026 07:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZtclzsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99FC21F000DA;
	Tue, 29 Dec 2026 07:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528738;
	bh=uWqio6STPMSlisho5T+rTLOaniH7xmX8F0OuALa3YQQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CZtclzsW8HoUXmAT8SpzAZLINynhe3hRf1wem4i/fbseMr8k2QJh+6dN/fAK/BdYO
	 FGgao/9PPzwb3k67eYedklRomxSRS1zZl3B+ai4XAW18Hbgk4GOtU3xW6lNA3Pu8ok
	 AnsXIKOx39XNAd4KfiGMNjlOXHhVAA6hwCwWeKRtnnvz1N3A0j6CaROpdYlCwxQJGo
	 LIMrlec0uy7QVJJMzAYDH/xBi/hN6JHeh7HwDv6ewkluH3j+PExBbuLLzZayYWChQS
	 8fnTxjRx5foxPb6yjK6On/Ib1u9o5Ut2PETIA4K2nVfBdmkCcMoho75ojAp4tuFgrz
	 sM8yVY8GHRzhQ==
Message-ID: <a3f94f07-63cb-44f7-a760-db73fe269282@kernel.org>
Date: Tue, 29 Dec 2026 08:18:46 +0100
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
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Jacky Chou <jacky_chou@aspeedtech.com>, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261222205600.1-1-william@wkennington.com>
 <20261224-memorable-numbat-of-drama-f90683@quoll>
 <20261229035521.2429642-1-william@wkennington.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261229035521.2429642-1-william@wkennington.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 04:55, William A. Kennington III wrote:
> On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
>>> Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>>
>> These are not bit numbers but ABI. You need to fix your drivers.
> 
> To be clear, because we used the same bits for the DT ABI as we did with
> hardware, we now need to do the remapping in the driver because we got
> them wrong initially?

If these are hardware values, just drop them, because these are not
really bindings. No need for any remapping, just remove.

> 
> Sending this remapping in the clk driver in v2.
> 
> This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
> the remapped IDs already for these device tree bits.
> 
> [1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4
> 
>>> +#define ASPEED_RESET_PCIE_DEV_OE	21
>>
>> And where do you update any users of this? If there are no users, that's
>> not even a binding.
> 
> I believe all of the users are from non-upstreamed SDK code. I know we
> use many of those drivers in our downstream tree which is why it's an
> issue for me.

I was speaking about this as a binding - if there are no users of it,
then again proof this is not a binding.


Best regards,
Krzysztof
