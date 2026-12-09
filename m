Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843452;
	b=ZYRB0I6q0JD1ToM4r7BBYB3qSWSNhQ+iFH5NEU2hiDEZgsWU/w2qhpyMwTSjNI7sBkY1
	 yZyiSVDWBMRZIB0Nub4I2WpTBJkr2jOYWipfjGqoCXyZ8kLMliICTq8Wo6I/F9GOPDjPn
	 Q0zSmiDg60x7J+YDk4/20UEpi2GntLQRvYH427WpdnPO9L4wnMI/uvbbrMD/pUHp1qG3w
	 A5/wNqJwKwpEbtJg9QNOyCPE/+R+icHI4bpz3XEdCJ86w+Rgd7wBUI+KD18VKfMVko3rX
	 FBogGbd8sN2LF/h2jAITnhe4+Kh7C/9SWx7ZfpBG46FjpIiTSO0n2nl6ENgNep+0QbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843452;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6fipit0Q3hr2poJdPYWG2pK0zDWSkIB56Mq0Jk0g8W8=;
	b=4PjZe0HiZD6Hff/LeZFk3xSjrPX3m9VAObylq9+/MWGqQWckPggMMVEQgMiIyg+cGc8F
	 /71QL7u+Qp4cF5hMzyeOIep55ERkiRjAII1SuoAw61SdaJxtCv2puwDcaD3UkpL7cWb/w
	 K3q7nTIa8Q/im2PAnNJuqfyrWm8T5COOFePGcqByx114vbZJc8P/a0Zef8WDdHLu3X5c/
	 i0nTTkv/uBiP1MnSpvyGiXyUdpd699H2tLDIPDgq0drPOGrXIv9XIe6JISqyyIDlMUlHc
	 p2eOLj0IasSCeRjyzxaxYDndd39RIHRVUWqp1nzVw+dYNv/CuZW6wNi+HcqHUByG2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVgfYmvN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD50606A31D;
	Wed,  9 Dec 2026 19:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVgfYmvN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64621F0092B;
	Wed,  9 Dec 2026 19:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843452;
	bh=6fipit0Q3hr2poJdPYWG2pK0zDWSkIB56Mq0Jk0g8W8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kVgfYmvN/wPHdG0VlGTRcioUGTkhniOhtjrYkciM14d61mGtvDjjkTFaoLIexTe7h
	 TQpROYnzHcVTNJbqrH1rLAmVVi4pL6ATALlcWhxfBy6BWm/Br82JXSWqAjtF9adGyx
	 j02JAkO4bk9VgW7g9A+F4EQVO9pMkLiL16yWL4Q3oDenqUE760wihd6gEUMir9EO75
	 Pvy5NA0Y+to8irF7gOuBZ0cryFRZhMqLonNSXPFXViLhsKKWT50IP+yRpjUpO0o8rw
	 l+bx4mMWPmwdPgRc0C7Dlmgrlga6J6VbRYgMskEGAETBRLHt8CLhiuCPQQzCB/qLiL
	 n1fwC4HAnDwrQ==
Date: Wed, 9 Dec 2026 13:10:47 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de, 
	konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
Message-ID: <axmnPHSb35fUwQDH@zenbook>
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>

On Wed, Dec 09, 2026 at 08:18:36AM -0600, Alex Elder wrote:
[..]
> +static void reset_adev_id_free(void *data)
> +{
> +	unsigned int id = (unsigned int)data;

drivers/clk/clk-tc9564.c:233:27: error: cast from pointer to integer of different size [-Werror=pointer-to-int-cast]

> +
> +	ida_free(&reset_ids, id);
> +}
> +
> +/* Create the TC9564 reset auxiliary device; called by probe */
> +static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
> +{
> +	struct tc9564_aux_data *aux_data;
> +	struct auxiliary_device *adev;
> +	int ret;
> +	int id;
> +
> +	aux_data = devm_kzalloc_obj(dev, *aux_data);
> +	if (!aux_data)
> +		return -ENOMEM;
> +	aux_data->regs = regs;
> +
> +	id = ida_alloc(&reset_ids, GFP_KERNEL);
> +	if (id < 0)
> +		return dev_err_probe(dev, id, "failed to get reset id\n");
> +
> +	ret = devm_add_action_or_reset(dev, reset_adev_id_free, (void *)id);

drivers/clk/clk-tc9564.c:255:65: error: cast to pointer from integer of different size [-Werror=int-to-pointer-cast]

You're looking for "unsigned long" in both cases.

Regards,
Bjorn
