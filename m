Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976229;
	b=zIzmC/G9s/fDW2sD/jwOUQSpMlx3rs6nCohBzH3IWr4qQhTz34KOM6YeGE6sFnzzM+pa
	 tXXpWSyx2G5Eov4hQpAwI4OrCFltx6MEQDpifd2UjTwpHp9eER98R6jZqEem7t29z0Ux+
	 QWbaI9dFRZ1jLGqT6jvJ5hUC2eBVNivRddm9Y9Q3YVVcE9P0LENWfis0aCguqp13xdhRe
	 jbaJM8JNn7KM3muNjMcast71gbN6lXF8ACgdBSiEmXwWmCWykJiUzrhwiNOaGMBuSofBl
	 TbRbExHjzMIqOo9hOYED2YkOhT2qgxgB0k3G5AAJUqdyqht6LRgQ/iz6gUinmauTxsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976229;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=gKJmSXvGed3Zl4dHRYy5C6vMy9Ln5vWgDGVZcUNoxsI=;
	b=FOvmDfmKR32wtTchGC1DqoInT6wr0zS6jlsZSj5KLgQZWjayzjHFtW6SJy0bgBqROTFb
	 U+G8lHRneIbkOXfRO80qOdOrGDuLQbjnrp4dtCkdhTkZzAtMpyw5cIuq4bbLemPEXPboj
	 CvSaWNstENaa/CXlaWKdcqiv8AYajl+bXhIlbaxx4uUb47TD8hfBR9okA9I5WAsCO1XPG
	 areOqCPiPfqC6upGS//w39yIGs/xeKt2W3VOm/Y0cFj4cG+6UPE4YUAoeTThTtyyN5qqz
	 jknPCc7km3u9pgV0zeEFGhE70cyj2PMytNOhRZrkVM2zERWwo5sjAjghi8Hd+HZWboQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="M6oI/JrY";
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YnONJz1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAB9606A31A;
	Fri, 11 Dec 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=M6oI/JrY;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YnONJz1T
ARC-Seal: i=1; a=rsa-sha256; t=1796976212; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=cX16H47Dyg63TjrGbeuHgIvyaWV2iMuwE7z4aMPUC6LY+l2+52Qu9DQDoR+y0Bvy5z
    JhUxWIq/XVFonrTfh0zo+H2y1l9nqZxq0m5Vq2lCH1wRAx3HD/JPY/lYgKYlfPp0kkrs
    qmIHdUBW6VGkDocFDx9syj62IoWWeh3KmDauKarLT97J+KVPZHAE5tYkdXDyTRnNd4d3
    1WBlZSRSHBpddG+R2SQcTt6XgWzhqdq4cupaGkNm2uax46hQa4pWR+OaHAVbz02KkmFj
    OwcAD4qBvSCPzQaQENCftv5ic+vEjjk4Otj/pOrfbVn6idE199PL0y+Et7ERkDDZlEjO
    cNFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=gKJmSXvGed3Zl4dHRYy5C6vMy9Ln5vWgDGVZcUNoxsI=;
    b=lmLsbOcGHcw99PPCR22TgWOBZD9BJFVXm5R9JbXE7nLc90usQ4IoWyj2j5AynYPZ4i
    b9OCcAGIRE9UneqYgqhhDbaTyqOrEuz+/0vzuxdnEewn0/0ZbgELNSV2Z+bkes7xU/Yl
    zK2c9NCn/0JyuZuPLqV4bH5HfPCu839QA5Ht9SnWbb+S8V+7sqeKBdHzSOfhXi2297Uw
    Ekme+ZsCy9CGLY7emkr5erLZ6aygo7bhpl2y2wHbYmpnZ1OrxSHXEfNGjVCQUXtkEGTF
    1DPi2TF1ep4ojNPOC5BscbfEmGmrLcRnUYmhvi6GtkdqPiVk+Rd8BB9YkJGQ9xPWOyJz
    DayA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=gKJmSXvGed3Zl4dHRYy5C6vMy9Ln5vWgDGVZcUNoxsI=;
    b=M6oI/JrYT1HlhHNCLYSYxnh1WC8mFEsnkmWhFvEbR9g1SpAmcEUMBnzTyE+FzPwe4m
    aBqypoupd5o9SHQR+9J1xmMSTftwmDNFNLCPxgccbz3Kj1PQF84m2gKGBUoAjRryJ/KM
    xkF5QJ7m+jxt0kF/egzN/CiE+5aYqVn1eVRZJVVohpvEzFyNQQV49l3xzvLE4z+Dm1Mx
    7m2ZyLPzNjz6EaeXBaDzt4Zw6S6AG04zMNGMSt6UYetJfRu77fwC3pZM7QeS6iPtmhgk
    u7vN035P7s45+kmJ2VOR3O4/+6gN/VqBHgNiJAQ9owlipSmywC2e1zTbkhLT+z+DWfog
    v1Og==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=gKJmSXvGed3Zl4dHRYy5C6vMy9Ln5vWgDGVZcUNoxsI=;
    b=YnONJz1Tj1f1QYCGI30iS1nc2sPNB0QKNczumYpG0GmAmJ0rUHwcDtde5wqX1DSi52
    UkykuIj72FNdIsReYoAg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BB83VG3u
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 09:03:31 +0100 (CET)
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
Subject: [PATCH v2 0/4] dt-bindings: clock: Add Ingenic CGU support
Date: Fri, 11 Dec 2026 09:03:26 +0100
Message-ID: <cover.1796976210.git.hns@goldelico.com>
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

PATCH V2 2026-12-11 09:03:29:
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

Changes in V2:
- X2600: Rename the PDMA clock ID to DMAC0 for consistent naming of
  both DMA controllers, removing the C99 comment (Sashiko).
- JZ4730: describe the optional external USB clock, remove internally
  derived clock inputs and order the IDs by parent dependency (Sashiko).
- Limit the common clock input count to three.

V1 of this bindings series:
https://lore.kernel.org/r/cover.1796750490.git.hns@goldelico.com

Previous series cover letter:
https://lore.kernel.org/r/cover.1792955907.git.hns@goldelico.com

H. Nikolaus Schaller (4):
  dt-bindings: clock: Add X1600 CGU support
  dt-bindings: clock: Add X2000 CGU support
  dt-bindings: clock: Add X2600 CGU support
  dt-bindings: clock: Add JZ4730 CGU support

 .../bindings/clock/ingenic,cgu.yaml           | 94 ++++++++++++++++--
 .../dt-bindings/clock/ingenic,jz4730-cgu.h    | 50 ++++++++++
 include/dt-bindings/clock/ingenic,x1600-cgu.h | 71 ++++++++++++++
 include/dt-bindings/clock/ingenic,x2000-cgu.h | 90 +++++++++++++++++
 include/dt-bindings/clock/ingenic,x2600-cgu.h | 96 +++++++++++++++++++
 5 files changed, 393 insertions(+), 8 deletions(-)
 create mode 100644 include/dt-bindings/clock/ingenic,jz4730-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x1600-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x2000-cgu.h
 create mode 100644 include/dt-bindings/clock/ingenic,x2600-cgu.h

-- 
2.56.0

