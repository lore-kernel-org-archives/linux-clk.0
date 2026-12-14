Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263171;
	b=0wF3pNXwucFgFkp5u7mqkAsDiOltdf/N77ZTTowbZOgQSiWR2s0PYkE2HhSQeWZdK4h2
	 i5/rNR8UoyIC72suCFZmB0R2qVc6L6Si6BqmWJHsM0AERUdPW98BUVp9WYBI008ywhb0B
	 mQ3krklK6IK06SvHq8H6ZQKh3mjL2p+/sVJN5UBbaRuD2KXWjh1+7mw+SjSz5OcnLMIML
	 ge8LLftZ4d/IPkOYgw1ic5k7SWIOX8PtpG0Mx2K8hawcpJk5YXDJ6f8eJO8fEEOWypGjz
	 C5Th/+yiN61l6uj1hCF2QisMNLkuVbA81JLtq6xvYzgiWGnEKhMA6xxTkRuec7OAcaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jtJ9RTM+aI4uNvJvCxUCIQc7d6gqoXXw1DVwsW8RESc=;
	b=N8Ymt6DZSPE+S/rjMMvBQM2F8c1lVBDge817WVi0fOc2b3ltqNNgkRt1w/tF6PcTrDlz
	 bU/7+9v4TxnrIK8pmDuG1XuOKz7hioSs31E3l6MZyEK/U/t3AKhwhPnQxEUHJNNZqiQnW
	 imzG/0llETkx88jAKChzdaQbp+pk0TBC4pPbGbykthMESWMyIEJ8fZjvuu+oB0jqZWi+N
	 TEKL2ZbsiLh4JF197KEI1ck0136LFUgFHdf4DaMbK91RH9BBiNFU0uabcWKe3T3D/tcZ9
	 QOQLuUFFo1OD8pRr6ASDNHn1RU/Zqyv+AJytouOLx4Br7rREA4t3HVQQNin3uJNSv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+zUF9uS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF0C606A31D;
	Mon, 14 Dec 2026 15:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+zUF9uS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AEC41F00936;
	Mon, 14 Dec 2026 15:46:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263170;
	bh=jtJ9RTM+aI4uNvJvCxUCIQc7d6gqoXXw1DVwsW8RESc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+zUF9uSpvu8d3VF3EjaP9w9RUr2uTZ0NSA+a+iMqK6Zb7kfKQUWthRUyU0Fm0sBI
	 rsBZvUacAPAls72an1BSnX/LSJ8D7LY01mUo7IOjGWA2np3kFYkTeuTfigH2ozWejG
	 OJc2abKoYV8PYFMK3l34Ccsv+avE7hxuEccwpe24aA2dQP8zyDM0BebyaySXGwRFBL
	 XwWBrReUOvxVlTDpAi/RukuQM+XvNc52AF9P2ZsuwwfM+bwV0hvN9Ve0uyiYArHjbZ
	 bI6uRNGi1bUK7r620J6Den3RISAy6dUBYd8dNaJ8tQuIt3xpE4X53nDpAT1jGKNwxA
	 rTKgAtLOHgT7g==
Message-ID: <sashiko-outbox-268917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVub8OudCBNb25pbg==?= <benoit.monin@bootlin.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-mt2824-clk-v2-1-ef58d51270ff@bootlin.com>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-mt2824-clk-v2-1-ef58d51270ff@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:46:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: clock: unregistered metanoia vendor prefix in
  mt2824-pll
--

commit cdc166b979c2c7010f875d5822162453395ea1e5
Author: Beno=C3=AEt Monin <benoit.monin@bootlin.com>

dt-bindings: clock: add Metanoia MT2824 PLL

This patch adds the Devicetree binding schema and clock ID header for the
Metanoia MT2824 PLL clock controller.

> diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.=
yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
> new file mode 100644
> index 0000000000000..858eb31d18a01
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: metanoia,mt2824-pll

[Severity: Medium]
Is the "metanoia" vendor prefix registered in
Documentation/devicetree/bindings/vendor-prefixes.yaml?

Without a "^metanoia,.*" entry there, make dt_binding_check fails on this
binding and its example node.  Adding the vendor prefix to
vendor-prefixes.yaml in a prerequisite patch would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-mt2824-clk=
-v2-0-ef58d51270ff@bootlin.com?part=3D1
