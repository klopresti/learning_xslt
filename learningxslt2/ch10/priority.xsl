<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:template match="/">
  <county state="{state/@name}">
   <xsl:apply-templates select="state"/>
  </county>
 </xsl:template>

 <xsl:template match="state" priority="2">
  <xsl:apply-templates select="county"/>
 </xsl:template>

 <xsl:template match="state" priority="1">
  <xsl:apply-templates select="county[starts-with(.,'K')]"/>
 </xsl:template>

 <xsl:template match="county">
  <name><xsl:apply-templates/></name>
 </xsl:template>

</xsl:stylesheet>
