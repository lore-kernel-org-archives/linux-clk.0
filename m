Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107938;
	b=HIwrkc8YIdf3K2l8XsrXxiZzmzkMWVpPfg2etTFbBzxVZJ5dVwyxH2mfGbfekE+iZ83c
	 ImHwpBVfQjXojTQsGMiPa33fvYkXjp0UtWcYiLG84bkne2Sid0FIOfPuqe5SqNOhaauAg
	 izkF7/Cy8e0WFmYd33lgeYgh1S2CPQHxXwQVrCa6gfvdBRfabOuKE/4iM1erW5ISjdJ+m
	 8wMBFJ2zOTXUlgPoSw6SvdySPZY8Oe2oS36/lBJHZ7Lkdm3xizzNjrKHPPPNgL8z3MdVB
	 qSkf/F8TSt3r44K/iegWOvAqTgLx4ByZ4V7gTRV45uQOcSxFvi7CgH7pALraDhIy6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
	b=0PF7EK2/622Kv8MIglCRjo7Yb30KAC6hz97CmgBiXrQBNQnXNSUYHZzM8cvh+BkJf4Y5
	 0hcbT6DFccA50ksA9cPPJcukPp5hFMpuW7PNxAkxjnhnolm+GV7fYnGiA1C0yY2vtoPsd
	 J4UBrvL3rVjTr4oHUzVWukDnL31RXHtCwpUHxEGRrJ2g1kHP5/de1fW7NSF/8BXLRq9DY
	 CDswQMyr51gAiB++64o/Ub4JGzOwXbWr17SHF6nncTsWDRDiXfZcC/xeb9S6L5RNgWYkT
	 UepaP+PJmyNKwR9Cc4YrF6oxnPB9g+y6zqWN/Qmne5oafHExZEMrGCRzUlcQ09JR1ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6295E606A31A
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6295E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=anZ2dFvY
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f72cbf9d45so20163965ad.0
        for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107938; x=1798712738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=anZ2dFvYJoKRLrihG0xiQueidAJMua2920/+AInWMj5m7PGVPedRJB3cx8NKGWUm21
         lvLguZF6RUYBt9s9rOls3966RlmEzhO6ApMBIZG4EYfRdwq/zmfQzjvQOg1Zo7VxDP48
         z9ybuS5WBHTKTjS0Ph4BbyztpbwQUK6FaA79qV6x+NnVfsEA5ApFpo91BXpOtK5O98ek
         NRWsU+TFe6Tvrwbp01C7P+oBRQjuhmwK0YplyjCWCINnT6iiyftXMHcFj6erU+mQS4lM
         F5E3veThwHl09gFfK9tUYuN3L74YzAVCfiZP/P0EVEVnuipiDmIGb4b5jlqCo1Ch84dj
         qKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107938; x=1798712738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Kk+qoJRym1k2VQyhSG3akUHDs4BTZMmcsUDdtVvR+I=;
        b=c0Lvpr6oJSKlecuu1ok15ckWrv73f7t4KY/UVSM8FmHL/4FOYBaW+tWABVpqFYspY5
         RICPsz4UXFeHOpRTc1PHtRSmyD0ElAzFEUd+6zWQItLBuVIDRXyFzYZIYxnr7qsgh1tK
         5loM0LDWimNML6RLtRO9hYHRNRc0kIyzcT2Ca2sSldc5n3E2ds0RshdIuXlU95JY208C
         XEhp9o3JahvfkPZb4jwfk8LPXfomwu5oxzmxQowMI7Y/wxWGpqnwC74lkIvy0APBAHhX
         T+2AA3VHl43uBgJ8NCcyui9gkKdR4StMfyPpwxrc4tuBYAOPurVdZ2t4MafGXy6OCqNb
         tRQA==
X-Forwarded-Encrypted: i=1; AL+hErFzPKwD79Ei+u8FxT92k9fCOvDIgkfeaooHHOm9mHdN7uUddXAuAMYniKc0iGrvw8cQsELubq25Lv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZz1S85fOtr7lLnY4hKX3D1iDf0ZXYOnulMZNLi/sIcDZbk/rd
	pZvWC+BIGO6cogWvouIKZk2sJR/S551jD0V/XHKf1n3mK5kJVJlsu6sB
X-Gm-Gg: AZFdTZcCRv68tk+JLAa2LTkU51V9Bi1mBftm61YCYM/JsyNYedE9ASCG4T5CrlfMvcz
	y2b7RR5qbPeAPBWiiYUCflqyQlyrmVIqaSLIhlFTNh47QKYhQsiGOqyxzNqegb/6xsA5mb47unI
	ocOHiV/rdYqA55sFKxv+WUAr4LnhUMCLhjsRsRijCr4duXj8xLuFYJ99tfV46S38DtTkw19Xbv4
	VEabvRyPBLH2WvMH1r0GMPMSJ/mix59n1e4dkF8VVC7At9EurFXqwxEuQp91ibrtTsL0PE06V5b
	yaRuo9IS4xBte5CNtrKXB5HA/+jL6ZclNcZuMmHZx9WUIJG/k8KJ3JvtzpPQFF6dOemn9e748s/
	gbcAzFgOPOPqwXHu8x6NBA7V8fCqgt7GWD3LDZk9A7cowxBF15mxQkMnE8alOFuBOyrMsL/+5Od
	0hqlbdGohNzlqofovLMRHO8dJ/FkE0yXTUO4HMlHGYiOViB7/gzzpKAVCdCuVmgddnXDzCNmiOY
	JpXFrzWgJlxmsvwIlG5IMX1iO5wqFKJZTNtI6Qp5nz5ji6n/5RLMGa02Gf6FeXCK4s1BMDBL8bO
	Y8Kis1vekE7Eq0SwlMGkq7vV5x2Adcm0QR0mUap0P5oPOnwKKk8Nnqkoa52PFsu8KAlp1zDQljL
	Pkmg=
X-Received: by 2002:a17:903:94b:b0:2f7:6f9a:34ea with SMTP id d9443c01a7336-2f77210e8ecmr64413175ad.14.1798107937280;
        Thu, 24 Dec 2026 02:25:37 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm113540055ad.52.2026.12.24.02.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:25:36 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
Date: Thu, 24 Dec 2026 18:25:30 +0800
Message-ID: <20261224102531.2999727-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224-sloppy-stoat-of-joy-8d669b@quoll>
References: 
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
> > Allow each SG2042 PCIe host controller to specify its local NUMA node.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
> > --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
> > @@ -34,6 +34,10 @@ properties:
> >  
> >    msi-parent: true
> >  
> > +  numa-node-id:
> 
> : true
> 
> You do not need to redefine standard properties.

It seems this was previously described in numa.txt,
but that file appears to be completely gone now.

However, of_numa.c still uses these attributes.

$ rg numa-node-id | grep -v dts
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:    * "numa-node-id" property
drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",

$ rg numa-node-id | grep binding

Nothing

Thanks,
Han

> 
> Best regards,
> Krzysztof
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)
