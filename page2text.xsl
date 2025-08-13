<xsl:stylesheet
    version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:mw="http://www.mediawiki.org/xml/export-0.11/">

  <xsl:output method="text" />

  <xsl:param name="pageTitle" />

  <xsl:template match="/">
    <xsl:apply-templates select="//page[title = $pageTitle]" name="page" />
  </xsl:template>

  <xsl:template match="node()" name="page">
    <xsl:value-of select="revision/text/text()" />
  </xsl:template>

</xsl:stylesheet>
