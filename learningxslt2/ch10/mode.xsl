<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html"/>

<xsl:template match="us/state">
 <html>
 <head>
 <title>State: <xsl:value-of select="@name"/></title>
 <style type="text/css">
 h1, h2 {font-family: sans-serif;color: blue}
 ul {font-size: 16pt}
 </style>
 </head>
 <body>
 <h1>State: <xsl:value-of select="@name"/></h1>
 <h2>All Counties</h2>
 <ul><xsl:apply-templates select="county" mode="county"/></ul>
 <h2>Largest Cities (by County)</h2>
 <ul><xsl:apply-templates select="county" mode="city"/></ul>
 </body> 
 </html>
</xsl:template>

<xsl:template match="county" mode="county">
 <li><xsl:value-of select="@name"/></li>
</xsl:template>

<xsl:template match="county" mode="city">
 <li>
  <xsl:value-of select="city"/> (<xsl:value-of select="@name"/>)
 </li>
</xsl:template>

</xsl:stylesheet>
