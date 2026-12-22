Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972672;
	b=t5eJjizLBn2jFVpdB89RR7eRTejFsGIx0XUhhWzXR5qrk5mZLl/vNpm8GZpeL/RJTNis
	 +5OKOQv8XeJATFlfVlNCXMPY0nAoIBY9Y0/9nSigPcqlxe75CFzbGH+f7eAx1eSeF3sX1
	 s2STnbrPUKeDpg5rVe9dx3ibMNUl6AkZY8oC7rS3sYCBnrSEu3BCEorBIKhr+ujzAPD4Z
	 S03+irWeFdK/ob1B0r+upFnSQanFSbgK2oii9uUtXr46rD2QPT8nKxmn7xYgFsvlfrB6B
	 f3n6iDMzVsq10yKPAhSd3XKAG08+x6Fbmg0uxCO0eob4YFcaOfuRT4m2+ayT9vLaJ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=eM0d10L2fil/nhaNyI8eWxHzMDEeCniCQWjtXyt9FdvS+fhZH/vg166AhgfJ3dhytLlj
	 TnW8bzx7I5E0xeW3weg2C/eEgmCIJtqBq2Izpm4jXF7PaXusOPDdbWbtis+d42r9fss9k
	 G1x2ozK6u+ecxXO9AhICABMZNK56nNLQstneLaxsPaeflKJOGmJN2BJ1hWsINy4vflLov
	 ri7BUNTYaykNgNpcgv5/zjPl31gjM3wP3vXZxI9MUdX91ZbDvZk0+rvl6GDjClJeQvU72
	 VMqLptZvIkTZ+mXvB4dmRYEnqtvgxEtmucYiYLR3Tgxh2M4ToBEjQcQ3zW0oNK+St5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRFETDCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621A0606A33A;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRFETDCs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972672;
	b=NEp6za0RKZNG+t61LQrmFjIrpPgVo6no4lmTXVF7v1KaOBobc2kLE3fZCm75bXDgeeqx
	 eNiJ6x1GVZmcMABR366hwNx6DgkBktORnEGn8htCnGYunUdKYQ8fZ+UhDNGoZK8qwt3we
	 BAOo+y3ZVzLcqVocO0CBxlAJ3gwmT0xnEVJ5NpMZOBQhlTo5b4VCJbaOv0xKMUYjZvB8K
	 +W2GGsTId9Y8mfaBghEPckMhzk9jF+ap68STDj2sZUQAp1NlzfEQw+Rrms16kKn2bOts6
	 FXDmuRU7BAcoDQNAI/jzDe5blxBBx3rrCWPu7b7KqErrGFnT/xSmWeCTVIpcyMTZyOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=3uBCZ+h3jiurWCYotxhjCb1+4tCyQXCGMy1+QrL53w5iOQ884D7p+dgVOKVa7vSeksNc
	 k44lOEdjNnvvEEZ2FsRAp6jq1w0VvTJ0KEq26xR0O30+tMZdMYM0e3mT5rK40c7zDCrkO
	 QTmQfoV3ef5Z0d0p4v1DU6xIYE4RS5h/qPE8q30oq4dsdqeaUNrXeJW7nr5G+TyZ2/m6y
	 +GMdYzo7fdBJWjjZe+TI+nY9jtUBnzvg5zbof9sHWVUFkbCBP7sWVDm8UPNCgcdGj+vB0
	 heLVQEFwIEIaUo3lO4AGe3QnVlA+lCwlJx4dz62RoDvQeC3KlVj5eOjN1NsjlqO3z1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D1E41F000DC;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972672;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YRFETDCsuS9tyklv0ipgB0zepFSMIe7TO9rVeUEvLxJApmPpadgU5YhMPu8wo0IEm
	 0r0eKzBtMYj/DHjcgFMeTB8V0Epgf9FRh4mkCSPepvPEsn1p9ptsl6n2jRUjEbqwZI
	 UcLtAutrqewqzda+4VhGrmAceUZhwdRdW5sFNrNdLjZVIWb3PTRWndRJQxASIGWEc3
	 zbFnCbHWpLAmAG2bUNjpPekCVio/MRlDYsItZF7dj2g2i4+eBoGxZWfces5qv3rSSQ
	 PL7OGa8wY+KZOrVFp2kxs2C32++ZLPKwhAHgX2iDRfkzEQQTkRRp6VW8l6mxBlYkTU
	 cOhXPe40JF2BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD67C56AD2;
	Tue, 22 Dec 2026 20:51:10 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:14 +0100
Subject: [PATCH RFT v4 02/13] clk: meson: pll: add support for fractional
 mode enable bit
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
Message-Id: <20261222-aml_pll_clock-v4-2-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2292;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=otgYA8WBQoepNDAGwJWS5sRk/xJ3JQDXifiip8LBOHg=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWow07I69NLflhLvHrb63W12i5rXFiV14/iov7/upR6
 WvJjbqmHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBE6lwY/rvcuMQ4JeovQ+q2
 z7ulmGfcehwru0cwOVStKdBywh+HtdMZ/vA/YA+P/90093rLo+Vx+39+u8wf+pbxiWhH3vS1Vy6
 13mAAAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Take frac_mode into account in meson_clk_pll_recalc_rate():
ignore the frac field when frac_mode is present and cleared.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 15 +++++++++++----
 drivers/clk/meson/clk-pll.h |  1 +
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..72092e477c69 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -74,13 +74,17 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
-	unsigned int m, frac;
+	unsigned int m, frac = 0;
 
 	m = meson_parm_read(clk->map, &pll->m);
 
-	frac = MESON_PARM_APPLICABLE(&pll->frac) ?
-		meson_parm_read(clk->map, &pll->frac) :
-		0;
+	if (MESON_PARM_APPLICABLE(&pll->frac)) {
+		frac = meson_parm_read(clk->map, &pll->frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
+		    !meson_parm_read(clk->map, &pll->frac_mode))
+			frac = 0;
+	}
 
 	return __pll_params_to_rate(parent_rate, m, frac, pll);
 }
@@ -490,6 +494,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1


