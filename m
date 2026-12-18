Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636579;
	b=0hvm6v+XfMOtTzSANueCWqLQ48GDyIbtv4QXBf7AbQG0zGn33BDyPbdXCsf/PAbQRbf1
	 DGXKT9bgRNoSWzY+sR1vbu5fV7oZyXV3321OQaSKBJbbkHyAVxBP6zIqycw25SqnIYMaN
	 HQx182/DEVDKI/dnabf9O6aQZ7M/DR72tzGcWwblUWEskQGT2HvZYUUlqAKN9iG6kDq/K
	 3iGkHiYz4WFrR42hu9qmIO/YVS3kPbdxG81gqXqaVxgNYTjcQvYGPQcO6M59y+wXtL5Vn
	 2mUzAHeRGlZdy8GakNPRV28j0RgJ4FXS+lH7Da8YUd6Utnusu5Dq7PvfI8h6OjFjITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2FHMA33dU6ykchIxrVYQJl0Sb5cKrp8Rcdm/SP7uy8A=;
	b=grQ9D+Z3LxjKr7RoEW06SLEbZzuaH6Ty1neYv0Un5PBMCpQOXAVgvFIMh+iycGcMDHwM
	 ZrIk55okBzYECnjaq4OUXQZeEMwnXzZJPSVjK2ISMJAKE8NdaePVJTSnwE2xofaBc/pc+
	 muUqOVZ3Kw1K2NxRQSyLyQhihWPGQL4zpr5qvy9glO9NNn1gjmMqyIrA0eGFCvJAJcl14
	 sQMhaaON20dY7891IVegY0Gv7udNsyXIEk/1Gwtl0QzqBHi3ZrvLOsM6FiUiTeCvnXI0B
	 emhPUlrDv91GZ59Vx631h5tWd2TOw75lSgMoN1He3rmTMBBpMulsx/+bprGHHCaayew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k1/YSxhE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B63606A32D;
	Fri, 18 Dec 2026 23:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1/YSxhE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8751F000DB;
	Fri, 18 Dec 2026 23:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636579;
	bh=2FHMA33dU6ykchIxrVYQJl0Sb5cKrp8Rcdm/SP7uy8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1/YSxhEW+QBncVtYm+4tc0F0Fr79myeCKYbx4mVJQclBpPz3j7PUeBHHF+gnFwIq
	 UTPsbWxou3PHSYV98rHcSmG3b/7H+ysWLZXEx1D7gmh0SzJtNm+DYWI9aRITFdAsPF
	 nMrf6Xwq6+WQohKQxcAnjJ2c7T3Z8Im836oWjqXLWrpSRqvSS3ZIPnrgxyCoh4bkge
	 NDAJoPj/D9+HXgLlHqr+4X9dAKbY2yEpfvLEG7dJZ38u46swFxdEuNjdZNa3/QtilX
	 nSLDvfNiWT8+zPTQp3ua0yGd9f4C3Zvj7U0qgdQ0FEm+eCxlQZeKsQiHwLXViI15ua
	 4XgYEZECb24Ow==
Message-ID: <sashiko-outbox-278787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 19/70] pmdomain: qcom: cpr: Move common functions to
 new file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-19-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-19-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:29:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] pmdomain: qcom: cpr: cpr_populate_fuse_common() mutates static
  fdata in place
- [Low] pmdomain: qcom: cpr-common.h lacks header include guards
- [Low] pmdomain: qcom: cpr-common.h references private struct cpr_desc
--

commit 7c3e4f50e9ba524af29cad577e55a00b8bfa4116
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

pmdomain: qcom: cpr: Move common functions to new file

This commit extracts shared CPR helper functions and data structures from
cpr.c into cpr-common.c and cpr-common.h in preparation for CPRv3, CPRv4,
and CPR-Hardened drivers.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> new file mode 100644
> index 0000000000000..d10cfc8cf56ff
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> +int cpr_populate_fuse_common(struct device *dev,
> +			     struct fuse_corner_data *fdata,
> +			     const struct cpr_fuse *cpr_fuse,
> +			     struct fuse_corner *fuse_corner,
> +			     int step_volt, int init_v_width,
> +			     int init_v_step)
> +{

[ ... ]

> +	fdata->min_uV =3D roundup(fdata->min_uV, step_volt);
> +	fdata->max_uV =3D roundup(fdata->max_uV, step_volt);
> +
> +	fuse_corner->min_uV =3D fdata->min_uV;
> +	fuse_corner->max_uV =3D fdata->max_uV;

[Severity: Low]
Does cpr_populate_fuse_common() need to modify fdata->min_uV and
fdata->max_uV in place?

cpr_fuse_corner_init() passes pointers into the static
qcs404_cpr_desc.cpr_fuses.fuse_corner_data array without locking, so
concurrent probes perform unsynchronized writes to shared descriptor data.

Keeping fdata non-const is also inconsistent with cpr_calculate_scaling()
and cpr_interpolate(), which both take const struct fuse_corner_data *.
Assigning the rounded values directly into fuse_corner->min_uV and
fuse_corner->max_uV would let fdata be const.

[ ... ]

> diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/c=
pr-common.h
> new file mode 100644
> index 0000000000000..5cdfc6e803364
> --- /dev/null
> +++ b/drivers/pmdomain/qcom/cpr-common.h
> @@ -0,0 +1,103 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +#include <linux/clk.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_opp.h>
> +#include <linux/regulator/consumer.h>
> +
> +enum voltage_change_dir {

[Severity: Low]
Should cpr-common.h have #ifndef/#define/#endif include guards?  Without
them, including the header more than once in a translation unit causes
redefinition errors for enum voltage_change_dir and the struct definitions.

[ ... ]

> +struct fuse_corner {
> +	int min_uV;
> +	int max_uV;
> +	int uV;
> +	int quot;
> +	int step_quot;
> +	const struct reg_sequence *accs;
> +	int num_accs;
> +	unsigned long max_freq;
> +	u8 ring_osc_idx;
> +};

[ ... ]

> +struct acc_desc {
> +	unsigned int	enable_reg;
> +	u32		enable_mask;
> +
> +	const struct reg_sequence	*config;
> +	const struct reg_sequence	*settings;
> +	int			num_regs_per_fuse;
> +};
> +
> +struct cpr_acc_desc {
> +	const struct cpr_desc *cpr_desc;
> +	const struct acc_desc *acc_desc;
> +};

[Severity: Low]
Should struct cpr_acc_desc stay private to cpr.c rather than living in
cpr-common.h?

struct cpr_desc remains private to cpr.c and is never declared in
cpr-common.h or used in cpr-common.c.  When other CPR drivers include
cpr-common.h and define their own incompatible struct cpr_desc layouts,
sharing struct cpr_acc_desc risks LTO and BTF type-deduplication conflicts.

Separately, struct fuse_corner and struct acc_desc reference const struct
reg_sequence * without including linux/regmap.h or forward-declaring
struct reg_sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D19
