<!-- WIKIDOC CONFIG
--filename documentation.pdf
--page-size A4
--margin-top 2cm
--margin-left 2cm
--margin-bottom 2cm
--margin-right 2cm
--footer-font-name Verdana
--footer-font-size 6
--footer-spacing 10
--footer-right [page]
WIKIDOC CONFIG -->

<!-- WIKIDOC HTMLHEAD
<html>
 <head>
  <STYLE type='text/css'>
    html { font-family: Verdana, Geneva, sans-serif; font-size: 13px; }
    .covertitle { padding-top: 40%; text-align: right; font-size: 40px; }
    .generated { font-size: 12px; }

    table { border-collapse: collapse;  margin: 1em auto 1em auto; width: 90%; border: 1px solid #ccc; }
    tr td:first-child { border-right: 1px solid #ccc; width: 2.5cm !important;  }
    table tr:first-child { background-color: #ddd; }
    table td { font-family: Verdana,Geneva,sans-serif; font-size: 8pt; vertical-align: top; padding: 5px; }

    h1 { page-break-before: always; font-size: 26.6px; }
    h2 { margin-top: 3ex; font-size: 20px; }
    h3 { margin-top: 3ex; 13.3px}

    .breakbefore { page-break-before: always; }
    .wiki_only { display: none; }
  </STYLE>
 </head>
 <body>
WIKIDOC HTMLHEAD -->

<!-- WIKIDOC HTMLFOOT
 </body>
</html>
WIKIDOC HTMLFOOT -->

<!-- the following WIKIDOC comments are optional -->

<!-- WIKIDOC COVER
<div class='covertitle'><b>Artitas</b> Entity-Component-System Framework<br><span class='generated'>generated: ###_WIKIDOC_GENDATE_###</span></div>
WIKIDOC COVER -->

<!-- WIKIDOC TOCXSL
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:outline="http://wkhtmltopdf.org/outline"
                xmlns="http://www.w3.org/1999/xhtml">
  <xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN"
              doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"
              indent="yes" />
  <xsl:template match="outline:outline">
    <html>
      <head>
        <title>Contents</title>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
        <style>
          h1 {
            text-align: left;
            font-size: 26.6px;
            font-family: verdana;
          }
          div {border-bottom: 1px dashed rgb(200,200,200);}
          span {float: right;}
          li {list-style: none;}
          ul {
            font-size: 13px;
            font-family: verdana;
          }
          ul ul {font-size: 85%; }
          ul {padding-left: 0em; }
          ul ul {padding-left: 1em;}
          a {text-decoration:none; color: black;}
          ul.toplevel li { margin-bottom: 1em;  }
          ul.sublevels li { margin-bottom: 0em;  }
          ul li:last-child { margin-bottom: 1em; }
        </style>
      </head>
      <body>
        <h1>Contents</h1>
        <ul class="toplevel"><xsl:apply-templates select="outline:item/outline:item"/></ul>
      </body>
    </html>
  </xsl:template>
  <xsl:template match="outline:item">
     <li>
      <xsl:if test="(@title!='') and (@title!='Contents')">
        <div>
          <a>
            <xsl:if test="@link">
              <xsl:attribute name="href"><xsl:value-of select="@link"/></xsl:attribute>
            </xsl:if>
            <xsl:if test="@backLink">
              <xsl:attribute name="name"><xsl:value-of select="@backLink"/></xsl:attribute>
            </xsl:if>
            <xsl:value-of select="@title" /> 
          </a>
          <span> <xsl:value-of select="@page" /> </span>
        </div>
      </xsl:if>
      <ul class="sublevels">
        <xsl:comment>added to prevent self-closing tags in QtXmlPatterns</xsl:comment>
        <xsl:apply-templates select="outline:item"/>
      </ul>
    </li>
  </xsl:template>
</xsl:stylesheet>
WIKIDOC TOCXSL -->

<!-- WIKIDOC ORDER
Introduction,Concepts,Archetype,Code-Generation,Relationships,Design-Patterns,Advanced-Patterns,Artitas_FAQ,Common-Mistakes
WIKIDOC ORDER -->

<!-- WIKIDOC EXCLUDE
_Sidebar
WIKIDOC EXCLUDE -->

<!-- end of wikidoc config section -->

<!-- WIKIDOC PDFONLY
<h1>###_WIKIDOC_TITLE_###</h1>
WIKIDOC PDFONLY -->

Artitas is a C# Entity-Component-System framework inspired by [Artemis-ODB](https://github.com/junkdog/artemis-odb) and [Entitas](https://github.com/sschmid/Entitas-CSharp). The general design centers around reactive design that uses code generation to provide easy and performant syntax.


### Features 

The major features or choices, along with their design inspiration are:
* _**Artemis**_:
  * **Data-Driven**: Templates allow (de-)serialization of entities with polymorphism-like behavior (Nested Templates).
  * **Performance**: 
    * **Entity Instantiation**: Repeated, or mass instantiation of Entities can be done through Templates which cache operations on demand.
    * **Cache-Friendly-er**: Entities are just IDs, Components reside in Arrays(Struct/Class) as to enable memory alignment.
    * **Entity Composition**: Sets of Components are translated into IDs to which a Family subscribes. Lookups are cached upon use to ensure 
    * **TODO**: Batching of mutations on entities as base implementation.
* _**Entitas**_:
  * **Programmer-Friendly**: Code generation provides DSL on components/events. (E.g.: entity.Health() instead of entity.GetComponent\<Health>())
  * **Reactive Design**: Allow logic to react to changes on Components. Combined with 
  * **GC-Friendly**: Pooling of Components (through DSL)

Aside from the features gleaned from other frameworks, Artitas comes with new features of its own:
* **[[Relationships]]**: Links between Entities and other Entities, strings or types which are maintained and updated by the framework on changes to a single side.
  * **Tags**: Link a unique Entity to a string or Type. (E.g.: "CurrentPlayer", "Selected")
  * *Groups**: Link multiple Entities to a string or Type. (E.g.: "Items")
  * **One-to-One/Many**: Links between a single entity and another, or group of entities. (E.g.: Enemy, Controller <-> Controlling, Owner <-> Owns)
  * **Cascade**: Allows an Entity to subscribe to all changes in Components of target Entity. These changes will then be copied into the entity as well. (E.g.: Create a Group entity and have all Entities target as Cascade.)
* **Event-Driven**: Systems can subscribe to events which can be thrown in the world. 
* **Hotspot Optimization**: The results of operations that mutate entities (Add/Remove Component) and cause an Entity to register to different Families are only calculated once. The programmer does not need to manually define which operations to optimize, as they are done so by the framework.
* **Lifecycle Clarity**: The lifecycle of Entity, Components are all well documented and defined.