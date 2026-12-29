Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516524;
	b=GgiaX/PIpKyIpGsReQ6koh3CgO162aScpkY5VsrSd7B7JgMFyJXYl2Lc7B9MUaL/C0N3
	 B6w9PfsBv0r75sgL2mhyovqN0mTk2vYIV8xZ/EuIkYtlnD2bjsR30ExAjPx92Stx7hEqL
	 hq8Dqh3NI+6rgxx7v8Q/bkFPh4AiAhE9ueX8mJNKkGZ/yZa9GgxdTbH6VCblmhhIW1/ol
	 5/0VK9TTlEpznKQaDG0IDhYx01iI6eOf9aJwwo+9V3reAMGKyPn3SBdjXIieaQo/OboLf
	 ot57EnXJ+83CHI9ymrrF7wIO3iwQHfjRynieb2SXD7tzn42X+gUUc6JgqoM7iBgcDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
	b=aBp0kyq8P2QPxdwQU1+UingsaIBxA9HCgkRhUu82AnUz/x5N/3x2ccw1lwW185haquds
	 bmxuGjptm7eyfPzj7UXy9rq5BCJKN+anHYNDGHYgCDvlFzhOA7qWGvCbcJkdX+6V+yOf4
	 yEtpcq+InZ9a9hH1gnMIMdUCW/5fAFq3ghxE6kWR+CfPNk/yHxYlTb6GHQWj4VJb/hMTh
	 hz4Q6YHIkhH34N4LnlmdGk1/aHZnjUN0FGOkIfcguZS5HWbQdFoKd8Z28fqgDPM+MWe3I
	 cos/pDnQ682W65EGdoZaL2HjiCR4u84byq1OK49aypPDCHApyXUEV8/o1iwsQcpCBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B167C606A335
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 03:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B167C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3237437a12.2
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 19:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516523; x=1799121323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=bHTaenu2XXm0ZhxLURygM5erAQZQSzPKvWpHG/eO19owcCGblDK/m58b0HnCPn/3E0
         UQlQ+nLH/Dt/PtqTEcVmxkcrZsr3oLuNWl0jGYMJ04eSNbooBNaqEAP6Pbgszd43k967
         cm3WVUScSu0SNWIs6tr7d2ynZ7fDv7yLBlzarsdNNXGBn8GPbL5HJmnBmfWCB2VrS8gP
         GvgodcNRdKB813AA6Rjf7nq+CHVX7N5tBcOG06orOj35xePtq3Ls8OzNBCZ/SzbEJKcD
         an9tEI3TeE63Yv+wUfwd3kwhk6ExDQMUMEF1kw8eEajcXIvSphaAybC87ees2T2nc0Go
         n3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516523; x=1799121323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=OU7FRsKrY6i0a7lxoyDdqGoTYTwUMd5zm61CosI5NzcjB2rqlfnKguOuPcs8XaVTMv
         NBxozWnW8BriBddLo6oV1nyqexfx3/1rsjWq9o+Ua4eIifbYOaeAL99C5X7iHDhCDBLZ
         HSBOglBbV7ollyA/5sL3bi3UB8y9wOiUuAQ+gSIn8SZBD/QXd3KPUa+4/ZcHlt/G+4NK
         bIRlxpAADLB4Jx/2Znw5ycifcol0mfe4YO7S5oW5+cNDsMqipaEp9g3OYDcKwlgKmpX4
         KpowGwvktwpU739L+/klHaDOReIwW5pl43Jynu8tzh6R68BUDhvXoTZXRUxa7ik41zZH
         U0qQ==
X-Forwarded-Encrypted: i=1; AL+hErFL4y8lcFYE7/EfXdt8hfC8chWtB+83wMrgMEUoD8cqIiTpbcOrHvaQFoG0Zm9MvVOlr2YYokqD97o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZo02l3V6dIz67z7zW7Po2rsH5sWXDMQJWkcRXVdCVg0eAxYMt
	L6ohCwUaVH9mIdGAZ1XogSmYkVaCwCePm682bJvvg0lQV/O6Mvgd2KXenfqKJiFAudc=
X-Gm-Gg: AZFdTZfTzYPJk9eqk+zLPCcdsW73mlQ0onw5tmit5bXNycFMN3sScGLIp6O0Ir+V2Jr
	Ajx7NxW3TO8EJ/iDYz0TDa3Tb/GkNeftVFdrPKZSXKf1bGZoQNEHDsHn6BtyRpd+SQSi5oBRaYR
	ydO3MwIZUaKuhBQUAhp+1Fj13SBqcTJCxs/b0vAv66Jo/0Nvbhzz8EtGQ/DBaUka/lorLai+gkv
	z4akh6liwR4umkWor/ilQZDsgpthhWlpUhyx+mAMnBwiqU+w6hkJyaTAXxDV/311VuQTs2yrRCW
	GXjB5sZ6gz22DvaK5YkrPmevpDa3JmXUARv0Apu+qANggf/hpm/293jbsGd/WAuSaV+zWVVJ5/W
	oNklTmgNzCqilE7iz26OZtZMg65L32wIjwi2OSeabXwh1pHYLjBgdOzL2zBnAyTS6S/lzhUwldB
	sljYa4Y02NCIMfGEBLm+JwetqMC3NB4pa9NGxAVBeglEM15FzG/hMsHjnvQccewxgB57iuzAN97
	R7VdH7ydKNv3caxCCIv/NzSZdExdMTZ6CL16AxDUjx8yqoJ0CDK24uDxrVrKZsOiJpLFyxqv4Kb
	odFvUXP4s1JSopkyy8SwNNxmu/SWipI60Mv2R5eJzBUJPrYle5G1uka9FDgpGlumsY2MvTYaNaF
	Kd5Lg3V3zGACfC92Zz2PWQM0aiH6qa3QAaks=
X-Received: by 2002:a05:6a21:8b0a:b0:3e9:27a0:e9bf with SMTP id adf61e73a8af0-430dd0373c7mr20583825637.23.1798516522931;
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm5626792a12.13.2026.12.28.19.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Tue, 29 Dec 2026 03:55:21 +0000
Message-ID: <20261229035521.2429642-1-william@wkennington.com>
In-Reply-To: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com> <20261224-memorable-numbat-of-drama-f90683@quoll>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
> > Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>
> These are not bit numbers but ABI. You need to fix your drivers.

To be clear, because we used the same bits for the DT ABI as we did with
hardware, we now need to do the remapping in the driver because we got
them wrong initially?

Sending this remapping in the clk driver in v2.

This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
the remapped IDs already for these device tree bits.

[1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4

> > +#define ASPEED_RESET_PCIE_DEV_OE	21
>
> And where do you update any users of this? If there are no users, that's
> not even a binding.

I believe all of the users are from non-upstreamed SDK code. I know we
use many of those drivers in our downstream tree which is why it's an
issue for me.

Thanks,
William
