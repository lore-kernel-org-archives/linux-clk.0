Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811867;
	b=2515x0ad5nRk1HKTRecHncMFVAb1kHylSGtB6/WM31l2MlZlblExB0p2uyDvR3L30+RW
	 2dLnfFgkqQfE4OQ3H6uzGoer7XdzP8O+Mtz1k0k11OdTS4R4TkBLjCJ0PYa1MuE8RB6QG
	 rIXQ7R336Gl3waZR+6A8vN6hZWE/521tHJyMtOycy0IierGaZr1aNq/Z6g6xm4DlZHqnk
	 ov2TrXp9haTm2tQb+27KYPeYxl8aDL5wDS0uMu3w+tnu6l6XSzb9DifW4tXYZtBxqkkdA
	 Tjkiyl8bv3xM/cC3Iuc7S8V42P4ajOcnuO7PYhPEXoDnkgOGzzgsQJlwTnRFZzEdMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
	b=OjuPI2e+3tfCU/Z3m312DwgjRFrJCPLK93d2+ePxtxD57P461+TrIQcDYUbsPT1OK5N3
	 o9RCsPSYEQ/8pFXJrAwSCPLLl7vo4hMWSUNi2gcwFVbHDSBshWmrd7IiN89eX7RvJRFpB
	 98mSUPAq3ZV+opgRc7gr+UVzVotge2frYcIATdx2HsYysd+fqwlAiV0SipN5dEK0VY194
	 6ddH6zuZS9HVFHZldZoojtkgRitvmgoFr5H6X4U8TTUuVsm+E8eNsXE1umOXR/A7OLPbp
	 0R+ycDKdgTZIFEzmEZws4325Y8wFVqolrXg1FPhsTj6KZruyQeLDCykJBlN4PXTELrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC6A606A697
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 10:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC6A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso827175f8f.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 02:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811865; x=1797416665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nj0Tiew2FpTHwOEBfcbCFaxuQiSFToOLBHSBcrHMBiH8AyHFX6lDk6UILUCJ6uWQ3V
         pEiTqeX6r1CgpcGxWKq6MQtcYBZ4nPNHdhfyP+yM3kb1TMCxUqE2ZB33BIQP63JCJJaE
         fdjIj8sT6wF4ubjSsuVnt9RlzpN6Sbk/QUWRSKEB3HKho2h3Hp5ECvg/hQfSkrio+GtF
         AvRN/I5wB6lqQMu62LJq2SFeGaZh5M/eMmy3QzrzTEiKLmm8J2pAnnsXnPHOWIQy6Ilf
         W1pZZsr9FHkRAI1ONvRxbTOE4POH7a+igbICXU7mAD9y2fIY3OLHKpGosngC1ylbA/2i
         Fy6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811865; x=1797416665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=bpF7o+APyA2sbSIglwCAv1S4Xpq6+qd58c1INhonaqHJH0+wBEPEeztN1viYTCKORj
         yAqtx3JscHVvqzDdmLv05miKdUUUa5rIeQkXs3+qvE6+ZxVOkrihpA7sgRjKOfCEmEQl
         4cLo68+LScnjsgPJUHWXD0Vi0ixsziNrio2znWWs54uT8SQefMTzHK9ztk8ORMFxtsvk
         cO3zQ/pMq8dUarhUFOHQw5l3cWidWXu7BpSo3C21p3f/Bkta+o7YB4QlQYTO3MCZEm37
         znkxkuekQqAa0IrUresY9ro/wPdRbahil8bkvCtHybs1bfyzK7PLZ4412vQcNc9PrkwX
         tm7g==
X-Forwarded-Encrypted: i=1; AL+hErHwrrXTV6JFWpmpF8DTO6dKPzbB/NmHBCusIEuy0J+XdWKh/cG1Gmins8N+P2eAUbm4H5VYHs9raWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTJ3C18XfI5vfWvxgPp0h5KIZmhaXImr2W1FlcjMuvCVhaow7S
	UjTzg/5era43DqJ0mE/BAPGsWJoX60fo/yx9rm8Vpmz1dqDCS3XOWSbz
X-Gm-Gg: AZFdTZenCEFVubBLlIOhI5SvpcwHwrgIVOU7SZpzVMoOD1RPCNpyHUAam+Tw0Ek66R1
	81K/279ru2i6YSPfkGNpAoXADHUgQOkS3219ysmhJ9tVuAeLQhSJ5Z5PpVYEKmj9R0Rmi3pJGy9
	WNfryU/UpOm2d/3hsTZzuYbdwZ4R8GjP0Qdi9uZsa/3bMvfUWB9/yReO/X4/GwN4gV8FnfNYAhs
	++Dwtibaxd8rSe2szIABGO8N498ic2tsSFO6cIOXgDaC3W9esCEq40Tmx0upSYgiQTwe5+CFVXM
	wIQY5Xpq9rGtAaVi5vyGfpD5b1LIxvl8kabY1eWemwDKqs27uN3LohyK+78q6JYXalVCqPPk2GG
	p8FOe2loV3LdRCdi92ZOUxWm9BqHxCAyWTWXB/CxbnM/1LpIm3M/xgy9kBL9k7OuwuJX6hupgIW
	DK/YBvFzZyHB48jYdMAcqzgIdaIrhF9D/YkWmzQWvz9yNWxGsF+Fu7c8fy6kXeHc3NXlx0irDyQ
	3D+ku9IbMnBSca5zbE0xfI7JSqKtSLd0JOnE2QlQIrNDp5qkHZ3kkO+ACHT1gX2PFDE/HFFlGXr
	EDxRgWB46CoTCqo7eBiFCyJSOhMmps2nju0TsFGvEbMYURVnuRX2HfhiZvrEluRB7r1NMEWvFqV
	bhTPRsN71NZ+4Lpbba31Nx2n5G8k/kg==
X-Received: by 2002:adf:ed4a:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4e04940bc45mr3559407f8f.32.1796811864978;
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:18 +0100
Subject: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

OF supplier linking is deliberately disabled on OLPC and Intel CE4100
systems. The add_links operation currently returns zero on these systems,
so callers cannot distinguish unsupported linking from success.

Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
unit tests to skip link assertions on these systems without exposing the
private platform-support predicate.

The driver core ignores the add_links return value and marks the fwnode
as processed regardless, so its link creation and retry behavior remain
unchanged.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 3237361704d6..34609b8339a4 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
 	struct device_node *con_np = to_of_node(fwnode);
 
 	if (!of_is_fwnode_add_links_supported())
-		return 0;
+		return -EOPNOTSUPP;
 
 	if (!con_np)
 		return -EINVAL;

-- 
2.43.0

