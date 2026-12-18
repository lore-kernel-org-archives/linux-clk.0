Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624496;
	b=dBC7YnFvC+6ejej3v86rB0QNSYDrnwiClc7goXCI9t7Px0DHCT9pOa/P4VdFoTZM9ybi
	 Zks2Ezn3eYqKsXCdPweLt2mpLFCoMRpo1WbHUcx7aeh1Y9we+fU5Oau8k11Wz0syoePFF
	 /97MgPoZwc6tCpYIcjVNuL7wBkiHWfA4LLVTH2mHaPyYgmg4+Zi3OFj52tnzDrL0dJu5b
	 e8aT8WyiRQV3UYGMMCR+xveMxotb8Jj89uedna/L5tRrA5OXSOEo4/lg3Fg0UPlFCTDzp
	 /TugQxG1soSNKIw6WwM8AjEEDIbHUcQZUPZwXNS9L/ktvhPzxkW0QQRRNCCxg4r6X2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
	b=CKlefm+ztB/2gn9L3rOjmuYdZL8TtQkCCKengBu7Tg4R+X1e+pez1fMvsJoJgIC+Wm+z
	 pXWAm1dFz6/VotHdthWqA3JIN0OhlkByEYDJ+e4o9QpdPf0YDC7kjUk1nUXrp0uafSwXs
	 FvqsRgxihzXV30P7DsIVm72THkZgNLb14RpUl8gt6ZRixzRNNw2B/ZdQ1KTTxjc+f7juM
	 3W8dhQb8FtUYi6Y4UQZpz/a7YkXue01FrSbnXRtetNE0cxCtEgX79cSPXmUI3LtIlNLVK
	 /6K1Bg2r643X3nKmDBap6qewMJQsdxd1f7VKyNb1bprywqgYdTUWMNO9vhUA1yRv4sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504BE606A33F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 20:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504BE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoVKPUoU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1276378f8f.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 12:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624495; x=1798229295; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=xoVKPUoU0HvQs253TjOfheNWtCuW/113uqmt1AMfxKlPf86pKYk4oMcmJKr91QtVjv
         HRklstx4HLv7frlV8ETRbR0vp1z2yH9D6xrqN/evBk2akzyRXpBRCBNQ++9gDJUUCO56
         0wMjvvkd/YBSEbS843Mk7iRrTEbQoNPsHo2YJ0SW1lWl0kly3l4/eYJNmItvCIQOqzVM
         Dsc0Q+ujP1NdEE5haCoQgACccwKNZeSGN9nogXR9ZLtccFmnx/TYQs3dzwLq9ZG4Okbz
         Ku05JO1HgQsnjNUjQnNLGsigBs5SkBom9KbOKTa6ezMGrUqgLtdoAomCbR6vqj7yhJj/
         h+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624495; x=1798229295;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY/MbVWpr67Kl1nQoNeucTLI5hjm/jhswe2P9zRe7nI=;
        b=GS72FZ40wlY+w0P4o3aXO9GKT/dCoHc1vdNNYBZx5opcjOFcJiHHK4coX+UP/e/6KW
         dtbjdHLm6N/P49GUfV30NAh1EqXRNV4eW6MgdE6UnJIOV+spK5Lc242EnJMjGjRf8T8T
         BzNaH53cIjOsp0N7brDcbr4QPaL7NzsB36w7Dmsa6Jed2VftdcyQmDqXqLgY7El1ay0F
         Uqbled4rBRAgvzhA/Zts2IYn0o4NntpnIqSh1p4/j7xocTv3L4RA2Q/WFVe7dcTuI733
         b+F/ZYnyGnAH4xvzoycL+yVpF1x4EWSakQsJEtBes6u8uiOv8Wle8oFQAe+Fea2IHUpd
         Eb/Q==
X-Forwarded-Encrypted: i=1; AL+hErGulmhC+ahyBcxeJDP4q1tkqNEx6dWxHEPdtPmpsUbbUIjyMX7Ylx06KpnjB7YqZ4dSXonjtYBM8eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqdWrn5gOBz+RHgvUxFN3BecQMMRknUQ9ox8Ri9CyZtUw14Zi4
	IfGEYg3WtkrMsggMwiju1u/5+deQSHkkBCGxaf1r7UDRuvgu778sG72k
X-Gm-Gg: AZFdTZdR7YUU6wotWAQpdr2xIP8u6H0BwMyn9J06hShZsB9ih9O/f+QWeUwCviVQQy3
	yWt5e8JD/HW/0OGXxObUVmZ37t6Ov8Cn+RLNKo0cuUGoRduzoGGdwO7D3RP81TCe8GjHr3bFHSQ
	l9Plx44mV7z4nupu7uvOTjnYN8zi/DTPyXlgm2hr9UIBIlq+qwuB+zNHQ0Y+r5NBUyAYge1pZf1
	0qq3fwTjT0q09ihXhAh1e8uXYIvBwFcDIBtlmymRzDxst95CLoOlB/ZiCrnm9Wkf6panFY+hAVj
	aBv886U/jpZzz/sbCc7APkPinRG0gRN8usxnj8K/C5SEE4fKO7Q1ZMBHJb8IZim/gbev4Z1Qpqo
	oT/jZBZ7asB/QZIN97cIxrHWLz6q0CJqV+cCJ0sXG/neJcHEUieAP0nshoWYSlAp7rQBekddVJR
	PoMdLLSC8zsgKHSrRIFJA6tR2moyUEbMt9JoEupp652jgzQTtQQmriCc2EJcwI1v/sCRoTvxEnI
	Kb1AemqtlJDP9umLT8PUPw2K8goFPBpNT6rrmFj+aafHJdiPVMqn0/kOoIMZrU8/+WzZ69fKJop
	IAmQan2dr+B7tTaKBzY7TxdokdOaJYL+KSRoxRbZNInLhS7zD1Iw13GRcWzqIpvje++GfVxjzGa
	2vedR3zvoxnI=
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr11332255f8f.52.1797624494660;
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:14 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:11 +0000
Subject: [PATCH v2 2/9] soc: renesas: Introduce ARCH_RZT2H helper config
 symbol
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
Message-Id: <20261218-t2n_bringup-v2-2-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=1679;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FNkrd+/wH+j+/nBJuShfO3KRzdgIaTjU+7GTMFuOax4=;
 b=1ZLNjdX8SKmDu86SHha8xqgj5x8pE4gW3rAz5NDOCa3W+rHgIkG0+RN1Z15K/EMU5xI9y8KYX
 u9VAOP+6evLA7nQstlJ6YYsvoBI0cytRmeCoZLFxSZhqGTpTtSs0RJy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H and RZ/N2H SoCs share a common set of Kconfig dependencies,
but each SoC entry currently selects only RENESAS_RZT2H_ICU. PM and
PM_GENERIC_DOMAINS, which these SoCs also need, were missed and are not
selected.

Introduce a hidden ARCH_RZT2H symbol that collects the options common
to this SoC family (PM, PM_GENERIC_DOMAINS and RENESAS_RZT2H_ICU), and
select it from the SoC entries. This fixes the missing PM selects and
avoids repeating the same list for each SoC, so that other SoCs sharing
this IP (such as RZ/T2N) can reuse it.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- New patch
---
 drivers/soc/renesas/Kconfig | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0a0aae447005..0853fe4919aa 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -64,6 +64,12 @@ config ARCH_RZN1
 	select ARM_AMBA
 	select RZN1_IRQMUX if GPIO_DWAPB
 
+config ARCH_RZT2H
+	bool
+	select PM
+	select PM_GENERIC_DOMAINS
+	select RENESAS_RZT2H_ICU
+
 config ARCH_RZV2H
 	bool
 	select PM
@@ -448,14 +454,14 @@ config ARCH_R9A09G057
 config ARCH_R9A09G077
 	bool "ARM64 Platform support for R9A09G077 (RZ/T2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/T2H SoC variants.
 
 config ARCH_R9A09G087
 	bool "ARM64 Platform support for R9A09G087 (RZ/N2H)"
 	default y if ARCH_RENESAS
-	select RENESAS_RZT2H_ICU
+	select ARCH_RZT2H
 	help
 	  This enables support for the Renesas RZ/N2H SoC variants.
 

-- 
2.43.0

