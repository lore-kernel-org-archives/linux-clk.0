Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447125;
	b=bF533zulVsyIJucl4NI8UgSf7aF67aK9UY7UVafJpyN7Fe1N8MAj8ICBsFuTvRVNfVHU
	 FxCd8NcHN6G6eQj8lzieiowHo+G/n0gXWrbIoZ9Rlvf1LlE8Matr5mURc6OlLvPdERxHA
	 IXzz/QeSnCHduFK9OMVwt+HwVbqKv0Gvi65EduKrkwIvZzs9vKCXb03nlEdOGdhQXnVR2
	 IDSpiUaTNr5gPsWJ8SMx293pdjlOLuWW0DVOz9QhKgranK3kC/PaLbtEcMAUvy3kA4sLO
	 OlxYgXIK0xoXvEoDaEi2g0BGuEsRNBCMzuQaHRyvBue1s+x7sM+3/gpf+DblQWsYrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
	b=LC4Llhgt/QCMtcGLL7BEhyIBFyTcnWmd+340hX9Fi42BZe8NnVqdbEgwayd5ovjVHYyX
	 P1jS+HWh4zMBeEYuw1a4js9oAx91CJ06tG4s+YCxGAop9HT5GAE2AKxo0s9BS8rsROz0i
	 EvSEiPOcdgyZVcRZzGNVZGwOTw0XWcHUcmm1E7ejMox+2o48uWTNjKbYXd086yPfiWMhZ
	 C/O4CWWTQ4VnGHVTMCwXzfJdPda0Pj5OWpnLdvTqbMMKOK7RzIYOXNcqzW0wAS848emg9
	 ffYI5Zrw2EufvHBT2NfCkZWHsGTemCM0Rdno5YB3fRMrzpVCMckU7oR/xam4VsbgpxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D814B606A324
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 18:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D814B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKZlCxBj
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1202608a91.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=PKZlCxBj7fik6SBBKvduO7WbUmmOnNFZHriw1BQOURC5SBq7D/RUAvz2xtw+ZuZi8X
         f48eOjSVew1rxUtF4J4I+e3Y4QxeF3HdexNV5Byo4S4hpnZ1YlRVNSlLr4sUIbDdei7F
         3iQQW+poO4zLIh+He4Cz30jJRUo4B/UzJn/KTb0RUaG5fgLVn3q68K4shkZtJo3Wl/ks
         rTQUNB0KEKhAdn3oS55hGdWWRvdRuVr0ZhWDMvSttCnNd7b8jJPNGMlDoidiRkRvl5fh
         T9MqNveDJ5mNQld/EUrh5bCy20YsJ22oMIqgawEC9/AyhqsN1/LA5dNyeZHUYOlqzeWQ
         3S2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=ssfOgNGg7b5DFLznn5HVOOcK2RwzcWvB94Fvub+WLgtBKLcfDiBICayEb+fpnqifKY
         lGOHtUbvbABscoxeYQYVDFyl+llHCF2oj4DponLhg3NN8hziNO4TfevhTm1fZYLyiVMN
         b1Op3Gbn7mbLkkhPL8m2Lrp00J9QNYH2yxvB0gr66pDg+IryGhAJeB8uDLYOUgHOJHXM
         7Z4gLXZIkhcK/TZqMvua2jovdeNvMryyRkhK1AzBMEHae/KE62GZywPGeZyxD69+f40v
         M6HpwSn0Z7SMcePqAKHIKRYwCC9uK/mQAwE70Y76bE4RvbavmiACb5m774TIdjEusBHI
         ivxQ==
X-Forwarded-Encrypted: i=1; AL+hErEXTFxyEb7HxrACiDq54nZQVus2XVzs5cqCE17zNr3ryaxcWtraI/LniTLE8slcasbeNBKLy9ulqZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsViy00ifhLyvBQcx7R7h/cH5fCPaQTU1z3E1IeHs2lqNqoIlo
	2Hs3WIG7crhFIZBF/6wYO+n/TWK+tPPkgSJWSANcsIBYOlkXCM0IUCDk
X-Gm-Gg: AZFdTZfBKHxntDbMcPjQ2bw/pPzpfWrNONMBFzr6Sghm7d8q9GVFvte+HQKFF+c7wol
	1dMQSIF2Qgd1vfvmNr4/yw9OQkgKDMGwMxUv+WHCz9gSn7cCowysZgMFOY9hr+jil5CEeDAyU2e
	Qys575IxpeMBfJFjawENLuMPv+t/QY4iCDSSv3FNHnRnDH0TymsuDEU3CNKLyuHV2wan2FLFbNj
	AMiYHqrkM4Kd3keLwCVL5aPNwsZEcgn9vQDacdWhPiS8ZJPKlgaCHPPZ8J6scB4HfLLpFr1QQep
	FY2dnWRlFtIcK2AaqyzNE8acftaGUa9uPCFvo1QeqN3YEDSV9dcA9YbWVPLSVO9Vj6e9gq7Ojkl
	+cpJeXgwtHp9HPDId84JUljf9G8axCsK2ffDDWht+AkiFadNDoz2Zph2oaAu3kWke6GpnxPOsx9
	xgO6huyd17FcnMTvgliC+oifo+eQi58pzUj51RZJEhU2KVZZwwz8chIM258HNnBNziNF34laaVq
	qn0yo2ze7Vt3XJTBqldpAOXIYeoJEu/PhevPwJS8syTMNoiqM911NY7f+yVkm8mNIaspiqoytQ0
	DPIvnReF2MEoHp/JoBtxtbloOyhOZVwBqI7UDVQ4WDteDD516qSD0BfYhUB4OnBltE21Lb6qiDa
	TIbsco9k1fMU3Yy0CVJ9PDj7c
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: 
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

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)
