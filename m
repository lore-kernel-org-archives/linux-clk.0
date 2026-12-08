Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772745;
	b=aYIYgYseDxXSLm5IqieOZCU2CsmREcpOy+bVHRpbCQwmOjuzsMl6bpM1CgDDSLy+tsgc
	 +MGiV9fCepIxqX0gKIUDAusq7AUyRUOabaoJVmFRqrcSYwuXTG9sLo8kD533o5hyHxAgz
	 42BElqdD8vS12QHQxEocfGRhO7GL+BAM7mI83x8RUGxKS+dIcB2ZZ7t+99hsVId6bIqre
	 PQwJTYkSxjn5MMpXjrHGLvhODe0PlNAImx2mQmh+pC7HNcDda53wvWdhXLrM11lPB8bw1
	 RjwCsdUuDdT9rig4anMEfPPkNqHAw5znaswxnQFrBB91+jtExBhMU3MjGQSpEAA2sEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772745;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=kOwjc+bjWxHd0C1aaFUrkayRJrUIFs+DK/LL5l/XIEc=;
	b=o2vNbQofj3SM5+SmfL6vHh7jr7eyNE6B1R7JsS4POb8TnWihkGwGMLpMaDMHDjIYNgW3
	 iWcJreLx9fMZH230UxfTzTafwMHc2DQBvjAJUPa65uQKFk0niRjA+c8BTFmPxTV7xS9jZ
	 CSVLINx4uoxUKrCq5sHHTTgxHb3uiTBeX9PAtbldPoWh90/XYXRfZUHIw0rIojW+9lJBZ
	 FQ7ZDdfNsgypHsgi0idsI5n8jYsr3WLGpccp+rDr+pcdE+ZV+zkWuROVTo2V9OCY82PME
	 BJykQfZUJUqrvpdalMhV3ccteKGFL65vNhD6ktGmFC8Bd/v6zKwGkKPgIK2kvo2a37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqxgDBIv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27828606A334;
	Tue,  8 Dec 2026 23:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqxgDBIv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E7B1F00A14;
	Tue,  8 Dec 2026 23:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772744;
	bh=kOwjc+bjWxHd0C1aaFUrkayRJrUIFs+DK/LL5l/XIEc=;
	h=From:Date:Subject:To:Cc;
	b=kqxgDBIvPSzxIUD7D/fcM7dR05Kmm/wKll5rPf1nr/R1+2Rwt/JBIjvjq5DgBuzGM
	 g45I4+04ArWf8BFxgHhWM/KaJ8FImddhlnvdB0YctGdsU/4XqHCDrnjXgQE6a9Lo28
	 WP39BW8PXyqGij1tk9Sb/SybHWVAil34EOiKEaH9MgqKKJPqMlCBqXQL3KikZ88IFU
	 bG52EwsC1TKf8iO1jZFLzQa/86tU8GynThL3aYCw4iu6+0uZOK7YqpNcM26MxlTruL
	 6jtVxPpyX763Veqf0G56RWbBzcrzpVTT5sNhCa5G3iDzSQvTxSeYHwBBsCLzgsduP3
	 ITB7YUbbDmv4g==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 09 Dec 2026 00:32:21 +0100
Subject: [PATCH] clk: renesas: rzv2h: Select generic PM domains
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
Message-Id: <20261209-b4-mali-c55-renesas-clk-deps-v1-1-d96c96d266f9@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMs+5AEmzRXEVcpMlPHayxZECE0
 rsLfQd4Oxu6wjjSzh1fNf00juQH4vxMbYFo4UgcXJh8cDeZL/JOq0oeR+losGSS15cUbCalVj+
 7hKleMw/EW0fV39nfH8fxByPRxjJuAAAA
X-Change-ID: 20261209-b4-mali-c55-renesas-clk-deps-dff1b0ae6f8c
To: linux-clk@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 linux-renesas-soc@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

The RZ/V2H CPG probe unconditionally registers a generic power domain.

With a board configuration that selects CLK_RZV2H but leaves
PM_GENERIC_DOMAINS disabled, pm_genpd_init() returns -ENOSYS.
On the RZ/V2H EVK this prevents the clock and reset providers from
coming up, leaving the serial console and SD root device unavailable.

Select PM and PM_GENERIC_DOMAINS with CLK_RZV2H so the driver can
register its power domain independently of the other SoCs selected.

Fixes: dd22e5621749 ("clk: renesas: Add family-specific clock driver for RZ/V2H(P)")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
Helped by LLM.
---
 drivers/clk/renesas/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index a02ca6b096c0..1257beca7aad 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -274,6 +274,8 @@ config CLK_RZG2L
 config CLK_RZV2H
 	bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
 	select CLK_RZV2H_CPG_LIB
+	select PM
+	select PM_GENERIC_DOMAINS
 	select RESET_CONTROLLER
 
 config CLK_RZV2H_CPG_LIB

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261209-b4-mali-c55-renesas-clk-deps-dff1b0ae6f8c

Best regards,
--  
Linus Walleij <linusw@kernel.org>

