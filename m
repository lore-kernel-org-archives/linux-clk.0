Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975010;
	b=zCg3nmWnLOcayyxGe7M9IONJAHf8ubns4yzAxYCgIGSK7Y5iD/sQiiue9yvf3Qy3UV/L
	 kC/kqNLbEmibkjrwqKv9A3L2g5mzRAzJNZj0SS7IKTK3tzEUc44Tqr2Gw8Srmh/53j2rJ
	 6SUbUE3IbkuhiIJmXT5vkVVEYrzWPKeMWrGYQOfHTHV9waszfz28EZPaa3SlH15aMdWCL
	 7UUDTS902JqrQjrr/Ea3apZVzC2QBb3zBI5Q1uJMdQLwH0LH4lzNyej/bAQh9q65kC0XJ
	 GqMq7rNGkFrv4b6pgx5S0zCteNpGyxDEQrmfqGPsbjvBQr/rPHZgniLnk8oNGAY6ggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
	b=qt62fTvncnRJFDOJSb5ThBpRvrQNGbJ9eXYUIEDxt4AqYleY+m6+/Bll4Ht+H7fxEfXN
	 mmFczCox9oeRyRbRqTkdd62PwRlOHz1sZocWT6W/zMr+ZcgKAPbYZk3TjerlNDNRz+Y6a
	 sH7C6gdrGJZh1oFcFNuNQjR8TaTCn9/NVzbT34ogeByMWWxdvJwsxE3uLMiVfD03GM1fL
	 IHCeIlKgmy718QuGGtb5qqJHtOw1Xw/w6zJ4lDlELb4FkELmHHRJA/PnExyGvnZPa8wQL
	 UD+8Cppa+5Er9mJ5Etc6wjgjiIq5lHJR59fTefuKn80fQhNAXpmTbsQNeJHllGmfLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD1E606A337
	for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD1E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=laceGLcx
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso1252941a12.2
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 13:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975008; x=1798579808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=laceGLcxqcHiZbN6RBUxbOXBlBN42qqHXZqS6iBBtA03cvm5sIIX3hV/B0SLoYTMgH
         /PBxyWZ8NOwpJTugwYKWDo1PBuAnjl4MYd3zrrk8/meFOTx4Dis0gQE8Ho9oi+dgqufF
         OCQEnC2P/0D8KOtymg8ImepSkcRkyoy16MEUhsv28Zww0EFpm8ejgv0SKQdNTwhpW7Ug
         vEuX20ftuscpvpKlg8C/lBqIPUdxS/AkEoedXB49Qr+PABv8sedk5XIi3VUfH6oROelK
         XL6GkKJXOsmXyST7px19/eVqdrzdGc7LnKN6/FIoUxOpOEv21Y7XpedTlViI+8BAgXjs
         Rbbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975008; x=1798579808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHOoTfyuss2YU05vdHyem8JJSkNVUSY1JWNnAv9962s=;
        b=a44gkUjwQusvnEhDsepjP5eMAbqffUHQKF6g5SCXHrzHobs7uM/pBI1EwchEPU3OGN
         i5/4ZiGKtOME+gh7t7a3dKkplob3jRmBtAkvuWQ0/d8R93uDQL5hEsQ/05HMF2qItknG
         8olfbFjCipXCJtwptuCSw6MOGvodGxsxJfJzyDmd21cSdy/kWWr0s+XFKrM7LSY5hlYc
         mCbZTLpATE6WnzTiJ20E2nD/xWvDxsJasUjuSDGnb1FLAN1xD3BR7sSgVnc2R9n44QAw
         O/8kKBTkYEwxgwJoOUHMUcPTpKe7xMMcoAYOOurUFbTt8S0ta948bVhFmpvGPIHSd+02
         foQg==
X-Forwarded-Encrypted: i=1; AL+hErGYOBzCbzPIdaEWV6K+igY72xo3MvrgDdiuw1FbO39qnXgmE0blPR4H7hsPiGV8jy0wMaLfEf3v7hU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvv/E1jpeacQH166UNUdVmB0WF+1xV3/wJDJvB8LVAagOLJkmv
	ytEgz1WUh+Iyun6H75y8OotD7Kbh4GACC5HDZaG14/qFVMzoEJIfNmB9erxJ3ODXUQ==
X-Gm-Gg: AZFdTZcR+wGsHM2+jZ3D/kJcogzL0BNF3+17+LpcrhP2gzZ1bW2b+FxF+NfSMP7Yx6y
	DrPWr/ZD/vCtZqsC45eG77SQrLP2cEGhxwocttXnIani7AmZ2Pf6kb4s6YNK77kznU6CjMCXUJe
	v8OfScaX0QPK5jwzQBjnB/Yj6XAmTCcH1MqGZKTNnxwvNVEnSrcK4FiXgSAZ54Fk3xQu7VBkdZr
	KYF56kFAdbTPc4b0INrvTHgD3iEL2G1FqktS/TM9kyyQLLiT7jvZ2H6BREXrF1YJVEKwCDvWPJI
	WL1wYN+vfa65C69PxM93XSevwXVJtcEzmWPP+HE9+SKBlY5eAYkabX+/cYXTmfkL8unWH3ukLAO
	XlDmsWEoT9GieLd3eJXfuGivZXDLmdme+4K7djexyKK6ricgOJVGj/qmYx6Ud1Hwbrxg6nsYhlN
	MY1XI7LXQx3MPcCB4U6iFMr3L2wGgf9uOtcxyAwrDxj3dlKEcqOCXrGax1HGx2H4vwoeAfwiMkT
	sewCNszS0tnqYp9Eqo2d8Sz1MBYVhaPH3wND7shwxiN5aHuduHImwjV8UW8qgDUvfnXxguyOr02
	g+7HndFGawGd0u7Kh+uslaAoUXCL01nuy+nul8TrnsT/kKZn6+UoScg3N1QVfO7L12qrBO8/Snt
	dXJDDMcFqVaI8qXJx9KjMdOm2E7wEGQHZKtQw23NDd7o5zAPCghbr8oM2Lu+OciR0ergJbydspm
	h2eYlLsUsFDPrzFvbjzuQJGDyTD+nzUtj1eQ7UC9qmGkLpGHVp8EwyyHixA9f/b7m1T59NwOytY
	jWwqvd/fBv8C+nxmfm2pPBN88PDTOCB0EYK9po2IdRKvHTaS66o2yLbxWCw2oLIA1vCInGLVKjQ
	05JkoegXSha3rjfgnD4GlHQpQHZwyg3dRXxqzqikL4AJL8Am/tPO
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1877054a12.18.1797975008479;
        Tue, 22 Dec 2026 13:30:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
Date: Tue, 22 Dec 2026 22:30:00 +0100
Message-ID: <20261222213001.1600696-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The binding names the USB3 PHY PIPE inputs usb0_pipe and usb1_pipe. Use
those names as fw_name, so that GCC resolves the clocks through its DT
references.

No device tree passes these clocks under the old names. Keep the global
names as fallback for device trees without the optional inputs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/clk/qcom/gcc-ipq8074.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq8074.c b/drivers/clk/qcom/gcc-ipq8074.c
index 68c080d49154f..d8f3c87b2a80f 100644
--- a/drivers/clk/qcom/gcc-ipq8074.c
+++ b/drivers/clk/qcom/gcc-ipq8074.c
@@ -929,7 +929,7 @@ static struct clk_rcg2 usb0_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_0_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_0_cc_pipe_clk", .name = "usb3phy_0_cc_pipe_clk" },
+	{ .fw_name = "usb0_pipe", .name = "usb3phy_0_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
@@ -997,7 +997,7 @@ static struct clk_rcg2 usb1_mock_utmi_clk_src = {
 };
 
 static const struct clk_parent_data gcc_usb3phy_1_cc_pipe_clk_xo[] = {
-	{ .fw_name = "usb3phy_1_cc_pipe_clk", .name = "usb3phy_1_cc_pipe_clk" },
+	{ .fw_name = "usb1_pipe", .name = "usb3phy_1_cc_pipe_clk" },
 	{ .fw_name = "xo", .name = "xo" },
 };
 
-- 
2.53.0

