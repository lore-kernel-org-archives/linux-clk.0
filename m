Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108368;
	b=hDaeGmjSimZsvBl6T4GItUe1VM6LTCjzPYTLAM94upVWxYlawW32tGVSvHaN6xRyHb4H
	 rV4disOPosie5tgkIEuntVxztbWKackxHFxpaydOjlWzWtExcvGEg/2vJCEFzG1N+qizr
	 S7kDS2GiAuU6jy4c3omomd13/5FF8k/jTBs5a/3umD0rAV2TB0rZQnceHZsjtySLLX1JT
	 jjPzonl+HHRwqkdCz/4MK0+9I1nCujTFYpblpakh29r+iWw0vu5zjpXrM/fbT6sC126QC
	 m2hqM4NpvmuAHlS1o6kwJMax1CzAG5kCu39WCIg38vGPdokIXLYIZrY20LtpGS3N38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108368;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4YcBYeYpNBLYvm+R/IIeyTItyJswWQLWPTvuBucd1Zw=;
	b=bPNcGhXCrfPXLQPMWNAKhH0Ns22lrwK3Ta852FC3YGXO1vyIf26rLyiByoLl5CDodvVe
	 WHeiFH/YuWnyN3yHUTofEU4XWfZszftbK41jON0i6OSsEBbQU54HwTIMCrAzGNbc0vd5U
	 xtYEOavdEBKezWVSef508sqY+uDfVKDYdjuEg8ZNM4vcvo8DLTihbRGe+G4NVTIVEyZ6Q
	 JZfHeJqtoVNPjODZZRzxx4/5EUEGpv7yLJ/LMBxC0R8JOZP0VGAEJ67gjq4jCkIJR6W94
	 2t08BjIEjqOX8LOzq3RMUZzh7P06N+4Iv550AbC/OZLS2b0B+rFWnESl8eIMCiA3aSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0nMQM86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C81606A31A;
	Thu, 24 Dec 2026 10:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0nMQM86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23701F000D9;
	Thu, 24 Dec 2026 10:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108368;
	bh=4YcBYeYpNBLYvm+R/IIeyTItyJswWQLWPTvuBucd1Zw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H0nMQM86lzN0blopMR/yt5j/tdx3rVU8a6V3xxFew5bJY/o9MF3xDbdBKxVCqt8DV
	 t+tglA6rwP5wcZ4q3WtbMiu5o3c16ziC/Or1xHzgBDLuU6TgFGdh+Aqe7ikFt5zuwj
	 L0NZLXbqW5V1TjHvqCmJMA94uKG9BNLRy0s+Nek/CP0J30DioCnhiWW1wd00DyPpAF
	 5j5/o+rWZsrgZhPF7RZiHYS1YJ9LouvcGSpkmw2GNZMp5sTJKMchJjBFx353hymv2C
	 QzRL3/eKp7u9Jha/c6wYW+m43SXYQuYWvc0TEG12RoF7UQFhIFy6CGdv37+PM3Tlvf
	 7hGISLD2rSHmw==
Message-ID: <df422695-5432-4b66-831a-daa02077beac@kernel.org>
Date: Thu, 24 Dec 2026 11:32:37 +0100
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
Subject: Re: [PATCH 09/12] dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
To: Han Gao <rabenda.cn@gmail.com>
Cc: Han Gao <gaohan@iscas.ac.cn>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 netdev@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-clk@vger.kernel.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>,
 Chen Wang <unicorn_wang@outlook.com>, Yao Zi <me@ziyao.cc>,
 Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Richard Cochran <richardcochran@gmail.com>, sophgo@lists.linux.dev,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Brian Masney <bmasney+clk@redhat.com>,
 Paul Walmsley <pjw@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>,
 linux-kernel@vger.kernel.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Chen Wang <chen.wang@linux.dev>, Krzysztof Kozlowski <krzk+dt@kernel.org>
References: <20261224102531.2999727-1-rabenda.cn@gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261224102531.2999727-1-rabenda.cn@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/12/2026 11:25, Han Gao wrote:
> Hi,
> 
> On Thu, 24 Dec 2026 11:10:33 +0100 Krzysztof Kozlowski <krzk@kernel.org> wrote:
> 
>> On Wed, Dec 16, 2026 at 08:45:42PM +0800, Han Gao wrote:
>>> Allow each SG2042 PCIe host controller to specify its local NUMA node.
>>>
>>> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
>>> ---
>>>  Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml | 4 ++++
>>>  1 file changed, 4 insertions(+)
>>>
>>> diff --git a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
>>> index ab482488b0475368cd85b86698d6f82d94eea8c0..8259d46e836ebb30227ed02e98b38d08200c9655 100644
>>> --- a/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
>>> +++ b/Documentation/devicetree/bindings/pci/sophgo,sg2042-pcie-host.yaml
>>> @@ -34,6 +34,10 @@ properties:
>>>  
>>>    msi-parent: true
>>>  
>>> +  numa-node-id:
>>
>> : true
>>
>> You do not need to redefine standard properties.
> 
> It seems this was previously described in numa.txt,
> but that file appears to be completely gone now.
> 
> However, of_numa.c still uses these attributes.
> 
> $ rg numa-node-id | grep -v dts
> drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
> drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
> drivers/of/of_numa.c:    * "numa-node-id" property
> drivers/of/of_numa.c:  r = of_property_read_u32(np, "numa-node-id", &nid);
> drivers/of/of_numa.c:   *  "numa-node-id".  Any other type of error indicates
> drivers/of/of_numa.c:  pr_warn("Invalid \"numa-node-id\" property in node %pOFn\n",
> 
> $ rg numa-node-id | grep binding


Standard properties are in dtschema.

Best regards,
Krzysztof
