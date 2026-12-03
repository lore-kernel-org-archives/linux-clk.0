Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296949;
	b=T1xurfnS/bbVUL6UC6juOlaQ3lssmaejoRwSBSWfu+7yRqjo5YzZm1tJ7h0VffqXvetV
	 mQyChYjmY//+RTSA4ix+7vgniVsBl/gNqtkJ1HfibbGp1H5EtQluPx4ElFGih3X5GTXW0
	 AdFOy98df5ou17d3oWCt37QpR6j5sSWYAlzAf1u4ABRvVI2p7pqiuOBL8wZNlm1LftbqX
	 GXRSlaCAUjOqhjktP0lOF/NArNikFfsEtcdYJ01BukrmXFmgpToxsl9j3EC5Sp+YEHHrV
	 2ddn518klw4jwC6lYT+Gb6l6o3d9Wp92LnwW8tpALF4PJBZ4BQaA+j0ydzmOJmRH5Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=WZqvaoQ8RmgTGDGMN53OxKBt8GJZhs0bRpoBH8YXaJA=;
	b=JPNTRhicWWSCdnOwfIWKVhDrMmncQzVAsb1anvW4f+LPFkO0ZLDmO4by2yvCrBJ48l/G
	 a69j3OveVc7EBvLcXQdahdfPBcAGoDsvsX4LilXmGl6zBOq4jy3vW1vAamyFTVTf+6bbJ
	 RUBoy39473mLf08Qgyw7sdpa9gTyrWLKWKsfrhC0EPdYVVC+WLZgASpgqM+TMrHUVob2U
	 V4i5c8JBxkZ+WLYCJfGwZFz0pW1Px6wbxm2j8wzZupEFIZzQqXz/5WJEsR74W5WsD/gO+
	 lPlz/ZPf/di7awGxTbkG9R3lq36T7fwcu12f07j3Ds59Qm1Y5jcDYZMFvBa3qeH6Yvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfjOMEU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF9B606A322;
	Thu,  3 Dec 2026 11:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfjOMEU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ABE21F000C1;
	Thu,  3 Dec 2026 11:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296949;
	bh=WZqvaoQ8RmgTGDGMN53OxKBt8GJZhs0bRpoBH8YXaJA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=mfjOMEU+NwlG9jVajHRfCf6Xf2PxpQcDsFAYlPWyxEB0bWgzkGYAh5uNBtEtPgagd
	 +bGsTOq/lj5+aJSsl/CYh01lBDXp92AS6yiJQQnQroQAAMmJ1Z4OlZ8077ceIG9SLI
	 03p/S6P91tZYIqaPvoUMbJP/V8DiZ3uSw2MaEU/WrhuN9NhWiafb1CMhPGeGKMZuYQ
	 2ZDufpEeu40njykyUZSDA750JBxbK4ldLGcYURgKqtE3hG+eOK0tkVG4O7lCXwBzgq
	 X14Mlgy3OHUboSWLqz3iLhNphYAap9T88FAL6J6HQatXH5ajtWKFocxMSYS6kCJ9IX
	 yZOUO1sNDbXdw==
From: Thomas Gleixner <tglx@kernel.org>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
 sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
In-Reply-To: <87h5guoey9.ffs@fw13>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
 <20261120053529.371923-3-Jelly.Jia@cixtech.com> <87ecc0q2im.ffs@fw13>
 <axAQ8Yw7TW0U7p9r@ubuntu> <87h5guoey9.ffs@fw13>
Date: Thu, 03 Dec 2026 12:22:25 +0100
Message-ID: <87bj72obgu.ffs@fw13>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 03 2026 at 11:07, Thomas Gleixner wrote:
> On Wed, Dec 02 2026 at 20:37, Jelly Jia wrote:
>>>> +static int sky1_audss_irq_request_resources(struct irq_data *d)
>>>> +{
>>>> +	return try_module_get(THIS_MODULE) ? 0 : -ENODEV;
>>>> +}
>>>> +
>>>> +static void sky1_audss_irq_release_resources(struct irq_data *d)
>>>> +{
>>>> +	module_put(THIS_MODULE);
>>>> +}
>>>
>>> What's the point of this exercise?
>>
>> These callbacks pin the IRQ driver module while a child IRQ is
>> requested, preventing the provider from being unloaded while a DMA
>> consumer still owns an IRQ. Runtime PM references do not pin the module.
>> This follows the same pattern as irq-pruss-intc.c.
>
> Ok. I wonder if this should be made generic as that's a general life
> time problem for all modular interrupt chip drivers. Let me think about
> it.

It's worse. module_get() on interrupt request is not sufficient because
there still might be an interrupt mapped, even if not requested.

But that's not a driver level problem. This needs to be addressed in the
generic infrastructure.

Thanks,

        tglx

   







