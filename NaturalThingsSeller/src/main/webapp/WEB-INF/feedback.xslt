<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <!-- Search parameter -->
    <xsl:param name="searchProduct"/>

    <xsl:template match="/">
        <html lang="en">
        <head>
            <meta charset="UTF-8"/>
            <meta name="viewport" content="width=device-width, initial-scale=1"/>
            <title>Feedback Summary</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
        </head>
        <body class="bg-light">
            <div class="container mt-5">
                <h2>Feedback Summary</h2>

                <!-- Search form -->
                <form method="get" action="feedback-search" class="mb-3">
                    <div class="input-group">
                        <input type="text" name="product" class="form-control" placeholder="Search by product" value="{ $searchProduct }"/>
                        <button class="btn btn-primary" type="submit">Search</button>
                    </div>
                </form>

                <div class="table-responsive">
                    <table class="table table-striped table-bordered mt-3">
                        <thead class="table-dark">
                            <tr>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Product</th>
                                <th>Rating</th>
                                <th>Comments</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="feedbacks/feedback[not($searchProduct) or contains(translate(product,'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'), translate($searchProduct,'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'))]">
                                <tr>
                                    <td><xsl:value-of select="name"/></td>
                                    <td><xsl:value-of select="email"/></td>
                                    <td><xsl:value-of select="product"/></td>
                                    <td><xsl:value-of select="rating"/></td>
                                    <td><xsl:value-of select="comments"/></td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </div>

                <a href="feedback.jsp" class="btn btn-success mt-3">Submit Another Feedback</a>
            </div>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
