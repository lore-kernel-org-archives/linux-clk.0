Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381285;
	b=RZhDZ+F8nD97e32CefavTe4qnu9yxq/gkCNiyvOk7LB3qsJotz0ovjG+9sZjWZoMQjFm
	 1MbJx/IDJC3rT0ht4bxmvV17Fup0osAlaM1RHolr88/srwaRxVH3uldgI4dfZESejSEUe
	 zdUgFAR1pYvTxbCQxcQJVc4Bpy3U4UEaxBRVJENW7VKYAH+yT4x4embXVj7yehK1syEjm
	 OuHjkrP0WIK9c2IlRXPpYWNAb32LDOPRVZmtlM1lrygoAhqc3WEGBNw1ViXN3ZuwU05Dg
	 V1xfR4cXaGDobPPd7K2wqISNOSCf17EdoQX7iF1L8oMl9MkXGjXBbqEoswEdEjrNlvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
	b=0FEiNja61vMwEsu66773GNlEC/oCgaNXwy5PCrn906Vi1cqLeJWvjr2GwveBKwBZ+iwz
	 slzequsxD2jM766jbeYPmDSw2sdxcQYRBmTcekVC+/Q578/NqL2GVLfcl4e6RSHrx1fc7
	 iU7tsgOGA3Duhwl6XS7Wzc+UuF7Z/SxxjX7SWyQ+uJBfNQfoW2YUXhKRu8+6NZ+Trhgrg
	 NDCiAgWqZ0GEK6rJvgt6a7GPCjDOnrAUyHPnMDSm143Tub7SNqQVMEBrbQ8K9B0dJGdQC
	 UQQpGGgjQIis4XPlrRAL743kA4KZ1YCRIUyBRYHEtodsOFryO67sSUd82/QU4FDYYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aEEXl21c;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C653606A696
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 10:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C653606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aEEXl21c
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so447819f8f.3
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 02:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381283; x=1796986083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=aEEXl21c5viMkJrghfQjy6iU9v6HP57W9C0PyASxJEnnsc43B2fuSHZqEUf+2GvIGw
         WbQPqfgopB05trgjDJd6wGHG+mJylWlCqEFugqishgXkUE+XXd6EehZ3+cBQt1Or+LSJ
         HfI7ZKBj9IKpUxVykvCmAHV4tWCz4t1Z5/ma5vkdiEzT63Fj5Dcpwu4v3XDMLzTBY1Pi
         V+hvzFaeLWNPhZs12wR4BcI9kV+kPjajNJ9R+9F+E7WlwbwMgOSjqaH59MZRrtk1HKfn
         bykeZXA9+lOSmXj/dAeY/A3xn1unP4738SiY7ivO2J29d5q5yHd2X9FwdButMn3b6iuV
         QaNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381283; x=1796986083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=Eru6sZROn7TnDwgUs7i0uH4zAefyFCscU7BiRqoajFFc4nw37oDmzkyDEAlICGIdUb
         /InryMuTVJ8uzYGnuZzSmGmFwMr3Scmp3Nd6CECHz4lmqqsVVe4+ki9jGyO6Qp/lvijn
         37732jGMOz0alVC3MLRocpZC582vlWoXnneYjj2mOH41L7EIHbvgU+LjQRI5Ap/s8S1Q
         VwfCnCtBvex31T3A9x2LJBRt1HtFoVQsHSwbNNXOvhHmjCQxh6vYBn2SL51V41zipfKQ
         fzD2lR+SwHslu/Zxrw90jPAbTDwGxhXf+XMsr75ditMjegywj3NmToQQn2uNvqDPU86x
         vX9w==
X-Forwarded-Encrypted: i=1; AL+hErFMuEm+T15TI/IesCMndSTDmw1EVAer6q01jnhQf8f8PhAu4jjc+JU9AyBcQsLVji5Y/A6Vq7jjE0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nYafA3Ia/R1895Znh+pMfTUtmb8o3hqwGV687luRsnSq0hQu4
	v5kXC3faNB/wExeCBTvijbUs2kndi6nRs7A1Ym+07VqaC/9EQV25RIbrB/dxIYqJc/k=
X-Gm-Gg: AZFdTZey+Zkss2Q8xb28EZpidJNPYE44vUtDq88wImdso/A4c9ZxaVmoDsLhPJsI2lY
	qYpgbXbXAwOY58hlFJQRRQ2PAs5fv+Ki6Tp431mPMOaSNJzFsmVbquW2Tb3nF8AHB3OOzfIOrXw
	7Ys3OTswNNtkEsqhFIUBVplUsumcPADQJbVjQMmCBStcsATuMeyP+zhgyIEoJ3JTGw7CphA4oAm
	raxY8OXGdV0s3zcIhEWJEo3USAziKyCBfAtVbNnoSh3AKGGqKx0SvdAfm99ocxQ0wv3xolSCubp
	GKFgCh2kAm33EQegFlmFM/E49keLnMV94O81zUw9uJAuBNBXs77gMttLtmFCCVyYPqGRG+DUbfK
	0A6EThsccBVm1XHeSDsXnGOZEIEart028/FBhmLSLwC64W5ioC0+MTm4x0ALyCun/zga6Gb2DgG
	XJG8FBsX4LWoZX8tPQGyaX6XNxwwN9dtUpFCBi1ay8hYu7O6LqSl33KbCSc3JkHSSdMVJ0lhodf
	gCXFa5GjPQri8wooY4zBqALCa1qnAt0CTT2qXJx8aPgz/KsihWmsJUZGASr7rSjk+7h+nZ1jJo7
	1f/EEhH4YOI6IVrNAESg44HgX6ze4g7+fL/AjpEnecjeLDQ1Rsl0+J8gDt/a2Bp25Ci+drgJt6C
	tTOpFB1ZTmgel5MQn
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr3319564f8f.26.1796381283066;
        Fri, 04 Dec 2026 02:48:03 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17435e11fsm4720069f8f.51.2026.12.04.02.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 09/11] clk: imx: scu: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:27 +0100
Message-ID:  <2c1764e0e6be26c67cb27cdea57a42072f45cd5a.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Y6VOZUqTw+K0KBYZbH+gqEEZMnlfvl0Duc3lHhd/ogI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppMRtuYD/NGb1kg64XUmP9m2CZyqucC4mQM9 OyYWiaprE6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaTAAKCRCPgPtYfRL+ Tn1PB/9y07dv6inIH0TwTyGxIkjsOhGBnQ8s8EEzVwbWE49pA0BZBs+QLcTyROE7yF3KujHoiXk fe7htYd77gzTz6cCMrCYilT9djCfghhZvzFmlCGtkk7MPGJFApnuPxcA6gMT7crNz+rukBGEn4f zP7Vss3MwjrV7ma2JhJ2/nJctF3cDuTw8PF8dcBbAOMVMDDYnnSWpXpVjEfaYPeq/cn5z219fZn POMvOOoFb93uYoMJumXNzlXgNMk+YRmGobdhsckvWy/ZuspPkc+mr6GlX71g3zOAGxmNu9CfLad j0cPM3tfdAtTpomGh51tc1EHynIdNCgmlUl8W9Fd7JDRFuVI
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver makes use of device_set_driver_override and so should be
allowed to match via that driver_override. Note that the .probe()
function assumes that platform_data is set for the device to bind, so it
can very likely allow root to oops the kernel. This is not a regression
however.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/clk/imx/clk-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-scu.c b/drivers/clk/imx/clk-scu.c
index 0d034e206c6b..7622890d1124 100644
--- a/drivers/clk/imx/clk-scu.c
+++ b/drivers/clk/imx/clk-scu.c
@@ -626,6 +626,7 @@ static struct platform_driver imx_clk_scu_driver = {
 		.name = "imx-scu-clk",
 		.suppress_bind_attrs = true,
 		.pm = &imx_clk_scu_pm_ops,
+		.support_driver_override = true,
 	},
 	.probe = imx_clk_scu_probe,
 };
-- 
2.47.3

