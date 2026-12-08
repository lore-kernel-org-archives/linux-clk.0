Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754793;
	b=WJPXhAEbVK3vpw/0ZdnlWPvMhHYX4sGatHj7tceUe/E/ZvLUXvlHxlc2Xn1Tnmd7vouM
	 PgEXjXp/FMh3f8M5H6CMSVOAKyrWDQCgPrfozeEzq22i1ab2EOjaYVMbTpKbK6bcAxOYs
	 TOCtiNTDNjFEetTe54YNgaMkOpNUCs3IFfFE3dUQO/mPztkxTwdo6pD1LwDIGTLksZ2L4
	 JwGHq6cSZT/XWR3lNutbsbo2eRvNB5KXe5GbC5Hn9Sz5mp51ELKai2y6bo5H4Z5kG7YOl
	 V+4jtCSC0apohgkBuGNC65tQvSIg29wNFsOz4s0Jd4JOxIymnvLKeHCkHklZJ4wpMqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=;
	b=G9QcPZNPPsX6faLCIZZPVxHgsa+KoMLWGouBsI4e/iv4n2qcYTNSIgCvqE4Xh/YgNqVX
	 JMMh4qA63u2w1XMvzNVhNDcIsw2COWgAxVOPPYbfMoO0YSKmLuDNaVKpCjamJ5JVTlCrS
	 Ul3H7bzCK4YaOi0k/fT3nKuRwkAp4lfO/Id2J45KT7dQRuN5W8LPXx91t1IuFnscWsK9R
	 iRYworKabyWne8UxfctssGuRQZb/IB0AlyFLbKr1CicSkcxpiaFMfRiXOj/KsZfmj68ia
	 zVIX0DVrvpvVmq3doL5wQ+Q0ec7egmehIOnOe2XidmkyT7gRoO8jCfjhUjOE5zTSMMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrLl5HCf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E5C606A689;
	Tue,  8 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrLl5HCf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754793;
	b=hm7ZfkANDTS2ExJ7cloE2/TiPECQrCHhODuatBcdG5zNDUMUqz4+ejVRYmiRkkSQKxNk
	 gjoMAW68i6RUdlGXITGj2JYBn3QF/6aiaglvz/TtNACn1HVJRuohEOGMTWvAg/KQu0qxd
	 1U1gDa3IzD5mcm2+DUZlq9l6V5jDTesP+kUmmcCf+91sPY06pxShxvC2sbgthNDVnupwm
	 e86TsTu3D8q8EGpyWwLZqIRp0CjNMdgO/KeUc1IMAndPTzLkNR9egSNFljFhjgn22ubY3
	 tDzyFZGD6QXkg7lpDeR/xvZ4VUfuPvPSVEzMj0TXAZl7z3VImaaZQblr4K3cefKYHaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=;
	b=sh10zZ1QXDxDdP/GKXmJtwe6iRHezjnv9FKmKShglPRCQauHsujNny8jZLSU7UGp/KaM
	 zTdr1vjyGb+Yp2+uqIyEefa1tuA6RK/ufOdD+8omk+mVc10hUp30WO5VGaQbUybJD+N0N
	 +2a2qgmbnYbGuH3YDnMMNrOm3i121zdlHkBVr9ZR4UkcoNxEllEF4p3cvEzR1VJAt0klL
	 4IYd9BF2jhQHAikUAuo6A9uYniB/neB5htqfOSoM40RcNR+Uv9bgC0fG1hKti41PO/0/P
	 Vmlh6KWn0K8/IXhHOYOQ102kq4JTOo0hdXei1hTkjDgHcbGmQJbVcH1V1Zv9wkWEh1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FD391F00A07;
	Tue,  8 Dec 2026 18:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754793;
	bh=uYu14fCaBGVpbr1ZudM3uDI7xd3QsGLTDfSofG2+JC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VrLl5HCf6IXxFBMDPAsoTePaF6M+CwHcBpEigrgAMRKlPjIOqS1bLW2SOvS8iC17J
	 aVbPBFWICB07ltg2GRzjox+oeBqdqO29GuJw9p+UsnLFX0qRv1NbfW+84e4UVo1rTX
	 aQykCCIA1uhGDLuTCG7Sv2mmfH6KI4ruL3P4gMWeVSqiDaePCDuOjODf5LWD9T6VZP
	 r7OoXREsDCZSfg/6sY3CIECwnLH26ICnI6uBKxZlxaDgH0Rxf0KD8MSXG1rpjxZ/zQ
	 EmDEdAjkdHGEdPq4QgQ9lXue7Uj96rc2l2T9vmg3/me1izO7wbcUfjOGXPsq8f4Bsc
	 RBWY3FrvpRtaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A55035149D;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:14 +0300
Subject: [PATCH v7 6/6] MAINTAINERS: Add CS7542 global control support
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
Message-Id: <20261208-cs7542-syscon-v7-6-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
In-Reply-To: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=1223;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=lBEjTsPm7cMHG2pKz+o9TdTn+RrOjo7xvdhjMHWHTKU=;
 b=bguO7O+RKfSFBWRTuwbPy1RzK/AjIgPAUjeEmciMzMHESaW4KvOeUWxDO77UpaGk6FCccKZLO
 h7vOuVYJa6UDGFgeVruYusUMbUt1ufOoTAP91fpsEGR/erMN120rFJM
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add contacts and paths for the CS7542 clock, reset and pinctrl
drivers and their device tree bindings.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..528cd2932098 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,19 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 GLOBAL CONTROL
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
+F:	Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
+F:	Documentation/devicetree/bindings/soc/cortina/
+F:	drivers/clk/clk-cs7542.c
+F:	drivers/pinctrl/pinctrl-cs7542.c
+F:	drivers/reset/reset-cs7542.c
+F:	include/dt-bindings/clock/cortina,cs7542-clock.h
+F:	include/dt-bindings/reset/cortina,cs7542-reset.h
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0


