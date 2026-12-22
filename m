Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972676;
	b=z5BkhBkCy6Gv5SCRKMUk0U82hnQAXTXdYFd7t3ZQFuYoetEXBliTtIhKXafZtaY883iq
	 dp95qTaW+Y6KQb9b47R1rboN671cfgOuR6gVVLUhGnx+s3b5IlKGmXjP2L8H5BXXrdcx9
	 Vq9IXjSI5Ey/bsExwrbkuTOlICNtfUKF/272uaf+Drqc9O4yFp/S9LCYXXVI0WjtE8vzw
	 2DNA4t1uKrh/THTNoQecxQGW6vWSgGWJJvUk2TWkV7hU+5Nq32ezqLzPuy58tOsm6hmpt
	 Ewy82i/tKFqHgUuTm1eb2nym5V3cDHB+v9YE1FlFZZ/30lnz/mpT1UjK/eOuf3zx6Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972676;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=;
	b=dEnpXudKrVLKSoKplNommvo4b2cklqz+YQo2huCYYmPFbfRY9KMFRT66nRh13ODSl/7E
	 m9yp6GkFOLVZBoNVjlMRWneXxIhKmB0Gw36qEYwjgpGQ8m2jlYgHJbX+XyEwnPofAuQeA
	 5hJK180g86KoWgVWzZbikel3E/rI0Z1P8qDMAoCrjpfk2ch9qwhkNdoJQKXQO0sRrnw7q
	 zsyAzE+xSCVlMaXIiVdb9lU7+sR8PLLv/FXYEWwZUUGgfnf+ej6HB68GSuhVaaCC+By+C
	 jx4LbNfMB3v9xQLwEVH1pMVq7NJVKLYQVgP1nXaqhHuso9fUuUM/2IbVm2mpdUMjAHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUfGvv6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF8060A262F;
	Tue, 22 Dec 2026 20:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUfGvv6P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972676;
	b=ntNg7hV8OEj8L4Bnx20plFp310mE7OxqPiV5fL4dOeXq5kRIuBlMu0i4PuvH+A8IXi9V
	 PqKugRcp6OvorFsZmcPSFXroMyqsn8ZA+Ks92OmezghADlqymTyBdFhr5iIV/ba5OVnHG
	 tsy8hieehl8QCAFXO+ZxkKlTTzP7Dtozrs1rgn22C2Yv2LoTU8qCwni0fov3r8SBGbZ3k
	 GWSNXUNPAH5ShDDE9Rh182KY/LjKqPLj4v1UN4Wr0uwHotpm5VXcWOtcP999TmHeUQJ+l
	 CUCIsyEi9J7P338OY1M1Gcyt57Y05FU44qhWEbGPGSMFGTD5+SYC5UKxM8X3JA/mUwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972676;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=;
	b=J1C5U6CQvu+72J/BhO/ZFB5gOSmdZkxh4IOhraV5QkZvLzZMDhLZlIrzHIFZ33f/Bgsj
	 VUqkdUnRCLf9ccuiuQISZuGIqVlDok9wdsvQLIOduKwdYqDZrrHVh7M2cmlo2LNBkXUHS
	 OCZYIbyXpFDDFzrgBbAwbsZXIdGrsg1++YWVJa8K/jWgQHYjTRQl108IBRIZUSXKJEHZT
	 luZ5Ijkuv8sgbB+lZCKwrH0S3WCMnEiY3KYuFDNiZyK6daHhgCCqW+BgCk4X6zalMq0Ez
	 YC30jF4T0VC+wN2HJ2oN2oTQJqzepA7NbVavvEyvWYo9DbUNaIrcI64K0LQ2SB44dWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DE381F00AF1;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972676;
	bh=XLSlOQp1s2OetRYFjKqenCgl2dluAUq80hI0va9XmKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AUfGvv6Pt68K0qBHURFbzfGiUqNo0Q2QruNEg2TKkraSDMRXxINr2W1Gu7fbj8IRT
	 QD+SYcp+ylaMvfmG8RhcxFwUqYj3oanVR8MW8n+nNE41CO1Mgb2ZI+Ej/F0v4wIruR
	 s9Mqd+gNV9IuyQxPqDyh2tiS3/IWkt1HVl5KlYJpVEITh6312ffm22NN3VtnDqJaUp
	 tJkupNwM6bR1UO/aw8r7h/ilc13yE0o7FNP01F1BvoKVfgx3xMHUIaVgIPtN1AMtxe
	 LE7qqqwIQ3Iv0hRzK+l+UYbZ00pNU2+hRIU4JZOf4GX1pdsHB+9Q7pXSA3maLWAsEt
	 t8Q5mY1g5ibmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29A6156AF7;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:25 +0100
Subject: [PATCH RFT v4 13/13] clk: meson: g12a: allow reparenting of the
 CTS and HDMI TX muxes
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-13-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=j+6m93+UE4Y0+B2JNJlS06Go7/r1JGnbpqKdX7b/iM0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWoz2BM7YVuHsd0Xzu7yw6JS2/u5/xSqn36VnrxN+8f
 3f4j/mUjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAivlMY/pcIZn1Yd74jfY4H
 g6DNy9O2YSe9nrDOsgz+MWGWbkmDxxGG/zkrvnQ8qmFyrQ6+99kw5leLC6+g0ZqNoRMU7j/crX9
 rKT8A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

CLK_SET_RATE_NO_REPARENT prevents the CTS and HDMI TX muxes from
selecting another parent on a rate request, so the display driver
cannot get the divider it needs through clk_set_rate().

Drop the flag to let the clock framework select the parent whose rate
best matches the request.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 4558d1a0b831..de5edd7180cd 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -3839,7 +3839,7 @@ static struct clk_regmap g12a_cts_encp_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = g12a_cts_parents,
 		.num_parents = ARRAY_SIZE(g12a_cts_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -3902,7 +3902,7 @@ static struct clk_regmap g12a_hdmi_tx_sel = {
 		.ops = &clk_regmap_mux_ops,
 		.parent_hws = g12a_hdmi_tx_parents,
 		.num_parents = ARRAY_SIZE(g12a_hdmi_tx_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1


