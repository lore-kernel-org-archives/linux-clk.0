Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124816;
	b=H+cKP0VLzsgmO7zzmCkNFhPRAN6gQU7JI9lifWtgRAs++LW81F/4yb4MNtOJ4bIn0+QK
	 xO+eSdt8r/PfdQFiVjARfim92MlGfLgVsSaMIVkZcZ1f4NK4BjyqCVwhSNd3azAFKTT8c
	 9TMARLB+Ft2EJXmn1jq8ohk4BQ/ycN0FpPPyhOJth4ghWztPAg/nLW+njDpaSkqnKco1q
	 XDwPxqlurlF1LMcuqGc8lEfL6kho9TP2k1zGW3rdz9S/1qYW7mum1YAgTkNNoyrgTU52e
	 /aqjQTvI+ZJ6e6/WP7nOczyDKEAnQuMP52EZKwNe9xiEQtRzLV8lfbEDntKjVZd8+RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
	b=nLaBjopZVgPMaBGzXVtVnd8Iag36xqtIzp1+KBE+P8eC1q/uckv7d9Vgi65K09oWiWBG
	 ulUNcNM4zrBeeaix7vgS9MPSI0+lQ+OqXqq1DzUXfyBlaxmnMIIGHFKaezNfUYwr4PQVx
	 Y9tTQm31TTLXK6pKSvW527+xXfJAvY1FqEsffYtZSVKRp5S9Ls/zTHgHmHI6FrTsVMwBR
	 wNFg336VsaFF/Sp1pAgNizp1YI4UWVsxa122tahXC5GMVGkBZ5UB0xYnnIr+sZXF08d40
	 fOFc2IO/4n4KH8bU0a8q7kQ8p4UrTlkBnXU/+WuBjWJEvJjSK7CHkudcTUdMpeJ6yKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E87606A325
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E87606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBklurul
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4089051eec.1
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=XBklurul3oJCPjP0n4O9bovzJf7ieWhQh+Tu8awD8vaSRn18LsnQ/xuHVICkUyHO1Q
         OM7P4ofkYoi4shsEVfkkxMwTBUCkfV/w14r91ojf7TuLQ9uBxGPRFWaFgusg2xmM+C5z
         rX0yf5+uXhKFlgoPQ7GaNNP1m0/kDhJ+ibFNYjnF9PeiFqiD1W07xr/lik8tYzf9PyyP
         bG+2zK96j+qOW2r53u4zJ2IEzxDT4JwOC1Bk4oP4OzJ/n9t/7m5HFuUmrb5T9ei/fsIR
         ryrQ3sgLg+J3oDCd+9IQHb57y8kWKhqBDFsyO6DGCtzmI1DmqnjNymMozA1m5A9z4uoc
         8GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=QJ9EShWTAntMfexqmG2yo5+6+VBmglh3XL4+aLAE7wz+Py4FI95ZFdqMGRIa/r/U2j
         YSJBF1huF2vgTNzMVCsCg6HNL3Hpbp9J80+v4qkQ9KNg9Y00rqR1PGxxD12690JR6EYM
         qJvZR911BedVwmy1MJ1/Go3tfL6aqJjnrbNhKIB68qq5AH+arA78BeKvuVN6zPXvULPI
         OjaRrw7NfsU5KXTUcam7LlC56w8DAZOg8POMrw46u4SklsQDgsjoaUMLCWbHeusGDwP3
         xRVzp66vGQmdxABJJ8J0NRD69cR8dNUjuwWcZm+gpIXinRFxWwHbQD8mIaw7ttLijyEH
         8tKQ==
X-Forwarded-Encrypted: i=1; AL+hErEiOPgf8QWfC1x24f5pQsA1vbtWQydICFvoHIvyTK8Ws95AuZZ1GBmzjQiX2XV5BMdS7Ptt6QmZ6u0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HW0c4emtW4C5J6gaRusjwWzoLpK/rKOHxmkdQhS5BoAJSV9O1
	xFY/v/dL/KWQrS45/756zoyY/G62lY3lP18RhOJcrFhQLUN1vW6bKNYH
X-Gm-Gg: AZFdTZcHfNOTLSQcyhk+ErSsoLXRSstsoBUGH4iIKBSQYOOxhy2bq9AUnJshGOqGVdl
	mjwPe5GE8qbkulPGHFrqWygTMezr0up4wlmMIQYCwsY85N9a41xEyZb59K1Qaob/fCnublhdN8A
	GAXZeheA/ObxcMDXvUORIFzqee+qbSBo6KB1Tcy/F1wN+l6t5hii2i577B3+DFXU7wkAYd7Uplx
	NBIjcSs6IvVALNTyWAylpQPaTUPLHKKfsX0PIgTacy2vTLiyXhCofMUxfacY4gRZaCHxUwT6zKs
	kELfYcL9R7r+qG7vv5rfzc+tRcDRVDDfBZaZmS+z5dsT1TvqJPTtYAXqIJh3BauAx2kqau3evu5
	Y/z2Ra9e2cp68ewUvoS08uhi5sAEeld/xG9A7queyQIvxRvnUB6yiL1L4hzOEwRuuyCNxc8q9ZY
	rP6cjVpCXID1lpq/peHsbSHOTIRfbqmKqEJHDjRIUZEdoKBmenPKcsrz/Xw1OHDH7zFdAd41LzC
	ceLPU2h9bOKNDe/0K5qtWusb1lkAiZYDykMIZxXNc7HLOabfsE2LF6miH98/XOOj/frrEDAeQpK
	pyyV5vIPPUsAcG9P1A31N6RUwfnTaB7g83GOTqYk
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody
