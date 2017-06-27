<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns="urn:wyeast-net:scandanavia"
 xmlns:sc="http://www.wyeast.net/scand"
 xmlns:t="http://www.wyeast.net/temp">
<xsl:output method="xml" indent="yes" encoding="ISO-8859-1"/>
<xsl:namespace-alias stylesheet-prefix="t" result-prefix="xsl"/>

<xsl:template match="europe">
 <t:stylesheet version="1.0">
 <t:output method="xml" indent="yes" encoding="ISO-8859-1"/>
 <t:namespace-alias stylesheet-prefix="sc" result-prefix="#default"/>
 <xsl:text>&#10;&#10;</xsl:text>
 <t:template match="{name()}">
  <t:apply-templates select="scandinavia"/> 
 </t:template>
 <xsl:text>&#10;</xsl:text>

 <xsl:apply-templates select="scandinavia"/>

 <xsl:apply-templates select="scandinavia/state[1]"/>

 <xsl:text>&#10;</xsl:text>

 </t:stylesheet>

</xsl:template>

<xsl:template match="scandinavia">
<xsl:text>&#10;</xsl:text>
 <t:template match="{name()}">
  <sc:scandinavia>
   <t:apply-templates select="state"> 
    <t:sort/>
   </t:apply-templates>
  </sc:scandinavia>
 </t:template>
<xsl:text>&#10;</xsl:text>
</xsl:template>

<xsl:template match="state">
<xsl:text>&#10;</xsl:text>
 <t:template match="{name()}">
  <sc:country>
   <t:value-of select="."/>
  </sc:country>
 </t:template>
<xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
