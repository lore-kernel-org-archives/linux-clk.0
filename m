Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795874047;
	b=xiwCLoQfsJom8rnSpTkQcbiT6B3IMBc1bKOfTBlhmRvfQESLMLET7Rhjt4veZjDSfv1L
	 HLroLNuikdBzaXSAhBHXO6ObJDj0tc4K3S+hOL7Wbo/QGo6U09/MRm+xM5PmTcvly5jj0
	 8qPNq54gUpE9ACVeAfiBiikH4e6VsDo9giZGhhOJDjDyNMRMT83iIauhqaTnzsSM+OFTt
	 LvuBlIekODaHcZeiQbzdiE6v09hRV25BjXUSXmARAzzr/Yy/7My46nq7NXi8z0/AUk+W7
	 YyTnRVmbPLrMN+CjmEX2xot50s5N6qCxjfauJivAOr1msnZU1ByPOiBCmdljgRzRquA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795874047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
	b=DJ3Zbh7knTHrrH/yE0jcgxBhnCkilXRUJdmF93wAef/+dyLlXopsT8Tc7etP6jAusZDO
	 Eyb5KwgnvkSFxrIdOG5piJVTrLCKjtKIxuZyYqXIm123J6ykLprxCNoc/q36rEujFmDRv
	 SyahQbAG2bvGTjRmtNhbtmFXQBqb2IOxem2AUFhFdWWqR1uglwpMbd4IPMADyBf24g7lZ
	 DRurYH7zyInd0GsrUPjvDr37dTHht+BFKUAfluOR7D1kYFkDMAPa5r71j2dTO8PVYURem
	 HKF5BoMThxFEhm1at86q/tQhSf0Kt+NRRkrDEU5RCDK9PGzTqFe68N09fIx4OjSIwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi2hXA7x;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F418606A323
	for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F418606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi2hXA7x
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso6106785e87.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 05:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795874045; x=1796478845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
        b=qi2hXA7x7wrRxNS2ksI35vF6o18iVAI3siMasQCM0/EIvffM/SgAi9ZV87TC+rfFl+
         H5C/YM1XB9Qut/evinyE8MGbSoyucEesjeEw1HI7Ta739KwyxudLpTEblh6MIA3s+WR5
         +M7pCyTPFnJvc1NOGc6orBtpamkbWmSz03k4L26GfbeDECZPji8MhwOt8zFRsURVKAls
         5cLsXHTN4w4d3Pp/ShBy/VwZIzTV+kfNVMNj17HuUUMXbgKdKYPb+Gh4sqTWys+zQDN3
         u8+76dz5XMoumQKDrnAt5S1X3nDr0XG9tn5EtHgTikDZ8poG9RP7jcRfkfIablVyqSj7
         1P5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795874045; x=1796478845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mX1XwkpZzZFlEfmqdehYAaIQV9Aq1Y+dGqXT/HOfNg=;
        b=RbQYl+sCjBOHTY4E67E0gP0u7BStJxF3jimQNy/Fswyb6OJoe7M4l1aIXW4iHga1W9
         +CblgA2vgJFZMy6BF+YzvFYeJOcsButuFN1feIK1yLioTIS4eqxiobDuz4Q2ynYiTR++
         jL+B+aPfnB52lZyiyhB/BQpnuJnbAfcT14WhrG7J7u3oat+sLm57jHBgPblv6gZ13A04
         2cj7HSW6Nr2ycvSG7AxbKZo598KB5sqP2r2uPywJh/SYXn2312j7t6VTFU79rpX1BhEH
         X27V2GkqjYKJ8midVeC8RmBa1xff2P6JKAmzU5JIG4aXMH6FW9KYgLA/mTTtW6+rlHNh
         V6Bg==
X-Forwarded-Encrypted: i=1; AL+hErFNM/A9Qmuu2jBBcMWfn2agU/R5F/8dLrguhW0K6JQYEu0I9Wui/ldJsDHeJDtimWriMgQYEuUVZek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wyopv0lh/3bcDtUNMdXamoFW7/FVMNESqRsmVpbzJ5v9cIykZ
	timtKJaMPq5Ly7mStPfrxlS6/6Oa8HL5oL0PvD+ei6p9v2vqTTbHU4zY
X-Gm-Gg: AZFdTZfMRzpD/d+GWrvHkWnCQX7urrORz2w9NvOUCzhuhP+NOkMkVZGiaG+I+0HJeyy
	vNd07wjq6qmRXlYI2JKH7IFPaGk7jUF5/IQTXYIHBK+0k+Jw8KzbaBLjNMF5HelS8s+w6XzXpTQ
	Bk873XEYFrRsgZI3s/bIoEnVgvPPDkzQtQV9becUgYc2V3EO/WkYt0gR+kjbrc+PVT88nWcd6Jt
	DCRIS4IHt0EAxoL1VfGTep3+oW34qsWXP+Ws20mAu3vM8LlQj0vbpIkebLnT8gaB4HkRXxmqEC3
	vsuKsZda0ZBLnJpNLyQSlKhVeJ8gEuhvmKntDAuS14BojRZMntzhNitDwyCpScyd+AppjgYmptz
	BQKyGswgqDVjs7P6hNBChdXVCh0RmLVEHGPy/Vs1eqawHhjw8Qf1cDHX5OUpOCTn+J4ADHC2M95
	g5LF8z6T42gtUUUOF7Zu3IcyuuVwa6Mc4RMshNWTPLxeq5qKz/PMNQyiyafuYO163I3HsdeKjBQ
	QXU4aE+C4py5iOvg2VjWnrV7vmvyAFiGgNXz7KZjrQppRrn8vENrT9Oa8ay3IIS6qpV2P18bptz
	OAwF9gS7LnnOmSvoIx0U/mA8C3cq1Px4p2B6rX19b7bSLNwx7Q==
X-Received: by 2002:a05:6512:239f:b0:5c1:5e33:6994 with SMTP id 2adb3069b0e04-5c1bc7ad610mr8583121e87.12.1795874044617;
        Sat, 28 Nov 2026 05:54:04 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bbdsm6725546e87.28.2026.11.28.05.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:54:04 -0800 (PST)
Date: Sat, 28 Nov 2026 14:54:03 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Mika Westerberg <westeri@kernel.org>, 
	Yehezkel Bernat <YehezkelShB@gmail.com>, Mario Limonciello <mario.limonciello@amd.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	usb4-upstream@oss.qualcomm.com
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4
 router driver
Message-ID: <awn29nfzVzPi-HDM@hekasnap.home.hekalab.eu>
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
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
In-Reply-To: <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>

On Tue, Nov 24, 2026 at 21:01:42 +0100, Konrad Dybcio wrote:
[..]
> +static int qcom_usb4_mux_set(struct typec_mux_dev *mux, struct typec_mux_state *state)
> +{
> +	struct qcom_usb4 *qcusb4 = typec_mux_get_drvdata(mux);
> +	struct qcusb4_link_req req = { .usb4 = true };
> +	struct typec_thunderbolt_data *tbt_data;
> +	struct enter_usb_data *usb4_data;
> +
> +	guard(mutex)(&qcusb4->typec_lock);
> +
> +	if (state->alt && state->alt->svid == USB_TYPEC_TBT_SID) {
> +		req.phy_submode = PHY_SUBMODE_TBT3;
> +
> +		tbt_data = state->data;
> +
> +		req.cable_max_gen = TBT_CABLE_SPEED(tbt_data->cable_mode);
> +
> +		if (FIELD_GET(TBT_CABLE_ACTIVE_PASSIVE, tbt_data->cable_mode)) {
> +			req.active_cable = true;
> +			req.cable_legacy_tbt3 = true;
> +		}
> +	} else if (state->mode == TYPEC_MODE_USB4) {

While testing this series on an ASUS Zenbook A16 (UX3607OA), I ran
into an issue with a USB type-c display using DP Alt Mode.

TYPEC_MODE_USB4 and TYPEC_DP_STATE_C share the same integer value,
causing a DP Alt Mode request to be interpreted as a USB4 request.

Changing the above condition to

	} else if (!state->alt && state->mode == TYPEC_MODE_USB4) {

fixes the issue. The display works again with both USB-C ports.


> +	} else {
> +		/* Do nothing for e.g. DP altmode */
> +		return 0;
> +	}

Regards,
Troels
