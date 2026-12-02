Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216842;
	b=4TSY+dq0zsFNIxay+SdzpkiKXyUL941Z+/ucDagfXupdHWQCxa2Q5G6ugwtKcSDbfixV
	 /aV0tjlJxe9Obi6a6qFsEQdbMMGoQJ31UmUQRUe15rub2fjLXY5A6wNZW9S2fgQHPbPbI
	 hextWdijifXt5+8wLZFkJ6U2x8P7agtRYdEaUQVkE3VZG6MZRWCxmGtuGwRlOmpqGGw4s
	 k/X7iW+hDUnOEyCXm6zQSp68Vh/TCfwfkFCgw313mGUxV9nrIEYi5zjmUfYd5UlcCyqRG
	 MZkx6D7bDVoqdmi/g6hUIRBKasP6KHFNRy/n4Po9pmgJUZFjXD5qzGh2SLDWL1O56XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
	b=AbvuoQGf4aoRob4X87qPzzmzj30eN+kuKdiXoFk5KTZLkvqGhJd9QEGZapx/bsyOegWO
	 ih1xKCzVOTj35TOrajGHwTmvjX7yn8FY9CafN/GO0TfAnptGjNHPSxIXAVt4VcHQzWk8B
	 fgxUaREKs/ndATkXYHu2Knn9cFMs8UANX9ik2FvE2L2TbbOdsiLHrPoHuQ3f/GFNVy+fK
	 GSMGjQKnuj/k6bdibB7d/HkcNchV/1RtR88J40rDBFXKiot1SnYsFvIdPaAKhCZvNx45B
	 mf3rPzvvUX7RgjgWJMRcvn+Wtb9KaIVv+HcquGwOJg5ZmPFNqU7KS8N/6nv5kJoxZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB8AETq4;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36B3606A31A
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 13:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E36B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KB8AETq4
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so13380465ad.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 05:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216841; x=1796821641; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=KB8AETq4kpcPU2xr0922Y2MnO/5ZzXRxogY/9O7jHXO3LLH8DxMn0pGh/iHJZDfZnM
         8FHYZF+OOLkNiQ/BZUDJr7UuBYC+6xATdLBj4EUByRVtyYOsYCIyrVKq038Qi/r51bJj
         LmKsJSHCWSnLzTEwVV5vBwiu5lBWH7zwn7DsmM/kqhsJON2fpc1pdpSRZ1HFm0MUTaLX
         iqAgr98ZDvIeLnA8+WAxp9FVOT+5hDuxeKpeARuPY3e6XYJV16d0d3rD5kDIy7hoax2/
         9sTYtGT6x7Bsc+I5DVT+L4PJKizmutk9UksnxyjOMnPLBogvEteMwDiy+UlSw7GU/7m7
         xbuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216841; x=1796821641;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=x2by/N/z4wMc5Myw1RZTRW7AymDI2x2UbLmBu2N26HuRYkgflo0pRmgGniLIykwPWD
         3ueEBd5aJLG/cApdzZrItCOcUhvk2QdYdh8PAK5H92AV3G9xdXinaGzlZ47o/N1hQ67H
         X1YfeCkGXzjZmzC+7juCDBUY52nory62PHfRWEJGWcpyesdmSnfliDpfR1dxz2J6zPPV
         5oEAljRNNGdqAJuaBC0uHwr8NaFeBDz5mJ/PwGBNXVim2QuH9Dxv/hEcSzQaswiPO2GS
         krD8yTEVtb89M6VEijki8RNfulqqkHIh6ms7S6JQC45JqRpyVgmEaxEnULbFxeA3SQGl
         8T0g==
X-Forwarded-Encrypted: i=1; AL+hErEDJGSEUvpHn/pdYAY+yvDtg1zptom5ZIEXikjiuRNQkQgPaeJ0BkHyhXt3nzTz2w4w5h768At3fVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/84OGkdobSpuBYCkSczHrJuSlK22KfPfzQ2zlTsWyGPuSoPZY3
	iQfWs4QQK15DmhNBGjqud46DL7JZs01YCtWWByGOxtEFOJD45Pkv+pCo6ugJXMN8KtjYxGqI
X-Gm-Gg: AZFdTZeggb3duH5JrBorepMiDcqOFoUzZ4qwKEoGI3v8gYdHYw9VdpwPgQ18N7bgKNR
	7nfWkTCll6Jglqt/qKXyQB9lBohFbVNafOzaeQFpN4MLz/gKop3bDciMXqTFtaegjepPtTXdN7s
	FF/MctVbSJs3qBKlwtLN5Vxywx698lTqOHs8XrEHqTA05AbhzLKXBQyc25ARzLNbA1Y9WK+qnOe
	0r65esFqd+yGW3ZLRluwPd+fKYjCtbk2qiX30MldDfEP0cBSQJ5iu1Tr+PoRzr5Rup6fPQ8dxCS
	A+uqSC1Lb+GMRXvV4Jhw2RhujyqAksqHBD6mdM3voUKdbnnYenZdJFdv9fpGfC6Q2rIxpm1hd3I
	mFQ+2NZSfQGGCx0jH42fDJp6TfdY0fbRfhKJGyW1U2vgm4WG7Z6MOV+dcLwr5jiYhTmlEi2L9On
	6KpwAA5q1qW8ANi3lrZxweXcqsm21rdtK82H6umlGTJSJGOmIQHShHc5clUJpv3Zo2/3mSfLtRd
	NqdoO6wnXCnSZjr0G1U0GXlzSA0R01lu3gO13nT6O2F346tt2n4ftWKR6sgGqgpcBpS3YJom1fE
	oO+ydjQ38Njjdizq4Ydyv4qXoGJBEmkhCsrQ
X-Received: by 2002:a17:903:2984:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f03f1ea587mr410109805ad.55.1796216841227;
        Wed, 02 Dec 2026 05:07:21 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm203363875ad.57.2026.12.02.05.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:20 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:16 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Message-ID: <6fff3e7d-fa23-46ca-a537-3c696212a731@gmail.com>
In-Reply-To: <sashiko-outbox-239590@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
 <sashiko-outbox-239590@kernel.org>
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

On Sun, 29 Nov 2026 12:36:55 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but clocks and clock-names are normally listed before
> interrupts and interrupt-names in the properties, required, and examples
> sections to match the canonical property order across DT bindings.

Won't fix: there is no such canonical order. Most in-tree DTS nodes and
bindings list interrupts before clocks, and scripts/dtc/dt-check-style
passes on this binding.

Cody
