<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>
<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN"/>
<xsl:output doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"/>

 <xsl:template match="member">
   <html xmlns="http://www.w3.org/1999/xhtml">
   <head><title>EU Member States</title>
   <style type="text/css">
   h3 {font-size: 16pt}
   body {font-size: 13pt}</style>
   </head>
   <body>
   <h3>EU Member States</h3>
   <p>There are <xsl:text> </xsl:text>
    <xsl:value-of select="count(state)"/>
   member states, listed starting from the most recent year:</p>
   <ul>
   <xsl:apply-templates select="state">
    <xsl:sort select="@joined" data-type="number" order="descending"/>
   </xsl:apply-templates>
   </ul>
   </body>
   </html>
 </xsl:template>

 <xsl:template match="state">
   <xsl:element name="li" namespace="http://www.w3.org/1999/xhtml">
   <xsl:apply-templates/>
   <xsl:text> (</xsl:text>
   <xsl:value-of select="@joined"/>
   <xsl:text>)</xsl:text>
   </xsl:element>
 </xsl:template>

</xsl:stylesheet>
