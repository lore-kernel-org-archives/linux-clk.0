Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.32.43.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892193;
	b=z9zTppIINgdnFcRYJN8VzkVE7mp+eymXk98djDbtvDvD7t/OskBk9JMLof8utoEyTlAO
	 cT7cwyFuZ5WS0AY3vqhDmnYFMGwnjQ3EXF99TERbi+jerhqZG4WAjPozyvS17JAuB/IdM
	 SqAoSvEtMNTZyUcIGlHcnxkBouHe2DnaJf4d3iAHr/5xvXNzn2AbZ4SIaZn9jASP1+5zY
	 UjN4D+wrvmW1cq9iUjPGAik3G0McgyqM56EvMTqUdnVYAhmdhe00wlt30AKfr1Z5RGtk+
	 n8rIFvK//AdbuZm3YmDkdDVOHZxUED0K8+pxBIt6ZA3rsiTGv0z3nyg9g77Vlo8Zkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892193;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE;
	bh=suUuA+/ViwKxyEDBwb9+yL/5ixgdJYOl9MLkYYAhosc=;
	b=kR04NM99mogcHJhVZbiCHR5NiCNWz3g3qOH7xNMiE2744Y/0p/L85SwJlCAR9jyApv+v
	 Zek+B0G3AjQyrP2HesdmsFi7J+7PeHIVo6SJYaax1bTuPSg+YI0vzjD/3uNEHvSTz95gO
	 +VJ2ecFRq15w7GI4bwdPH5HTORn5F+qR3aneqIV8lIVU60SDa7fLNoQlNDST8+v2zAXy4
	 6BpkwDILd9mwxL6CpEuuzDC78w2sS5nm1mw5P8iUP549JWC9VvnMFft+4HKK9JRVubU6+
	 x7z5WRPETmZb7hyXG18SyhHf7rMzt6pfvQvE0+4cj+yXrQkqAcNJ9kddzzUYsJEQbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=fail reason="signature verification failed" header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=GEadZxuM;
	arc=none smtp.remote-ip=213.32.43.193
Received: from 9.mo511.mail-out.ovh.net (9.mo511.mail-out.ovh.net [213.32.43.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F8D606A33E;
	Mon, 21 Dec 2026 22:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F8D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=GEadZxuM
Received: from ex.mail.ovh.net (unknown [10.108.42.172])
	by mo511.mail-out.ovh.net (Postfix) with SMTP id 4jtXxf52c5z9rwg;
	Mon, 21 Dec 2026 22:29:42 +0000 (UTC)
Message-ID: <9530f37c-2351-437f-a486-83242c8014fd@aliel.fr>
Date: Mon, 21 Dec 2026 23:29:40 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Neil Armstrong <neil.armstrong@linaro.org>, Lucas Tanure
	<tanure@linux.com>
CC: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lee Jones
	<lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, Vinod Koul
	<vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam
	<mani@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu
	<jian.hu@amlogic.com>, Jianxin Pan <jianxin.pan@amlogic.com>,
	<linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<mfd@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-phy@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-pm@vger.kernel.org>
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
 <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Content-Language: en-US
In-Reply-To: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CAS1.indiv.local (172.16.1.1) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797892182; h=from:to:subject:date;
 bh=OtnAaM+WvoXIDR2Vmn7TfpXsfLugw4bB7nZcjXEzx88=;
 b=GEadZxuMk32toQmwRBPfMSD+kBe1mdQ5i64sNg43iREmmQveM4DVPtDE6O83QGi+ZWNNJbVUKzq8tA+xCkK4j7B2/HvnA3HQnJweHQS8l3Kc3Z2nI/bSnZsbPNJ5dtAyL7BD2lIdRlQS+Uxc8cnDnHOywu2qdFq3drC6wL0b9j6+ULwv4rdS5wXsc1nteLO0nVKxK9gErLWcvDDLHOsew6VcqkJGCJ5E5iA/cnjYxO71suwtBU0UlnTIi4Lj/8zTNgVd8hpKM9dBblTZXdkw/sP+nP3Gyk45HTU6vV9bfZMryZDRpAgiKe2JUvZBihckgGyQKo9OVxUzez3SvuYCUQ==
x-ovh-tracer-id: 12130445596793245036
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFas81Bv4eovNunLCRFcQXoNrVJHDp7LEz21k/RslaqMnWDhnEkyU8QdYN9wiMlQrZ9RDLOQewAaHgbj4y13beO+J0qMS0XCZqgqQpfOdxdQU0eZILa3S4Qq/dOFii+wG5qOpbRUtQYzrUa/T3I8cdnC9ZGDnQPxHhiLwljLjQRKzS4E/MiDz8TyAlnk+ZWd8jpTpw7TMTVYwOoBtsulYck20/cbk0ne7NnpY0yOuDOXZgGp46+lSQimS0n0PHdTU4PADtVV1fWUVRBsVKF2uOSKPwKRq6HU6KVl97J7CJEf4PC+agRp04y6pvfc9nT1bhYDHAUGVQY5w3xeBURk/xPnPUGjHFnDayPkBbSydd4PQyT3eXXdJCnpTgetbhvYrMkiHFgIx+aJlO5DcFl1rmDx/GLUlp7aGPmvlFZujl+ZqQ5AwEiBPkrjL4moosMmyJLlV6z8k6pLQewtrOXM36hPokLDLJn2ktAuLOiV2sWSlpCDhqf6jOGimJZYI7HXKGXuOnm7jXhtnfaVDagVyvmDFtbQvjrorL90+6sJ6irylSJRKzyMkggz5eevQ1sEFjQ6XZoVhdEozlPZ6M6GqpTqO6QA8tPa3XDDB/wD300DkPP8Blbp+b5cl3w92k/WxuWybpp4erIo+z+P2GG1MI/GyxZ6LCL9Rr8beEis4Plew

On 12/17/26 09:48, Neil Armstrong wrote:
> On 12/16/26 16:46, Lucas Tanure wrote:
>> Hi Neil,
>>
>> On 12/14/26 09:51, Neil Armstrong wrote:
>>> It would be better to reuse the current drm/meson by making it more
>>> modular, try to move the current GX/G12 code into callbacks and
>>> implement
>>> the T7 with this.
>>
>> OK, I will do that. I compared the registers: of the 81 VPU registers in
>> the T7 driver that meson_registers.h also defines, 79 have the same
>> address as on G12A. Only the two OSD scaler control registers moved. So
>> most of the T7 VPU code is already in drm/meson, and the T7 part becomes
>> small: the encoder routing through the secure monitor, the per-OSD
>> colour matrix, the OSD blend and scaler setup, and the video clocks
>> through CCF.
>>
>> My plan:
>> 1. A refactor with no functional change: a per-SoC ops structure in the
>> =C2=A0=C2=A0=C2=A0 match data replaces the meson_vpu_is_compatible() che=
cks in the
>> =C2=A0=C2=A0=C2=A0 plane, CRTC, VIU, VPP and HDMI encoder code. I can te=
st G12 on a VIM3
>> =C2=A0=C2=A0=C2=A0 (G12B). I have no GX board, so I would need help to t=
est GXBB, GXL
>> =C2=A0=C2=A0=C2=A0 and GXM.
>> 2. T7 VPU support as one more set of callbacks.
>=20
> Great plan
>=20
>>
>> I would base this on Ronald's CCF series, because it also changes
>> meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
>> should I wait until it is merged?
>=20
> Sync with Ronald, it's fine to rebase on pending patches
>=20
>>
>>> Separate nodes, as today for GX/G12.
>>
>> OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
>> (DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
>> node. The HDMI PLL and video clock setup stays on the VPU side, as
>> meson_encoder_hdmi does today.
>>
>> Other changes for the next version:
>> - The T7 HDMI TX PHY has its own register block in the analog control
>> =C2=A0=C2=A0 area, accessed by MMIO, so I would keep it as a separate PH=
Y driver.
>> =C2=A0=C2=A0 If you and Martin prefer it inside phy-meson-hdmi-tx.c once=
 Ronald's
>> =C2=A0=C2=A0 series lands, I can move it there.
>=20
> OK for a separate phy if it doesn't duplicate too much code
>=20

@Lucas,

I think it should be an anactrl syscon for S4/T7 PHYs.


@Neil,

For v7 can I send something similar to v5 [0] but with a reg on DT
binding. So it would keep consistency from meson8 to newer SoCs.

[0]
https://lore.kernel.org/all/20261127-meson-drm-create-hdmitx-phy-v5-0-88c43=
eb95468@aliel.fr/

>> - The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
>> =C2=A0=C2=A0 their own series. My vid-pll-div patch does the same as Ron=
ald's
>> =C2=A0=C2=A0 03/18, so I drop it and use his.
>> - The cursor plane comes later, as a separate patch.
>=20
> I merged a patchset adding OSD2 for G12 on drm-misc-nect which can be
> used as cursor plane,
> base your code on this tree.
>=20
> Neil
>=20
>>
>> Thanks,
>> Lucas
>=20


--=20
Best regards,
Ronald
