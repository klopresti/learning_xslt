<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

 <xsl:template match="europe">
  <html>
  <head><title>European States</title></head>
  <style type="text/css">body {font-family: sans-serif}</style>
  <body>
  <h3>Alphabetical List of European States</h3>
  <p><b>Total Number of States:</b><xsl:text> </xsl:text>
   <xsl:value-of select="count(state)"/></p>
  <ul>
   <xsl:apply-templates select="state">
    <xsl:sort/>
   </xsl:apply-templates>
  </ul>
  </body>
  </html>
 </xsl:template>

 <xsl:template match="state">
  <li><xsl:apply-templates/></li>
 </xsl:template>

</xsl:stylesheet>
