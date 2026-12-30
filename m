Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659202;
	b=K5yfIVxliOeL28FSnCYIps+1FvtlWEHfXLX6w+XjhpBbFYyefmHXVz5qQeq1cIB15WB6
	 hfQVDwQ1rGeIEFGXthU7VorA1poairiZzJAEH2GgBYB3G/FN8SMMqupi7JfVYDQyMMgDi
	 L2e0mvTnw7MbSGYeGl4c70YV17EDDfhQf8gIuc2S45OFQUv+2vVY6ST/HQfVpByzP6fHu
	 rN47GXnf27MExriOx+DTA+VHA+nR+Xk3QnYtxPIKF8TpLWbPTLGXFDB0RDkf/e58QRLmq
	 80JUSvMDL6d8G4aRdr08vEsucLvQopPdJYO1uFegqYhOLrx+7ZNs2eyQXxmoPoxyQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
	b=BMhJuC8gYzIBRAlltFiOgF2V81ygp5LIaw9dd2P4Mz0J08qitc2Nsa+Mous+prxG45nG
	 /pNo+n03Gj95rU2xaRY4WY0XA/49pejRJIwQfTgd1w11L71wTmrlIQDQ+pCjxam+fx1W2
	 B1FZ06qIeVL3I5cVS5GTGmOdGzTIP4dG1Apru95ac5fq7NazDUxp7rIRq+Zc7yoMBkoy9
	 FUZxewVKKv9aP0jkriGT7YZgcO9xkF3WUt4j1qUX9BM7UInVVbJ4F2WAq7DeyZLxvE3OZ
	 +7BDADBFwsLpZL1W+rdrP3xo4bwU+xMvl77oiXbmCtILMvgJVlVgPxVEB+AMVpFUtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="XUmB1W/k";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2789606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 19:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2789606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XUmB1W/k
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so58796965e9.1
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659200; x=1799264000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=XUmB1W/kEmNeg6oNqK9rnxFCB2Csgzx3Ld9UZ46kKVNe/3X6jphGWPGuXWoK1Kh19Q
         gQMTD/8HJ4n2hWtrfwYqwmxNmTEzPqyjIvXh4Ps1jOIY4CZ7QjYuvKxjgGyZIgXd/PAA
         wKMlk7UYlAorHQ1pKetlboh18uoRHO1Uqbq6VZiGCdVoIKyPNtQWKjGkR9h/UtmO0XTc
         AAoMw7+/0wGSqSNXQGXJSTsCpEXKD3KuU1BfB+hyHIcwNHhJDYmw96CzPaAqVKUEwYu8
         tml6L6AjIy71G2GZ8e2eJu9jBFWiKyha1eZnO34iljrf9L3xKNSso/lq0YMI3v0/f+wS
         nwag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659200; x=1799264000;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=whh/VKP6N1xMHF1nnpO5H4hPeSATJh6tmC+mIjb3iMollMLeITv2IxyCIID1xK39y1
         xOT9ZvVUNY+rCoV2Mh49xByTQNFwvVSJd/n3df4d6hF5R0eUJhaNym0dUpiQB2E5tGj2
         q0DFMrwVRbONK8/Sg+bD9EVtorU2Q+2KK3z90w8KrBs/wrsxlr7DmUBCpRTooTHOCq+T
         OTRaV0xKU/llXzBi/KzM9cibKsTzLDMCVjteb+KyfTZYnTnsBSk/EJj2QyAxt/tBGOZM
         pSG9rEL3nYIxys00VNiUvlBwfcT4wktX9pVmnhoG55qmb2gVSQtU4w4vrJu78TdG0nJW
         J9nQ==
X-Gm-Message-State: AB4q+uHilZ64bHcg6/kq5ZgO4h1LXtpKKMNZ9FpPDqbojuPn8VcVi3Gz
	zFix99ucpMIf+2sHo26wLv4+FGxBR8T7zZuldbosQ9eSmq6ZyZIG8Fxfy3io43yQTPg=
X-Gm-Gg: AZFdTZecaIkF99mmEy+0e6QWccr95UOVlXxES+CCb5EW4DMG/asUMudN3GRgtXZHVOv
	tDm1eqSIa2qq9ZwZxo7DPiatogAWCALBuBUh42s111sXZSZrDcxl75Pm862fxUp3vr/XjZj3K24
	+LbNouo+Csn3FcjLQrWVg1bgSgKWLKxMPj59Jr6HdxX/rCimLhaPZgG9tnEFIthAUpDUXXITKhz
	KLadRTQ2lKXxmLuRt6n5BJU/2Wh4MVce7qy1cr/KIglGIZtxlMv2MHu3tqPgT2MHjZWWC6qj6Cy
	27kYg8He+F8P424DwA4XHhcxwjcgxySr+F0uCeoAgFPi0epPsZ9THhgnzC+MyHQGU0fcYxHH1xV
	nuQ7518zOJeM9U1xybVuY26LlM99czmV8bt/QoKRFbLCso3YsDOYT0cegBfrWzYn44inVV3fJQc
	AV8j9R3/JpdrVo3gbOYPyuIRWOSbwar4hXgjkYWEqz5G9QA02aUnYtEDaQR4oX4wN3+jLy9qDbX
	8LrBEghkd9ZQPQH+UCDVOwTqeu6oW1SQ7SNW7mA8PidQm4y/V1QgkDPxDkkcOXBiTxNMeD4sA89
	xjbLOwrDPTyngpl8ZU8wyxPLZmc1iVQj2ZY8lA3doqewbYvUrl4s32gPzonxGiGZ/2v7rHrJ6mw
	L6ti6RL+Vrj5H/Ek=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr359515465e9.14.1798659200360;
        Wed, 30 Dec 2026 11:33:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm669047495e9.2.2026.12.30.11.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:33:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <sashiko-outbox-278502@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278502@kernel.org>
Date: Wed, 30 Dec 2026 20:33:19 +0100
Message-ID: <1j4ibusgw0.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri 18 Dec 2026 at 19:21, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: clk_reparent() corrupts active
>   hlist_for_each_entry_safe() cursor
> - [Medium] clk: clk_reparent() rollback corrupts clk_change_rate() hlist
>   traversal
> --
>
> commit 485f6fd641bd582c8ddaf434143068aeeb311365
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> clk: use __clk_set_parent() to switch parents in clk_change_rate()
>
> This commit replaces the open-coded parent switch in clk_change_rate() wi=
th
> a call to __clk_set_parent(), extending __clk_set_parent() to call
> set_rate_and_parent() during rate changes so that a refused switch rolls
> back to the old parent.
>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index c8ab47762194a..16ca51eae7507 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>
> [ ... ]
>
>> @@ -2499,20 +2509,10 @@ static void clk_change_rate(struct clk_core *cor=
e)
>>  	}
>>=20=20
>>  	if (core->new_parent && core->new_parent !=3D core->parent) {
>> -		old_parent =3D __clk_set_parent_before(core, core->new_parent);
>> -		trace_clk_set_parent(core, core->new_parent);
>> -
>> -		if (core->ops->set_rate_and_parent) {
>> +		__clk_set_parent(core, core->new_parent, core->new_parent_index,
>> +				 true);
>> +		if (core->ops->set_rate_and_parent)
>>  			skip_set_rate =3D true;
>> -			core->ops->set_rate_and_parent(core->hw, core->new_rate,
>> -					best_parent_rate,
>> -					core->new_parent_index);
>> -		} else if (core->ops->set_parent) {
>> -			core->ops->set_parent(core->hw, core->new_parent_index);
>> -		}
>> -
>> -		trace_clk_set_parent_complete(core, core->new_parent);
>> -		__clk_set_parent_after(core, core->new_parent, old_parent);
>>  	}
>>=20=20
>>  	if (core->flags & CLK_OPS_PARENT_ENABLE)
>
> [Severity: Medium]
> Can the error rollback in __clk_set_parent() corrupt an active ancestor
> clk_change_rate() traversal of old_parent->children?

Yes. I'll fix this is v2 but note that it can still fail if a provider
moves both the current and the next child, by changing the topology or
using the consumer API in .set_rate(). This is wrong and has to be fixed
in those drivers.

>
> clk_change_rate() walks core->children with hlist_for_each_entry_safe(),
> which caches tmp =3D child->child_node.next before recursing into
> clk_change_rate(child).  This only tolerates removing child itself, not
> moving tmp.
>
> Consider a bypass-mux topology where old_parent is an ancestor of
> new_parent and core follows new_parent in old_parent->children.  When
> clk_change_rate(old_parent) visits new_parent, tmp points to
> core->child_node while recursion reaches clk_change_rate(core).
>
> If set_parent() or set_rate_and_parent() fails, __clk_set_parent() now
> rolls back via clk_reparent(core, old_parent) and hlist_add_head(),
> overwriting core->child_node.next with the old head of
> old_parent->children.
>
> When recursion returns to clk_change_rate(old_parent), advancing to tmp
> reloads the next pointer from core->child_node.next, skips core because
> core->new_parent !=3D old_parent, and rewinds the loop to run
> clk_change_rate() a second time on already-visited siblings.
>
> Note that on a successful switch in the same topology, relocating tmp onto
> new_parent->children already causes the loop to jump into
> new_parent->children and skip any remaining siblings after core.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D3
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
