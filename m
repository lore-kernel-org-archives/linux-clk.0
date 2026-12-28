Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798432721;
	b=YLNLXpJ7x1TMZ5kHxObaxcnpwsaaaQPYfw1fSbCyrk/OQ9Ebk5iYl175ir8oXV9YIReh
	 FKZyOn1MsUYw86zaPnld+sEJTLD9LcaUp3P8YhldEubQ0YWXdJOF+PXpZmjphSfD6ekaZ
	 F9XkWClx0QRuSkjeTw1Jmk3/SPOQ/Z7Y4f4900nZth9J1ge8t793SBjuwtj8YHDFXTSO9
	 Iavweij5dIRvKryl74JHc3Jhtm7tNw39/2CYj4SFPP9TH6YQnRapc4up9q3rAOgVebbZu
	 EGlBJz0DteTAnsIsito+TsDgAsz0ewcOFhjkFWHmCh8Gbi97yBND1gt+ZczUWBS56zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=;
	b=CZxNEHYLpWhXh2hwTuXLWLBkAGPSTOJLCf/lKZnJg08tmxYL6hvGjNYqXAVUkaw/dxKB
	 2rGKMFdpi9y0vmQzsymC3juXFLRsd7SC0iLFpZEvGs1jY3SkSjx9XxAny+Su0FjUsblWH
	 hJX6Ml9e8WqLd0aC4/2XemL93+ENfiz9sdSjMWh8PdYgCmBwwyjjbwAAb0cHlABIcdX/r
	 J3V599DH30MwmhSnXBOQInUQPf03WC2Fu+bGYkbe9O1ZoZXZGIssDjjTNv/DY8jy3dFBq
	 NNy1fmOqPVOoOWrbb5wG5Qe4G3Lpg/EwHamZm/bQ0Atcsqx5n023HLyo4ZjJfLsF2jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZNoGSVd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FDD606A682;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZNoGSVd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432720;
	b=IvxzgxCQNAL0iohvZSBUxetGxmSPsLcltxctEaL79Z3kJxnOuO+3f8RYkQd2E+MMUV/N
	 tGyWPGPQrBgFLcrZSwmjSXwjlckHgTP3Ng0Re3lU624s1YDKsjUf30YnLz1d0oG5qZnmh
	 huWmGbQz04o3ZdK2+jTn72iRTgPk+jvEm4hrQAqChv2XSOuH90rzWua0JaHjKcmSxGGC+
	 sLe9ganogHsMC4m2FrjPCzak5pfZlU1n1aH8BVS+0dKBnitr9iQB9K2Y/WqoBGG9tOA3u
	 6j+gb2O4rQYDQaEPQdvqxoA1GwA1eFl0wC6Xg0zJ7JqKIXWGAMK5cR64gF0U53hberA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=;
	b=vbLRy7wE3n1qldF6GnVp2ixIwE1yyCOnz7am9kt2LNP3383prwykg/l2rwOcZ7YBCs8L
	 Ohb/Cz7ArO6HfYCReXcrZjY65DJMmDqUJoST3pd4hBBA6bwy7zzx62YaZaIN84YrfvKUJ
	 au03asZMPgKlp/aogrBppke4wNq5kBygaFvnwqtKSfjMsFjH6fMiBsz65ZdDIXKMoXLa+
	 HNQAD0ic9y69sEyJGVjlVIRWQkj9fSc33b20Km0EiE4E1rsO0mzEMQbaFeIX4vOAccE0q
	 Udbo/NtMEQOdUdJovysSdqB6Bz5TLO16L48XQNZSyIkZzEm3wGIf2J6JGpcpUoxs8fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17B931F000DA;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432720;
	bh=o6eE3zpay7sna3M9e1XvUnO37Q7YfNyoLy6jHrvP7sE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dZNoGSVds0GEF8TrUlB3dVlpcSmQLUEix1nmPuAQV6ywDR+yHp4xOWmY+T+kLs6Vz
	 RsLY5AeNt8Jz6HNsO0Dz0OSd9ezsyQ/pDWE18b9lvWduLO4cbX8j+EhkzeYkYIxMzT
	 tRWzTPcuU7Ko1wSdbLqwW0X+CDupMs1kP7FzD6YfUXKk7q7SrOYvsqI3wQSGZKkMpB
	 HsV7fhEc6JlKfu9u948NfyKBIGUVf+9A/33zYyxc/nxC0auZAgwaM+tn3s47pz8Nvi
	 9Aoe8kQkNmhIH1MaWNxTqWgPC+NTkH/G6h4lop8WIiI0XQEf8LJqJk7h4j2XOW5fkZ
	 nERu6nqYFMS2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 975C458288;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:39 -0500
Subject: [PATCH 1/6] clk: pxa: add determine_rate to muxes that have
 set_parent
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
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-1-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1180;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=saM9ecqYJiJKaCjdNgWemetQY53prlxLEpvzWqBtX50=;
 b=lHCMNZCqYOdXMAxMXBEc7FdImsaK3nM139m2S3SDozws42SY1B9wGxT2BmzGeRK0hajKeltfI
 ZxsUmSDFlzBBjg3pqA/aW8Bd21PZzxBG4cFx6s5z71WW8OlaZ7DIZL1
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
Reply-To: xingjian.du97@gmail.com
Content-Transfer-Encoding: 7bit

From: Xingjian Du <xingjian.du97@gmail.com>

Clocks declared with MUX_RO_RATE_RO_OPS (such as the PXA27x system_bus,
memory, and lcd_base clocks) set .set_parent = dummy_clk_set_parent
without providing .determine_rate.

In __clk_core_init(), the common clock framework rejects any clock that
implements .set_parent without .determine_rate and returns -EINVAL. As a
result, these core clocks fail to register during boot.

Wire up clk_hw_determine_rate_no_reparent in MUX_RO_RATE_RO_OPS so the
clocks register cleanly while keeping their existing non-reparenting
behavior.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/clk/pxa/clk-pxa.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/pxa/clk-pxa.h b/drivers/clk/pxa/clk-pxa.h
index 7ec2d2821..695d02f22 100644
--- a/drivers/clk/pxa/clk-pxa.h
+++ b/drivers/clk/pxa/clk-pxa.h
@@ -22,6 +22,7 @@
 	static const struct clk_ops name ## _mux_ops = {	\
 		.get_parent = name ## _get_parent,		\
 		.set_parent = dummy_clk_set_parent,		\
+		.determine_rate = clk_hw_determine_rate_no_reparent, \
 	};							\
 	static const struct clk_ops name ## _rate_ops = {	\
 		.recalc_rate = name ## _get_rate,		\

-- 
2.98.0


