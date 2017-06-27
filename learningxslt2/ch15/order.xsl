<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:date="http://exslt.org/dates-and-times" xmlns:math="http://exslt.org/math">
<xsl:output method="xml" indent="yes" encoding="ISO-8859-1"/>
<xsl:strip-space elements="*"/>

<xsl:template match="order">
 <xsl:copy>
  <xsl:attribute name="id"><xsl:value-of select="@id"/></xsl:attribute>
  <date><xsl:value-of select="date:date()"/></date>
  <time><xsl:value-of select="date:time()"/></time>
  <xsl:copy-of select="product|package|weight|quantity"/>
  <price cur="{price/@cur}"><xsl:value-of select="math:lowest(price/*)"/></price>
  <total><xsl:value-of select="format-number(math:lowest(price/*)*quantity,'#,###.00')"/></total>
  <xsl:copy-of select="ship"/>
 </xsl:copy>
</xsl:template> 

</xsl:stylesheet>
