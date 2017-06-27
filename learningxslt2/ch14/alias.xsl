<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns="urn:wyeast-net:scandinavia"
 xmlns:sc="http://www.wyeast.net/scand">
<xsl:output method="xml" indent="yes" encoding="ISO-8859-1"/>
<xsl:namespace-alias stylesheet-prefix="sc" result-prefix="#default"/>

<xsl:template match="europe">
 <xsl:apply-templates select="scandinavia"/>
</xsl:template>

<xsl:template match="scandinavia">
 <sc:scandinavia>
  <xsl:apply-templates select="state">
   <xsl:sort/>
  </xsl:apply-templates>
 </sc:scandinavia>
</xsl:template>

<xsl:template match="state">
 <sc:country><xsl:value-of select="."/></sc:country>
</xsl:template>

</xsl:stylesheet>
