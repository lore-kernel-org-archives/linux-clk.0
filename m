Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428593;
	b=BiQp3SsIdwERaTFkhNJYKVy6OkSLdfJYwuny9oL3uGmchyOK0jZm6jXZDvqKhB3QO2Ni
	 ZQAGGcrRDK2UYcR91FuR/AINiSESOUiUP+ZG9hObktiec0C0lPqRUYosSg+o98lnbrpII
	 gEXXYAvZ+qj2fCgRwciYC2EVAzdqsnYqeDgeUl4CvhBjMcmOghiL0YsNJMke0HOYyjW1V
	 iOKINQ16ttLt3SVlQhGK+A1nQtO3FKxg+4CaijCXndnz783bepqfXyQgHvaw6455tfmw/
	 I8L3EFBTmgqbCbDYuAQr4mh/ys2r2B9tBrtfQD8mEHHeXgsbUR8/s+7HShL91e4rhlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428593;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kfXu+pYeo3l95rP7Y8/VZmZ+vUsj8kpXYf0omiha8VY=;
	b=AlcJtJDrR2dLM5iaXH5LCerI03zhRLUImlooMGgxOBPiVq4f1siTAKp+4NlwIC+JQBPv
	 H5w8wvVeNHdVDecn683wdj7n655cpq9pyd/sKirYIX3mJMBQDiuUiKqMx/KSysxUgnZhT
	 LEvnVEtrphxVNhSEHs+ZZjDkiC1+8lweh44/MxfcQqG41ytx1NVDe0K93JLZm42HUxRiV
	 OgyieYxkftggjC9pXVRDmr78yxIhlpJYsLdAGmHPl1yfbxflnvkL5vy3Nt3VRGH+d48Og
	 TVg5jN1uovOU7OtLIK2F8MwtBZ5If9Cn9MVpFMdv9oZYJQBJomvIowArCpv1hd1Lu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="Z/BakW9V";
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12338606A320;
	Wed, 16 Dec 2026 13:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12338606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Z/BakW9V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428586; x=1797687786;
	bh=kfXu+pYeo3l95rP7Y8/VZmZ+vUsj8kpXYf0omiha8VY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Z/BakW9VOJIMhQqwlpjj0tqlXKjg+KsZ7yRIAUsLdVi/ToZJeOgGDv5PtxojkeBpt
	 TYfG96V7mcN+azy5HObN4nZW65o3UW4e67nNs/Vm+wNyLrmiGTmrHLBUblk5oTInrF
	 MQgc9IMawXyrGykUVsrk6hrdgHVcf3U073HW4+/O8lnfJNtxjr5w1aI4imUelYvB7C
	 VUw4Rvtd2OS1oEcjvUvBR2D5jReQZoJnDiyNslNG97P8FmuKDz3r5PzTPuOMBcnFVI
	 ipj3LjR6gpx9EPVRvktVHhyTazcUOcryjJVtRhXPoGZeQXasyEsksHdUeIXp66/jNu
	 PtbYtn5UGdcNA==
Date: Wed, 16 Dec 2026 13:43:01 +0000
To: Geert Uytterhoeven <geert+renesas@glider.be>
From: Minwoo Choi <binast.c@proton.me>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>, Gareth Williams <gareth.williams.jx@renesas.com>
Subject: [PATCH] clk: renesas: r9a06g032: release every parsed clock node
Message-ID: <5XdITmBMW6Q2CnKlgENhzNhp8k37Wp-0TN6Onp-6nGFuhhAE5U1ylecXYZOMwUK-q8QnyKJfi6zS5IsYtJAgTcOcguOx8pWbsjoMsYOG6Go=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: d70fddaf2fee45f98a9adff13e5cc8816b17fc8c
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

of_parse_phandle_with_args() returns a referenced provider node for each
clock entry. r9a06g032_attach_dev() releases it only for a managed clock
owned by this domain. Clocks from another provider and unmanaged clocks
leave the loop with that reference still held. Repeated device attaches
therefore increase the node reference count.

Release the provider node after every iteration, including the error
return from create_add_module_clock(). A KUnit test on QEMU i386 measured
an unrelated provider's reference count rising from 3 to 4 before the
change; it remains at 3 afterward.

AI-assisted analysis identified the candidate. OpenAI Codex assisted with
source analysis, code and commit-message drafting, and KUnit test
preparation. KUnit was run in QEMU.

Fixes: aad03a66f902 ("clk: renesas: r9a06g032: Add clock domain support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/clk/renesas/r9a06g032-clocks.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r=
9a06g032-clocks.c
index 871a915c24b8b609bc24fd46734faf55bc935145..a05d5a76fd5efaa6786a3f56187=
cab2b43760a3e 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -778,17 +778,18 @@ static int r9a06g032_attach_dev(struct generic_pm_dom=
ain *pd,
=20
 =09while (!of_parse_phandle_with_args(np, "clocks", "#clock-cells", i++,
 =09=09=09=09=09   &clkspec)) {
-=09=09if (clkspec.np !=3D pd->dev.of_node)
-=09=09=09continue;
-
-=09=09index =3D clkspec.args[0];
-=09=09if (index < R9A06G032_CLOCK_COUNT &&
-=09=09    r9a06g032_clocks[index].managed) {
-=09=09=09error =3D create_add_module_clock(&clkspec, dev);
-=09=09=09of_node_put(clkspec.np);
-=09=09=09if (error)
-=09=09=09=09return error;
+=09=09if (clkspec.np =3D=3D pd->dev.of_node) {
+=09=09=09index =3D clkspec.args[0];
+=09=09=09if (index < R9A06G032_CLOCK_COUNT &&
+=09=09=09    r9a06g032_clocks[index].managed) {
+=09=09=09=09error =3D create_add_module_clock(&clkspec, dev);
+=09=09=09=09if (error) {
+=09=09=09=09=09of_node_put(clkspec.np);
+=09=09=09=09=09return error;
+=09=09=09=09}
+=09=09=09}
 =09=09}
+=09=09of_node_put(clkspec.np);
 =09}
=20
 =09return 0;

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


