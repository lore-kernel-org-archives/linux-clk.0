Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161118;
	b=fFKdOta3esSmGIbyDTLDQjZz9HZjM/zU0U+/68igQBANbjYDaQG+nVZq4YIqjySEbR6d
	 0BQb0mr9AoGlR7issbwVRpsxcV4i8/mOZCrmWo4Z5t+YETnyeemsUAv/GKfxzGqsJSR9i
	 tPYlOyk9aG/b4I8i02tMFf5FujCbi45AczuTn6q7rrDqmQItDtdfihbuvoffXeIMPyAUu
	 zXWHYBi5Ex6bCVOxZ/X7TsTHVzvyBGe1dDtT+JrPLuSvyp+EqwJqsW10yesyCKAccfOCC
	 4+tbXdHEYB33ZNTC40HrZroMbHJPu50vWj0pGyxn6HrcvfH+PX3vvMhd/AaXvGQXuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161118;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
	b=Ko0bwATZUAEu/gbuIop1IjIDJHwfXkyBG/TfMyD/4VI8+LrWA0oGDo+L+4i5kkVFyUPf
	 t5Fkgu5fNs/gZp3m6t4EuBNxH6dNGVVKXU24ekBdtRqifmHl108a8S7oJWQdSjdrUmV30
	 cb6ajo+dvbhJlhzfDQYYWG8jsFzQz1nr4YZfrcXfLntCPVcUeyFU4pNXw6kqohfWtXvi7
	 1fEs8E7psXnI1GjhTnOO+fwP0y0xV8SkkLgMH8dYEHjsT62DBUvqw6aZxbKFFW9N5AbkM
	 92/bymwDCPBHUnCCmQXCjQBCyyjSkdlhvsbvLvFQsk0YQpa4F+0l4OeyAvc/IbPUGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3EB60A261B
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3EB60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1298345f8f.3
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=IJmhwBl0gQXj0hjFhJn44u2afa8eK3BnqV2ijXbplPdPFNC10mEInhm+RuURprYTVV
         sSBGpdU4kXe+UR5aB3E63196GYLBPkJ63Y3bZ9cDsu636OdCrwMrLlm9oMYp+XM7sZip
         QZEZWgQvjdumbfvb7xJJbkqK4udbDtYwg0EH5sZEO1CrDkzQoJQJ6K/mkZZKhfDE6AMc
         dQHWJzFckZQ18rrcQUWPmUq4v4ruh5A7zUqFmxmUt55ZszX5oiECZQEquTKOK8wD6lmA
         fp15wqsoDh8WETLPJBnO2LmONn7nwpvck46ejxBDbfxmdyWaVNLuQZ8Qo2Goh3PV7GvM
         VtJw==
X-Forwarded-Encrypted: i=1; AL+hErE5U/ueACyFpUXrj6qqqF4FRzgKfsh+9jho4RO5eCrrLy5s8WGPOALZFNFOLNZcowGZxtLJ00oZHv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYlMSz5K3tN8yuAjHMC1RHk+9x+zQAcpvPIZQEmqsMCFKJ42VQ
	Cl4oG7PrgqelgbxqOq/DJQQadoCtUaisK/E/Q8852CQ4+j1h5pSvQXhb
X-Gm-Gg: AZFdTZf7W1d3AlqfzhRITwAActJ5aETXvc3S5Jnk3yOehWlZD+WjbUPvFYEdw5vzD+t
	7cToz9s3FMOyKxE+yj4VxCWqSfO3fVZnfmmt3wwMAxtKg0UflD9KMCe92gMXtrUhvA8eTG7lOdl
	KDe4wvVJIR5ywoPO34NO3XtgvRU21wQUer+mIe3ErB9TCw/tfiSN3pIHW3zlckrxrBDpNERMr7S
	mbf4hnyYwavyOwPxiRJ7+3Kn1srkmPzPAQipOAxLZ1aT5+nNeDzvJ3WcXt2swUcK+CGEYsri2eB
	j+px1F8SajWbxzvPOKdgiB0P0/a6/n6WGIOwQouDrhOJ+JBNnCW6vdnoaWdSzBi2Oha9d0r9ElP
	H8tv5jrDPJI23DhWzbmC2goQ1CcZ+PIwWbLurzJMZJtvKIo8eCPIeJ02peShhno6oIJA1ez+9Ba
	BXwB6QZqF1Me/N93MRg1HmiN+5qUTlw5mJAXqz3sZGH+SdANy0Avxw2e8NkGblUj2G8bRE6zSJy
	sJpYMWrqYZqB8y/xIUTySbFcn+wNM5+IA+ywQwCEuAIpdRn+cp9RdLT4NhcW96RlBVjBkVeSdJU
	mnzamnrkit/RuTN/neCI7rPl4gFWfUrLGNmdMYTJRg+sMH6HwTr0AW5BIU/w0r2Q776/jnAgc63
	l+TyVz4qods9bKSQvqUC3aKuQ
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

