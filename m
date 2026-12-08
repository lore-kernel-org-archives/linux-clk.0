Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750516;
	b=ViApaTSPjOC1rdOxrUjTW3+X80YraBVwk00xiLH/u0B4io7DASkFQwHXKkkPZiVG1RrP
	 ayShMMvTDVIMGvkrcXYg7YsMiD458Bnitoy5KiuvY1WGFc+H1vJ1UYJ+b8LfBl18m9OT7
	 q4tC600Zf+Ocbw6HGLF0zN6F6bSTQjfkFIYZrEz2em+v7SZNnNSg0jCBVt5fHhQuF5mY1
	 EVqS9k3IznSJwxa8MKYFwm5Nj0lkZ7bWu4eKw8kFkkkgNuzT7c4fOIVud1QSgNYLExGso
	 mSNdnD9fe5LaVfYrM5EebtQA8P++bBxELo0Lhq06S/j/JdBSy4bS64Bb7Dn8IJxxg8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750516;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=4OtXQGfqRw4rJle79hmm5c9/rL3Lmtu3K26W7pXf/gE=;
	b=Iwn3ZYbswv75m4q607Vnpm6rCwwBSFVTm44+27XA6aFo86S2c/l6bPU1t6ak2Ad2PTCt
	 aBJxLjm4maOe0BqyTdpBAV4QryGkzmJ9nVW9VadVzyp9sdGE5T/su9kqC06NVdvDEvGW6
	 ahHyNiCTqqDJySPII4ZYUjV4R6LF7nGr3x7E7qZ3ZKMmf5CYmRJRgOJikAFahabHQrLqb
	 Gf4JKCWqav3A/22Qhc8LXC7kuLPt/87yryv0xfmwLDq4pfVqAiLPIxbp9RqOMhVaOx4SY
	 jVRwabaBHLhPmG7sqyol/BTpNNAIO4a7ymJ24RRA4Msjyqgqh3jRAAV8+PxfCVdx8Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XYq3FVK7;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=BME3IW0k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD3B606A330;
	Tue,  8 Dec 2026 17:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD3B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XYq3FVK7;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=BME3IW0k
ARC-Seal: i=1; a=rsa-sha256; t=1796750495; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bynwekY/cM0sK6WyXLN6p3L8gQkx2MumHRqSoFyTtTZ/pBsXW/HJFJuiLx5aE6jzVZ
    WgaXWYd8+cWD3bveBXLnQGHZRsBsKaIplnaL1M4yY8hlq2ZUXAs6nF/QALsA6Ad+Gi/n
    ILe0WlNU4w8Kr8lzNY4I73jz1QuQQGWZT0kqJ/22ZzzCsYTLRpP6u1ZZgFRx6hI3aLRP
    ob7rtlVCbtMVtCk0bFb1OMxP1BTQRjVFJB1EopkVOUb+eBk1910UjQF5558sg02q8h0J
    I5JENCR7T/pG8D4cviikJrNb3q6SxsoY0ec65vI2vcVAUlFCOh1TxRnTiPzQXT6/sWRm
    /2rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750495;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=4OtXQGfqRw4rJle79hmm5c9/rL3Lmtu3K26W7pXf/gE=;
    b=DaOt4KvsRp5zSF8V25iiXSjbR3Zj7X4MrN8lQeKtgaHPcLmqEMTZRnlkci2HHv2l7m
    UAyrUVAQDwmicOQ7yIUuQVhnvqieviOv2bxkPoHbBLPlGiJb8yZ8r2TFsLviuZNUmyP9
    eXjC7eXx5HSl6YdcCH3cnKDuTwlzXSKiGJJTEJ0iIDzu1L37t70AX71qGFxm8AZKWHd5
    IQUSWMepN2iahvvszm7f+sNEQL5K8vJDon/Zhs4H09hcVMVOoPdJKfaj5RVoR2Ioc5yH
    BzO/XAEztpJytM/l04ZzbUf8Y1hKAgOGFchlBJJ3CKhqUjfHGeTcBYrW7xMKtfsbMXG9
    wNvw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750495;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=4OtXQGfqRw4rJle79hmm5c9/rL3Lmtu3K26W7pXf/gE=;
    b=XYq3FVK7fmCtooQ46Vsm9GweJJCGwzf1uhRBHMyWQnJofiitEPaHHLyRV016bUJRvt
    YIlohdWxUYfA9oX/D/NoBsTBPSrRt9FZWm3bV+2l48v2tsSiKAeoXDkp1RQeFpmPeAov
    dUdQ4u/Zgrv2oSUUUdj/fl+lvGbFdJ8+HYSrBOFk9vYllB6BHaYVhy8OzzEF9HX/vAWq
    XI6sN+Rei91JWL10x2QgjGpyysJowzLIqQMzFKeWV/9zVcAPVjvMOEESfwHS5rVPDQCf
    d9YJ7nVWxNKQiuz8G/qYVIe/35U1txuthvbjhJWWV7037ik2+Vf2PFa8Tr2Aj12zEfJH
    UgvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796750495;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=4OtXQGfqRw4rJle79hmm5c9/rL3Lmtu3K26W7pXf/gE=;
    b=BME3IW0k0CZ7L8pX6YIjuWVPHaqnm05dOXfJOQ2rxS0SXkVJsKov6sRqOZRXhOb+a3
    TpzWtiVBbL+TBKQqLTAA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8HLZ4Du
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 18:21:35 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH 0/4] dt-bindings: clock: Add Ingenic CGU support
Date: Tue,  8 Dec 2026 18:21:28 +0100
Message-ID: <cover.1796750490.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset="us-ascii"

PATCH V1 2026-12-08 18:21:30:
On 25 October 2026, the series "clk / clocksource: Add Ingenic
X1600 SoC support" introduced the X1600 CGU bindings and driver
support together. Its first patch contained the binding schema
changes and clock identifiers.

This new, standalone bindings series incorporates the review
feedback on that patch and extends the common Ingenic CGU
binding to cover the X2000, X2600 and JZ4730 as well.

The clock bindings and clock identifiers have been reviewed
against the respective Ingenic SoC programming manuals to ensure
that the clock topology and naming reflect the documented hardware.

Each patch documents the compatible string and input clocks
for one SoC and adds its clock identifier header. The driver
changes will follow in separate series.

The updated schema has been checked with dt_binding_check.

Previous series cover letter:
https://lore.kernel.org/r/cover.1792955907.git.hns@goldelico.com

H. Nikolaus Schaller (4):
  dt-bindings: clock: Add X1600 CGU support
  dt-bindings: clock: Add X2000 CGU support
  dt-bindings: clock: Add X2600 CGU support
  dt-bindings: clock: Add JZ4730 CGU support

 .../bindings/clock/ingenic,cgu.yaml           | 96 +++++++++++++++++--
 .../dt-bindings/clock/ingenic,jz4730-cgu.h    | 49 ++++++++++
 include/dt-bindings/clock/ingenic,x1600-cgu.h | 71 ++++++++++++++
 include/dt-bindings/clock/ingenic,x2000-cgu.h | 90 +++++++++++++++++
 include/dt-bindings/clock/ingenic,x2600-cgu.h | 96 +++++++++++++++++++
 5 files changed, 394 insertions(+), 8 deletions(-)
 create mode 100644 include/dt-bindings/clock/ingenic,jz4730-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x1600-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x2000-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x2600-cgu.h

-- 
2.56.0

