<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:template match="/">
  <county state="{state/@name}">
   <xsl:apply-templates select="state"/>
  </county>
 </xsl:template>

 <xsl:template match="state">
  <xsl:apply-templates select="county"/>
 </xsl:template>

 <xsl:template match="county[starts-with(.,'K')]" priority="2">
  <first-match><xsl:apply-templates/></first-match>
 </xsl:template>

 <xsl:template match="county[2]" priority="1">
  <last-match><xsl:apply-templates/></last-match>
 </xsl:template>

 <xsl:template match="county">
  <name><xsl:apply-templates/></name>
 </xsl:template>

</xsl:stylesheet>
