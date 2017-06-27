<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:template match="doc">
  <html xmlns="http://www.w3.org/1999/xhtml">
  <head>
   <title><xsl:apply-templates select="title"/></title>
   <style type="{@styletype}">
    <xsl:apply-templates select="css"/>
   </style>
  </head>
  <body>
   <h1><xsl:apply-templates select="heading"/></h1>
   <p><xsl:apply-templates select="paragraph"/></p>
  </body>
  </html>
 </xsl:template>

</xsl:stylesheet>
