Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156925;
	b=qDIhT7adc/+U/cTbjHqj4Xd9EM+cVzJ5oVaUtI87notkR41ZBP1O2RVlYADEkEDoaj5Y
	 f/8VkfbpqLHgxInSfmh79XIAaOXv9rI7nvr6pvG3Gkgs2hS219e12vEQalmjdpOUloFA3
	 JOOLsKyi2HuaZUnMcoDr1mAr/y36e1Fb+eEAJR3GSnGJUjXO4A9l748HB3c79IVJEOktw
	 kt3JL+u35+sdC08pCtMACtOxzCEVtvUb3IFLWMMM+TtNi6ajQU20inQKmqwzGe5R7Ci/+
	 xU71Qt8eDvyVBcJWDJD1SZoABrTWuQHe6x/MCkHPMQJAUk+IKBNUg1xdcz+82oe/jkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8foO2RX54TDb6fE4I0V4BrRbx/uIEQ0fP/Icql0jS/U=;
	b=qWnTzygk8+sYvGRhfCMwyDvRkGaulpK5eVHEfYwdXMfTxXspeR/Z88uZZM4PZo9J2/m8
	 olR5AhecvDeCNwiTNvQHQm+KplmLVBKetu3MYN2s+rv5NwBi/+PFDupj+ra8E19KKfX8L
	 vDjG/d1cy7XvBQ2L45syLJZdlRDPUevfvP+gk3Imqn0plTLYbXf6jmcbls9dHO+NH1oa9
	 2/4jwNLcXWLH6zbQTd0NWJwxXWnt88sicR2MjYLjQwERuI6cFag/HOE2ExNCTo/5iNbej
	 xgcx+tedhr2ZhIDWAUIdDZEz2RJazvMtyW5L8/J9EkVH7OH2/26WhU2Ugvdi2LxxbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW9dSkzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D1606A33B;
	Sun, 13 Dec 2026 10:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW9dSkzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18531F00936;
	Sun, 13 Dec 2026 10:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156925;
	bh=8foO2RX54TDb6fE4I0V4BrRbx/uIEQ0fP/Icql0jS/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YW9dSkzAKM2iXJqYWzJtH3SO6Z96s8tuDd4xUTLAuN19WLP6okZpia2vCef9yg0+w
	 U4/26EDlzc9yMnBFwKxCKunrm16EJq2AOVEEJALob+ucQpW1xo+cZzE4/FYyeFFPsk
	 oXEQuwGRQoEJu4O3Gz/JfPdBoIbBD3+o9wsHRdzlp/1L7lTxTQ6q6SBniSlOyt5cpG
	 qJrf7xcJEqifGSkCHj3er3ZQkeWCD5FrI3FOIO6rPkARyqEnWAMgR9rzUiS7pblUci
	 ymMu0c/0zeJgiM1k/PHI6mak3MO7rHmwAucQetc9wM49IpHowFj9LDbY9rIcQc5dYN
	 bteEjpx9XfzEA==
Message-ID: <sashiko-outbox-266618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-6-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-6-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:15:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: amlogic,t7-hdmi-tx-phy omits resets for
  RESET_HDMITXPHY
--

commit 161ccf6905fc1cfa07f3e0f93089d16c0867c8e2
Author: Lucas Tanure <tanure@linux.com>

dt-bindings: phy: add the Amlogic T7 HDMI TX PHY

This commit adds a Device Tree binding schema for the Amlogic T7 HDMI TX
PHY as a standalone device node.

> diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy=
.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
> new file mode 100644
> index 0000000000000..8fe27b1b31d9c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
> @@ -0,0 +1,39 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: amlogic,t7-hdmi-tx-phy
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#phy-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#phy-cells"
> +
> +additionalProperties: false

[Severity: Medium]
Should this binding include a resets property for RESET_HDMITXPHY?

arch/arm64/boot/dts/amlogic/amlogic-t7-reset.h defines RESET_HDMITXPHY
alongside RESET_HDMITX_CAPB3 and RESET_HDMITX, and on earlier Amlogic SoCs
meson_dw_hdmi_init() pulses the hdmitx_phy reset line in addition to the
internal PHY soft reset bit.

Because additionalProperties is false, T7 devicetrees cannot supply
RESET_HDMITXPHY to this node without failing dt_binding_check.  Once the
binding is merged, requiring the reset later for cold boot or
suspend/resume recovery would break compatibility with existing DTBs.

If RESET_HDMITXPHY belongs on this PHY rather than the T7 HDMI TX
controller node, it should be described here before locking down the DT
ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D5
