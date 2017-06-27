<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:saxon="http://icl.com/saxon" extension-element-prefixes="saxon">
<xsl:output method="xml" saxon:indent-spaces="2" indent="yes"/>
<xsl:strip-space elements="*"/>

<xsl:template match="python">
<xsl:copy>
 <xsl:attribute name="version"><xsl:value-of select="@version"/></xsl:attribute>
 <xsl:apply-templates>
  <xsl:sort/>
 </xsl:apply-templates>
</xsl:copy>
</xsl:template>

<xsl:template match="keyword">
 <xsl:copy-of select="."/>
</xsl:template>

</xsl:stylesheet>
