Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827993;
	b=tbNJ4+PyVC14od3DVt7HE4ZE8IBM27nTtp2H/34Utk9K4gj9Ircq/lu8Lix/2Qhmu5jT
	 YXNH7+w0i7Ndqm8ch/3ZdI2YxaO9EVCTMoKK3H7ST/ZbG7k/PEs7cLEdRLIFX9YmeJLuS
	 UZoqbMeAgXjOrGSu3+sWbaZKaJCqTnxUj5k87seMtw4CsMzlsDjY5F4ZqRw9QqooQnluu
	 5JTjIcfIsosEN0KYE8D3VV+4sF8wNQgBQHxfTjeaje+QPe6KyGn5r18VQ7LsFIdTC38o7
	 EQDWuueE2C3kANVQD/fitnS8UnV3856Ali71GvMAAfj6UH91rbD4lWSKZAtnwZmfLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
	b=ifvtC3ngu8CcC69g7TMEmlwvoM3mAsQdlZjSu1MeFyEtYFXnhXhtakMuQDBa+nRiPV7t
	 qG3lXFjCE+fzOyLPJ7vVKQJi1CWnh1He/2JwiHuWORkGbJ36UKh0SjD0vU1Cfl/+xk8YV
	 zBUwbirbiFisgv78iNkLzy1gRdi93hWBnmS4S4oAaHiL60mf2E93wMNeQ2Cik5ahhcpwr
	 Z/oni25VYGw1cFYXpKcMiL9dUM5Quec1APKoBXCVZHdUh6R+gHYKRmMFhYqshQxE2CdZo
	 CXaow2esPnXG2iCUkHNY5FhseEKSjzQVMEB4u1u9B2N0rtYUvyVjxUXCRPVACcsFb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WTANc0E9;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BE2606A6A3
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BE2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WTANc0E9
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b090e3c3so596016a34.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 06:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796827991; x=1797432791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=WTANc0E9WuP3lgVJuZS04up3SzZ5B/+JT0pbs7GsixKhdtkueTN3kZ+K5TBoWVKDas
         ZvVVe+uWdEuvNIS5hYOR4+eD1tv8G4ktzdr4ZN7xbkOSYLOiCWfDaIcTLavW7vtd5ICf
         7B7wMzCG/NCHyRPh3UsoCCju2V5+AWKibk9pQp76a14HDMMqevfdLkR88cR5O/EcJkbF
         +qVo5IS/s2Lb4h2ETgAzdMbzx4oMiOA+Vr2+2OeCP94qQ7BcrC5Fyf4aYnoFT66m2P2H
         lmnaqqcM7HRqcr9tKb05Z+4mDbM84y5IR4q6bQV9WyXSiZMibMY54528Gl39OKLUVdLr
         siHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827991; x=1797432791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYgjpSFE3rNpdty2wL5qOryQSVVlepSa8qbgAuxNWmQ=;
        b=gvKHFu9wjhS9XNoXK5zeM4NCalxIrDgjGSfNQj8nbLNhrGf3j93NvB93PZGQCJtDsz
         MOS3N6K1yvJ0E08wDQEoY1u6+N1lgPkjHpDIkvKbUrG8DUkHAV1DGvVhOCu9KMZRKTgm
         QU6h7V6d3ByN9T1lA5zBmbtrbujeKzX5fJmjHYizFilQN7Z1NiJWdLKegEiVzUuED1Hd
         pZJwD9rxBXbOeJt54I28qh3FLK26e4a1X+Jrm4epzXSsgGcTwFriz0E9KHtFiOVWRRFV
         XyFXGtBB6POLezykv+FiZdvS6LXOewj4wVH0aws/gA5T1MVdNpoLtccZFcLO6PS7JB7m
         Dhdg==
X-Gm-Message-State: APuU4Z+VAotaIevQPtwvVi9j1FiR6HDhqHJOCWWoY1JaoL/HY4bjcW35
	NvgiIc3xmnMCSArtUeI6UeLSKDJ6wdLvBCmm53rVazUyiyQsOdVWL/N+i5yYoovMRiA=
X-Gm-Gg: AZFdTZc9MKJlqoDRcHuVSM+xDX++ggX98TdaHN7xYuWcyAOmkjU+tyOF0nZiyDhQLYz
	NItOPqmZswaos1ffsrVHMkaqd4r6rATwhxYwtAHQMeG7n9zgC+4O+QKu9WIMwXV+fqF++hlvGbP
	uUZ/KF9pbHB08N9Gcs+hTOY0U3iYK8g1sMr1zJK15+uGr7nuzqEu8THZKVyz3yRQhAMRYHA5FmJ
	gmfcOvXj+Fm+1+HhZ4a9W7TsGo8FbwKXIZm7ygUe//qQfsHsIADCTVvRRHGTTjr+2oM13RVgJ6M
	QwDKtVjep+ze5AZxIqy/8ZOzjp/Gr6UxNAdyF5ZYT176o6AJpOffQ2PFQOiv7RdQMySGqypCoFQ
	MyaqfIwXUywSPClwTjlxwp+cojnkdtGC4aw8O4ct0X5QYPVZPk1Y/Rb1cncYAuBzrvcy6gXCzwK
	e83pV88EA25pCIdCw1TWPp1hijORV+bR9sLVCaJG7Fr3gV8mPKeFp0mpy6EgVe9vYS2abwaVsOU
	Ygh2SzCm1+4Gr05cn1rv2ygmOASL4hoR3BXlG308euxRLy4D5PjiU+a4+aS2MAxZMODuYohnoDl
	hCN2U2xnQHTh7sLS3UbmOJQ7CfJn1kM=
X-Received: by 2002:a05:6830:268c:b0:863:eee3:be63 with SMTP id 46e09a7af769-8643c4d79famr2176055a34.10.1796827991378;
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2454330a34.22.2026.12.09.06.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:11 -0800 (PST)
Message-ID: <667d5aba-c188-4876-9f7d-95da15358740@riscstar.com>
Date: Wed, 9 Dec 2026 08:53:09 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
 <sashiko-outbox-258919@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-258919@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 8:31 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: tc9564: direct int-to-void* casts break 64-bit
>    CONFIG_WERROR builds

I should not have missed this warning.  It's an easy fix but I
will now wait until (at least) tomorrow to send yet another version
of this series...

> --
> 
> commit 1791ab0097713faa3f93e7199f93dca72890262b
> Author: Alex Elder <elder@kernel.org>
> 
> clk: toshiba: introduce a TC9564 clock driver
> 
> This commit adds a platform clock driver for the Toshiba TC9564 SoC that
> registers its PLL, fixed-rate, and gate clocks and creates an auxiliary
> device for the embedded reset controller.
> 
>> diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
>> new file mode 100644
>> index 0000000000000..b3e5e0f2f1014
>> --- /dev/null
>> +++ b/drivers/clk/clk-tc9564.c
> 
> [ ... ]
> 
>> +static void reset_adev_id_free(void *data)
>> +{
>> +	unsigned int id = (unsigned int)data;
>> +
>> +	ida_free(&reset_ids, id);
>> +}
>> +
>> +/* Create the TC9564 reset auxiliary device; called by probe */
>> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
>> +{
>> +	struct tc9564_aux_data *aux_data;
>> +	struct auxiliary_device *adev;
>> +	int ret;
>> +	int id;
>> +
>> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
>> +	if (!aux_data)
>> +		return -ENOMEM;
>> +	aux_data->regs = regs;
>> +
>> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
>> +	if (id < 0)
>> +		return dev_err_probe(dev, id, "failed to get reset id\n");
>> +
>> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);
> 
> [Severity: Medium]
> Will these direct casts between 32-bit integers and void * break 64-bit
> builds with CONFIG_WERROR enabled?
> 
> On 64-bit targets, casting int id to void * and void *data back to
> unsigned int triggers -Wint-to-pointer-cast and -Wpointer-to-int-cast
> (and the Clang equivalents), failing the build under CONFIG_WERROR=y.
> Casting through uintptr_t or unsigned long avoids these warnings.

I can't really believe it, but yes, this did warn in my build and
I managed to miss it.  I will wait for a day before fix this.

The fix will be:

Assigning the ID from data in reset_adev_id_free():
         unsigned int id = (unsigned int)(uintptr_t)data;

Passing the ID to the cleanup function in tc9564_reset_auxdev_create():
	void *data;

         data = (void *)(uintptr_t)id;
         ret = devm_add_action_or_reset(dev, reset_adev_id_free, data);

					-Alex
