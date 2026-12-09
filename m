Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800060;
	b=1pR6tvXUzdWEahavN8vSuj8ECPxM8P/LfDYWukn8CWfzgInAYnJjMpI4/rx002KZwNaT
	 9K4qImCITJe41dzwcngQKlh6zG8vvXtDH7wNmri9ji4S5t7kjHm+2hHovR7cTc9s6kkZj
	 nvJSMwpXIjRiy7JjRtD9NtdzuuVAQgx1W2lITjLAj0/5AW5e8mwCo0BjlVC9SEUt88uef
	 ORR5SNNHjm4RCCICliNit0NUaRFo3bvamracUOAS25lEbBmRuUjbYuS1ihKEMZbnv9S7x
	 1yAXLguukJV6oxPEpnGLje+Dr+jSr4WT52JCySQQLXMEQZZZx3WrPaKQb6+voMfThDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800060;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+WLUB3CV2hylFrAiKJ/P7CJX6nO3xDoXyLI9kZ87wEw=;
	b=y9hGXPZYfvz/cZLne1OXCkpCHojDLLNN5aCkJWpFJaYyyxHYHOCcAgIF+0IWN3qTKuJ8
	 3Ymb9vfjVw9t9hAcc1Bwou8xWG6jjJD9z7yasOvmlm1SAbpR3axUJOqT2+yDGT6Ge+APO
	 kNDZroIHozdc341Y3EEsANYdwstRiHUcNzFoInp+39wagpjU3kFi7RTnRv8YQ1/g0y2Ng
	 ibdjYlY4PO/Rr10L30zJwkARnS97+fgH9lWe9AP+JFOcp/EZljphVEZNkV+Vqxi9TtAFp
	 Kho5+MrXLtxtvG8nSkq/kqfdrnecsq1xKZM52N0DQupeaHOKq5oXcrul0KUrCnMNnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MBe4xUcK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCCA606A31D;
	Wed,  9 Dec 2026 07:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=MBe4xUcK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B976TuD42550407, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796799989; bh=+WLUB3CV2hylFrAiKJ/P7CJX6nO3xDoXyLI9kZ87wEw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=MBe4xUcKbjvhbqriv2FzeG7xDCBHND09WN+UFBtqAe3dy1WgFWAvFpSccXFZNb7um
	 ImA573Blltm55CtT+LOSxU8do/nAEfb3EHQuMqO3cz+wWoH5CTCFdunOk5/WjLbdM6
	 KLsyKRsSr7oA2wXGUW4N8xjbfOWdMXNs1bywYPGfwYQeWCXHyT/Sr4JABftyNzK3Cp
	 +w5b9X8zH9jofYn7sAVyLDhonbJ1/SU8DkHNgB44ZP39CrBRIuNyF3Go2fbP1Zr2Fa
	 PBRy0hE2ohGI/6G/Z7qoNJB+KaQu9odzl9fki+FOwPnAkS61H7cCTBLUEIqwAVITtz
	 Xs5sJporFE3Nw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B976TuD42550407
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:06:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Wed, 9 Dec 2026 15:06:29 +0800
From: =?utf-8?B?WXUtQ2h1biBMaW4gW+ael+elkOWQm10=?= <eleanor.lin@realtek.com>
To: Brian Masney <masneyb@kernel.org>
CC: "sboyd@kernel.org" <sboyd@kernel.org>, "bmasney+clk@redhat.com"
	<bmasney+clk@redhat.com>, "jbrunet+clk@baylibre.com"
	<jbrunet+clk@baylibre.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, =?utf-8?B?RWRnYXIgTGVlIFvmnY7mib/oq61d?=
	<cylee12@realtek.com>, "afaerber@suse.com" <afaerber@suse.com>,
	=?utf-8?B?SnlhbiBDaG91IFvlkajoirflrold?= <jyanchou@realtek.com>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
	"linux-realtek-soc@lists.infradead.org"
	<linux-realtek-soc@lists.infradead.org>,
	=?utf-8?B?SmFtZXMgVGFpIFvmiLTlv5fls7Bd?= <james.tai@realtek.com>,
	=?utf-8?B?Q1lfSHVhbmdb6buD6Ymm5pmPXQ==?= <cy.huang@realtek.com>,
	=?utf-8?B?U3RhbmxleSBDaGFuZ1vmmIzogrLlvrdd?= <stanley_chang@realtek.com>
Subject: RE: [PATCH v17 3/9] clk: realtek: Add support for phase locked loops
 (PLLs)
Thread-Topic: [PATCH v17 3/9] clk: realtek: Add support for phase locked loops
 (PLLs)
Thread-Index: AQHde7yKhBWw7KbUc02nmvb3f2F+R7dR/jkAgAJhipA=
Date: Wed, 9 Dec 2026 07:06:28 +0000
Message-ID: <ed0906dacb35469cbbe2e0557ae6321d@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-4-eleanor.lin@realtek.com>
 <179669780802.76296.2831176455316824454.b4-review@b4>
In-Reply-To: <179669780802.76296.2831176455316824454.b4-review@b4>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SGkgQnJpYW4sDQoNCj4gYGBgDQo+ID4gKw0KPiA+ICsjZGVmaW5lIFRJTUVPVVQgNTAwDQo+ID4g
Kw0KPiA+ICtzdGF0aWMgaW5saW5lIHN0cnVjdCBydGtfY2xrX3JlZ21hcF9wbGwgKnRvX3J0a19j
bGtfcmVnbWFwX3BsbChzdHJ1Y3QNCj4gPiArY2xrX2h3ICpodykgew0KPiA+ICsgICAgIHN0cnVj
dCBydGtfY2xrX3JlZ21hcCAqY2xrciA9IHRvX3J0a19jbGtfcmVnbWFwKGh3KTsNCj4gPiArDQo+
ID4gKyAgICAgcmV0dXJuIGNvbnRhaW5lcl9vZihjbGtyLCBzdHJ1Y3QgcnRrX2Nsa19yZWdtYXBf
cGxsLCBjbGtyKTsgfQ0KPiA+ICsNCj4gPiArc3RhdGljIGludCB3YWl0X2ZyZXFfcmVhZHkoc3Ry
dWN0IHJ0a19jbGtfcmVnbWFwX3BsbCAqY2xrcCkgew0KPiA+ICsgICAgIHUzMiBwb2xsdmFsOw0K
PiA+ICsNCj4gPiArICAgICAvKg0KPiA+ICsgICAgICAqIE9wdGlvbmFsIHJlZ2lzdGVyOiByZXR1
cm4gc3VjY2VzcyBpZiBub3QgcHJvdmlkZWQuDQo+ID4gKyAgICAgICovDQo+ID4gKyAgICAgaWYg
KCFjbGtwLT5mcmVxX3JlYWR5X3JlZykNCj4gPiArICAgICAgICAgICAgIHJldHVybiAwOw0KPiA+
ICsNCj4gPiArICAgICByZXR1cm4gcmVnbWFwX3JlYWRfcG9sbF90aW1lb3V0KGNsa3AtPmNsa3Iu
cmVnbWFwLA0KPiBjbGtwLT5mcmVxX3JlYWR5X3JlZywgcG9sbHZhbCwNCj4gPiArICAgICAgICAg
ICAgIChwb2xsdmFsICYgY2xrcC0+ZnJlcV9yZWFkeV9tYXNrKSA9PQ0KPiA+ICsgY2xrcC0+ZnJl
cV9yZWFkeV92YWwsIDEsIFRJTUVPVVQpOw0KPiANCj4gRG8geW91IGtub3cgaG93IGxvbmcgb24g
YXZlcmFnZSBpdCB0YWtlcyBmb3IgdGhpcyB0byBiZWNvbWUgcmVhZHk/DQoNClRoZSBQTEwgdGFr
ZXMgcm91Z2hseSA2MCB+IDE4MCB1cyB0byBiZWNvbWUgcmVhZHkgYWZ0ZXIgYSByYXRlIGNoYW5n
ZSwNCmRlcGVuZGluZyBtYWlubHkgb24gdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB0aGUgb2xkIGFu
ZCBuZXcgZnJlcXVlbmNpZXMuDQoNCj4gVGltZW91dCBpcyA1MDAgdXNlYywgYW5kIHdha2luZyB1
cCBldmVyeSAxIHVzZWMgc2VlbXMgYSBiaXQgYWdyZXNzaXZlLg0KPiBXb3VsZCAxMCB1c2VjIGZv
ciB0aGUgc2xlZXAgd29yaz8NCg0KWWVzLCB3aWxsIGNoYW5nZSBzbGVlcF91cyBmcm9tIDEgdG8g
MTAuDQoNClsuLi5dDQoNCj4gPiArc3RhdGljIGludCBydGtfY2xrX3JlZ21hcF9wbGxfcHJlcGFy
ZShzdHJ1Y3QgY2xrX2h3ICpodykgew0KPiA+ICsgICAgIHN0cnVjdCBydGtfY2xrX3JlZ21hcF9w
bGwgKmNsa3AgPSB0b19ydGtfY2xrX3JlZ21hcF9wbGwoaHcpOw0KPiA+ICsgICAgIGludCByZXQ7
DQo+ID4gKw0KPiA+ICsgICAgIGlmICghY2xrcC0+c2VxX3Bvd2VyX29uKQ0KPiA+ICsgICAgICAg
ICAgICAgcmV0dXJuIDA7DQo+ID4gKw0KPiA+ICsgICAgIGlmIChpc19wb3dlcl9vbihjbGtwKSkN
Cj4gPiArICAgICAgICAgICAgIHJldHVybiAwOw0KPiA+ICsNCj4gPiArICAgICByZXQgPSByZWdt
YXBfbXVsdGlfcmVnX3dyaXRlKGNsa3AtPmNsa3IucmVnbWFwLA0KPiBjbGtwLT5zZXFfcG93ZXJf
b24sDQo+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjbGtwLT5udW1fc2Vx
X3Bvd2VyX29uKTsNCj4gDQo+IE9uIGEgbGF0ZXIgcGF0Y2gsIEkgbWVudGlvbiB0aGUgMjAwIHVz
ZWMgc2xlZXAgd2hpbGUgaG9sZGluZyBhIHNwaW5sb2NrLg0KPiBZb3Ugc2hvdWxkIGJlIGFibGUg
dG8gbW92ZSB0aGF0IGhlcmUgb3V0c2lkZSB0aGUgcmVnbWFwLg0KDQpBY2suDQoNCj4gDQo+ID4g
KyAgICAgaWYgKHJldCkNCj4gPiArICAgICAgICAgICAgIHJldHVybiByZXQ7DQo+ID4gKw0KPiA+
ICsgICAgIHJldHVybiB3YWl0X2ZyZXFfcmVhZHkoY2xrcCk7DQo+IA0KPiBJZiB0aGlzIHRpbWVz
IG91dCwgdGhlbiB0aGUgUExMIHN0YXlzIHBvd2VyZWQgb24uIFNob3VsZCB0aGUgb2ZmIHBvd2Vy
IHNlcXVlbmNlDQo+IGJlIHJhbj8NCj4gDQoNCkFjay4NCg0KQmVzdCBSZWdhcmRzLA0KWXUtQ2h1
bg0K
