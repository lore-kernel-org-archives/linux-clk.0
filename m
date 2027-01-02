Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798855595;
	b=WkU1Vkbto1cwhNMblkelLphCU0RzDHzwy3kjLyiF7V9+HnThupIhCIhrQwxPlGI+aFdU
	 YilqZt7bh/Y2CPV6KCVDD07K7nB2mUiMwXCm1EEwg69WvIq4R0K5E4gy71SJMAYIfZkuL
	 B+FQB74hDrz37PUTFiFyekOsmd1JStebg3KxEgy8E5xFS08qQGTIcI4hkPcymkgHS+1LS
	 XvJVR/yxYBG+T4avw1whQNwwhaznHG7hAbyTGT1tBrrWeqspdTLXZhTKfsYD6ZeQ4wPdS
	 igJukpdhBxc5LbqlbWedEblxcKlOz7l/l+8XFNjn9CIsBuvGh74UmIi/mq2aP6JiEqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855595;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=;
	b=f0zPcudzS/IVisu4pVy/Xnv3Q2g7ahwCQ7voQSsFrBlHxMRsn3sXdQS7MgaJdZVQaIkD
	 50gTh9c1pYYDrkNbS+zFMdT26QFkKZQ+ws7xYnvz2NTr3aH4sBBo0C6b5jiSqvwGIIYQC
	 ndYx8KCYTrkyD/VtWpdSAzEQPKO0XZ8v9ksgnMY0SGDYTeoyDX+3BpestbuX0BKMEjL+m
	 bl2ZVRBZ29HqzgTJpVe+BH6zGIDuHGmhrM9QGvLxZGWvI9chkcBQVjetLmedZNvVpAbs1
	 dAiKicvx65Im0rpT7jRU7WAUBQrIoO/WkEQlMTKie0jrFLXexHWh/Yc+l0VTqHVu9Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dK9uIQI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CA3606A68D;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dK9uIQI1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855595;
	b=mDxXDzWWrVTDx4khFvmQaeoffEke89cmiFVlQ9oq1npkYQ02L9Loc4CK8A0qvYO7exPY
	 Ebu+Seiv86CqzOFbFZyy649pMc6yoUA2x6+/oyLsNSU72CH4wMWntvNiHNd1x9+QwzYnq
	 XBTJnzpjXPQPiPAAWFHXxA8HILzYOeF+BnQw/027pnATH0MLaKZ3mHAorAG0GLNOqKMZr
	 O2YS2zGuELGcQxauNiEWy81+HHr22cHwkvoNcbDEKq6M251eBX7GzK8ssghfG91Sk0LK7
	 gagY0RqXi/5nIZljOk3hEjhx9L0OR+6GqZ3M+TNNgyuSqTxph2h6wGC1R4OYduP4ojg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=;
	b=w7aoc8/yGX2irSJR8xU4friHP0ViRr+Vmz/UKlRRluzwUyTjD9bLaeUKbGDmGYxUNRtQ
	 3C8Nfp7vzmL4GY+/FRkZTQoWRDECy17AJUl3dNcIXDGu6ekKPetZdoLrlAgkGgMmq7csw
	 2Qczao+PR1yKAe1JLhVl60O62GO4QUIaMSgJxT1x7PdVD3CppOnK5o8lHQB/MIibyJn82
	 dTGZfeOG6QFnskSe8xn1eSgG3c/ygllkjdFcwlrWVjp1+qekGtixiZMCCrxFZmjE/w6Lb
	 EL7RlHW618WigWTuIqMKMqQVByVMfnreiHHM/5sl0XMKQTH4Pm4p6Yij86g7IObuX4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAC781F000CA;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855595;
	bh=HupR9Ck2Wd672xxEDHSIEpnyYgQj4Ct02M/ADAYwKQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dK9uIQI1Cacz1jdnkavXHPolnK+Kqgt3WFYZnTDTMRdN8QegpciYHrV0Rto53rOVF
	 NhewJmXfN8VqxJ71ZpYDSLEN/uU+Sed3XqrN/xhUp4wMu1UZ1fhSaJS+2TBdQ/FBe4
	 TH0jiatJ2IwGqjogr38QLNfKi1tZuMUG2SMU8o4gQVkB2DPSOw52QFXClpCxY+nGIR
	 u1KDYYyMYgCMUJisKhNlFGgDa8rFZrtrCvEAdqeXE/vSpnjINToLD2c6LjA/ywnGHD
	 32QiwgyNgpQcqWS2v4KmHtpqxKFeCxjFq8Xweh7LcxSdOtvDBgRR8CfqZTt60T63HS
	 Ab0a/BebG6RGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57EC3593C5;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:06:32 +0800
Subject: [PATCH 1/4] dt-bindings: arm: hisilicon: Document Hi3516CV610 SoC
 and DEMB board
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
Message-Id: <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=921;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=idf5kZdoL3SalD9dCApReOQzZEnBCc+XykyyWPtLuAw=;
 b=jSNmTO7TmT0bZKktuCVWAqXv4C51/i0oziGzKYRgphY5ZTYqIRqI++ZWePeHSmJTCqE2gmnDY
 l9cf0Q3H/tmCVsVMBEIpgJ0fGXB36QGbC2GpHRJheQoVGILai1pSplV
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com
Content-Transfer-Encoding: 7bit

From: Liu Yufei <lyf98405@gmail.com>

Document the HiSilicon Hi3516CV610 SoC and Hi3516CV610 DEMB evaluation
board compatibles.

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
 Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml b/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
index 540876322..d1c7e236d 100644
--- a/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
+++ b/Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml
@@ -15,6 +15,11 @@ properties:
 
   compatible:
     oneOf:
+      - description: Hi3516CV610 based boards.
+        items:
+          - const: hisilicon,hi3516cv610-demb
+          - const: hisilicon,hi3516cv610
+
       - description: Hi3660 based boards.
         items:
           - const: hisilicon,hi3660-hikey960

-- 
2.53.0


