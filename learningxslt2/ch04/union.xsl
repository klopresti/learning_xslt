<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html"/>
<xsl:output doctype-system="http://www.w3.org/TR/html4/strict.dtd"/>
<xsl:output doctype-public="-//W3C//DTD HTML 4.01//EN"/>

<xsl:template match="provinces">
 <html>
 <head><title>Provinces of Canada and Abbreviations</title></head>
 <body style="text-align:center">
 <h3 style="text-align:center">Provinces of Canada and Abbreviations</h3>
 <table style="margin-left:auto;margin-right:auto" rules="all" border="4">
 <thead style="background-color:black;color:white">
  <tr>
   <th style="width:230">Province</th>
   <th style="width:230">Abbreviation</th>
  </tr>
 </thead>
 <tbody align="center">
 <xsl:apply-templates select="province"/>
 </tbody>
 </table>
 </body>
 </html>
</xsl:template>

<xsl:template match="province">
 <tr>
  <xsl:apply-templates select="name|abbreviation"/>
 </tr>
</xsl:template>

<xsl:template match="name|abbreviation">
 <td>
 <xsl:apply-templates/> 
 </td>
</xsl:template>

</xsl:stylesheet>
