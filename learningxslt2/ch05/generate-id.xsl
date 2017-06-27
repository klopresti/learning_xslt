<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>
<xsl:output doctype-system="greeting.dtd"/>

<xsl:template match="greet">
 <xsl:element name="greeting">
  <xsl:apply-templates select="greeting"/>
 </xsl:element>
</xsl:template>

<xsl:template match="greeting">
 <xsl:element name="welcome">
  <xsl:attribute name="xml:lang"><xsl:value-of select="@xml:lang"/></xsl:attribute>
  <xsl:attribute name="id"><xsl:value-of select="generate-id(.)"/></xsl:attribute>
  <xsl:value-of select="current()"/>
 </xsl:element>
</xsl:template>

</xsl:stylesheet>
